From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wifi device becomes unavailable some time after boot
Date: Sun, 19 Oct 2025 22:16:20 +0000
Message-ID: <453629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453629
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating nix-unstable, a random amount of time after booting my laptop my internet goes down and my wifi card becomes unavailable. The only way to resolve it is turning the computer off, waiting 10 seconds, and then on again, with a simple reboot not working. ~~Reverting back to generation 55 stops the issue.~~

Edit: Reverting back to generation 55 _greatly decreases_ how often the issue happens.

I am on a Thinkpad T490 with an intel wifi card.

```
Generation No Build Date           NixOS Version          Kernel 
56            2025-10-18 23:30:22  25.11.20251015.544961d 6.12.52   
55            2025-10-15 14:24:51  25.11.20251012.cf3f5c4 6.12.52 
```

When the internet goes down this starts happening in a loop at the same time. Interestingly after reverting I can see the same logs happening, but without the internet going down, but as the internet does not go down until and exactly when these start happening I still believe they are related.


```
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: Microcode SW error detected.  Restarting 0x2000000.
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: Start IWL Error Log Dump:
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: Transport status: 0x0000004B, valid: 6
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: Loaded firmware version: 46.7e3e4b69.0 9000-pu-b0-jf-b0-46.ucode
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000092 | ADVANCED_SYSASSERT          
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x000022F0 | trm_hw_status0
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000000 | trm_hw_status1
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x004897FA | branchlink2
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0047905E | interruptlink1
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0002A53E | interruptlink2
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0001B822 | data1
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x000003FF | data2
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x000BC3FF | data3
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x01C0A182 | beacon time
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xCEE47048 | tsf low
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000342 | tsf hi
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000000 | time gp1
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0009EDC3 | time gp2
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000001 | uCode revision type
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0000002E | uCode version major
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x7E3E4B69 | uCode version minor
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000312 | hw version
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00489002 | board version
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x8053FD00 | hcmd
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00022080 | isr0
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000000 | isr1
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x08201802 | isr2
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x4041FDC0 | isr3
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000000 | isr4
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0A6B001C | last cmd Id
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0001B822 | wait_event
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x000000C4 | l2p_control
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000020 | l2p_duration
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000007 | l2p_mhvalid
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000000 | l2p_addr_match
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0000000D | lmpm_pmg_sel
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x28021135 | timestamp
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00004874 | flow_handler
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: Start IWL Error Log Dump:
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: Transport status: 0x0000004B, valid: 7
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x20000070 | NMI_INTERRUPT_LMAC_FATAL
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000000 | umac branchlink1
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xC0088A3A | umac branchlink2
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xC0084458 | umac interruptlink1
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xC0084458 | umac interruptlink2
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000800 | umac data1
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xC0084458 | umac data2
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xDEADBEEF | umac data3
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0000002E | umac major
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x7E3E4B69 | umac minor
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0009EDDE | frame pointer
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xC088627C | stack pointer
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x004A0400 | last host cmd
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000000 | isr status reg
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: IML/ROM dump:
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00002323 | IML/ROM error/state
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000003 | IML/ROM data1
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: Fseq Registers:
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xFD95687D | FSEQ_ERROR_CODE
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x00000000 | FSEQ_TOP_INIT_VERSION
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x37CDBEF5 | FSEQ_CNVIO_INIT_VERSION
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0000A384 | FSEQ_OTP_VERSION
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x2A6D2B89 | FSEQ_TOP_CONTENT_VERSION
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x42E83ACC | FSEQ_ALIVE_TOKEN
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xABEE474F | FSEQ_CNVI_ID
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x377CCB69 | FSEQ_CNVR_ID
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x01000100 | CNVI_AUX_MISC_CHIP
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x01300202 | CNVR_AUX_MISC_CHIP
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x0000485B | CNVR_SCU_SD_REGS_SD_REG_DIG_DCDC_VTRIM
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0xA5A5A5A2 | CNVR_SCU_SD_REGS_SD_REG_ACTIVE_VDIG_MIRROR
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x51008B5F | FSEQ_PREV_CNVIO_INIT_VERSION
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x8253331D | FSEQ_WIFI_FSEQ_VERSION
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x34095310 | FSEQ_BT_FSEQ_VERSION
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: 0x992FDEE1 | FSEQ_CLASS_TP_VERSION
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: WRT: Collecting data: ini trigger 4 fired (delay=0ms).
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: FW error in SYNC CMD CMD_DTS_MEASUREMENT_TRIGGER_WIDE
Oct 19 16:50:10 laptop kernel:  iwl_trans_pcie_send_hcmd+0x45c/0x470 [iwlwifi]
Oct 19 16:50:10 laptop kernel:  iwl_trans_send_cmd+0x53/0xf0 [iwlwifi]
Oct 19 16:50:10 laptop kernel: iwlwifi 0000:00:14.3: Failed to send the temperature measurement command (err=-5)
Oct 19 16:50:19 laptop kernel: iwlwifi 0000:00:14.3: Microcode SW error detected.  Restarting 0x2000000.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453629
