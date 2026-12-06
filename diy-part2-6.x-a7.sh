#!/bin/bash
#===============================================
# Description: DIY script
# File name: diy-script.sh
# Lisence: MIT
# Author: P3TERX
# Blog: https://p3terx.com
#===============================================

# 追加自定义内核配置项
echo "CONFIG_PSI=y
CONFIG_KPROBES=y
CONFIG_SENSORS_PWM_FAN=y" >> target/linux/rockchip/armv8/config-6.12
cat target/linux/rockchip/armv8/config-6.12


# 集成CPU性能跑分脚本
cp -f $GITHUB_WORKSPACE/configfiles/coremark/coremark-arm64 package/base-files/files/bin/coremark-arm64
cp -f $GITHUB_WORKSPACE/configfiles/coremark/coremark-arm64.sh package/base-files/files/bin/coremark.sh
chmod 755 package/base-files/files/bin/coremark-arm64
chmod 755 package/base-files/files/bin/coremark.sh


# 复制dts设备树文件到指定目录下
cp -a $GITHUB_WORKSPACE/configfiles/dts/rk3588/* target/linux/rockchip/dts/rk3588/
cp -a $GITHUB_WORKSPACE/configfiles/dts/rk3576/* target/linux/rockchip/dts/rk3576/


#复制补丁文件到指定目录下
# cp -a $GITHUB_WORKSPACE/configfiles/packages/patches/* target/linux/rockchip/patches-6.6/


# iStoreOS-settings
git clone --depth=1 -b main https://github.com/xiaomeng9597/istoreos-settings package/default-settings


# 定时限速插件
git clone --depth=1 https://github.com/sirpdboy/luci-app-eqosplus package/luci-app-eqosplus
