From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Fri, 16 Jan 2026 04:18:21 +0000
Message-ID: <443520.c3758067303@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-3758067303
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to test this on the Radxa ZERO 3W, which uses the SDIO interface, but it failed.

Show logs
```log
aicwf_sdio mmc2:390b:1 wlan0: CLOSE
aic8800_bsp: loading out-of-tree module taints kernel.
aicbsp_init
aicbsp_resv_mem_init
aic_bluetooth_mod_init
aicbsp: aicbsp_set_subsys, subsys: AIC_BLUETOOTH, state to: 0
aicbsp: aicbsp_set_subsys, power state no need to change, current: 0
Inserted module 'aic8800_bsp'
Inserted module 'aic8800_btlpm'
aicbsp: aicbsp_set_subsys, subsys: AIC_WIFI, state to: 1
aicbsp: aicbsp_set_subsys, power state change to 1 dure to AIC_WIFI
aicbsp: aicbsp_platform_power_on
aicbsp: aicbsp_sdio_probe:1 vid:0xC8A1  did:0x0082
aicbsp: aicbsp_sdio_probe:2 vid:0xC8A1  did:0x0182
aicbsp: aicbsp_sdio_probe after replace:1
aicbsp: aicbsp_get_feature, set FEATURE_SDIO_CLOCK 150 MHz
aicbsp: aicwf_sdio_reg_init
rwnx_load_firmware :firmware path = /lib/firmware/aic8800D80/fw_patch_table_8800d80_u02.bin
aicbt_patch_table_alloc fail
aicbsp: aicwf_sdio_release
aicbsp: aicwf_sdio_release bsp release
aicbsp: sdio_err:<aicwf_sdio_release,1659>: reg:0 write failed!, ret=-123
aicbsp: aicwf_bus_deinit
aicbsp: aicwf_sdio_bus_stop
aicbsp: sdio_err:<aicwf_sdio_bustx_thread,1359>: sdio bustx thread stop
aicbsp: sdio_err:<aicwf_sdio_busrx_thread,1378>: sdio busrx thread stop
aicbsp: aicwf_sdio_func_deinit bsp disable
aicbsp: aicbsp_sdio_remove done
aicbsp: aicbsp_platform_power_off
aicbsp: aicbsp_set_subsys, fail to set AIC_WIFI power state to 1
Failed to insert module 'aic8800_fdrv': No such device
aicbsp: aicbsp_set_subsys, subsys: AIC_BLUETOOTH, state to: 0
aicbsp: aicbsp_set_subsys, power state no need to change, current: 0
aicbsp: aicbsp_set_subsys, subsys: AIC_WIFI, state to: 1
aicbsp: aicbsp_set_subsys, power state change to 1 dure to AIC_WIFI
aicbsp: aicbsp_platform_power_on
aicbsp_dummy_sdmmc mmc2:390b:1: probe with driver aicbsp_dummy_sdmmc failed with error -123
aicbsp_dummy_sdmmc mmc2:390b:2: probe with driver aicbsp_dummy_sdmmc failed with error -123
aicbsp: aicbsp_set_subsys, fail to set AIC_WIFI power state to 1
```
For comparison, I  have a working implementation on this board that builds the driver from the patched source provided by Radxa's repository at https://github.com/radxa-pkg/aic8800. I wonder if there is an implementation difference between the two driver codebases causing this error?
