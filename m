From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Thu, 26 Feb 2026 21:34:59 +0000
Message-ID: <493446.c3969363474@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3969363474
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think anything useful is being logged :-(

Here is dmesg -T between two s2idle entries:

```
[Sun Mar  1 09:33:40 2026] PM: suspend entry (s2idle)
[Sun Mar  1 09:33:40 2026] Filesystems sync: 0.026 seconds
[Sun Mar  1 09:33:40 2026] Freezing user space processes
[Sun Mar  1 09:33:40 2026] Freezing user space processes completed (elapsed 0.001 seconds)
[Sun Mar  1 09:33:40 2026] OOM killer disabled.
[Sun Mar  1 09:33:40 2026] Freezing remaining freezable tasks
[Sun Mar  1 09:33:40 2026] Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
[Sun Mar  1 09:33:40 2026] printk: Suspending console(s) (use no_console_suspend to debug)
[Sun Mar  1 09:33:41 2026] ACPI: EC: interrupt blocked
[Sun Mar  1 12:28:56 2026] ACPI: EC: interrupt unblocked
[Sun Mar  1 12:28:56 2026] mtk_t7xx 0000:08:00.0: Port MBIM is not opened, drop packets
[Sun Mar  1 12:28:56 2026] mtk_t7xx 0000:08:00.0: Port MBIM is not opened, drop packets
[Sun Mar  1 12:28:56 2026] i915 0000:00:02.0: [drm] GT0: GuC firmware i915/adlp_guc_70.bin version 70
.49.4
[Sun Mar  1 12:28:56 2026] i915 0000:00:02.0: [drm] GT0: HuC firmware i915/tgl_huc.bin version 7.9.3
[Sun Mar  1 12:28:56 2026] nvme nvme0: 12/0/0 default/read/poll queues
[Sun Mar  1 12:28:56 2026] i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
[Sun Mar  1 12:28:56 2026] i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
[Sun Mar  1 12:28:56 2026] i915 0000:00:02.0: [drm] GT0: GUC: SLPC enabled
[Sun Mar  1 12:28:56 2026] i915 0000:00:02.0: [drm] GT0: GUC: RC enabled
[Sun Mar  1 12:28:56 2026] mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: bound 0000:00:
02.0 (ops i915_hdcp_ops [i915])
[Sun Mar  1 12:28:56 2026] OOM killer enabled.
[Sun Mar  1 12:28:56 2026] Restarting tasks: Starting
[Sun Mar  1 12:28:56 2026] usb 3-6: USB disconnect, device number 124
[Sun Mar  1 12:28:56 2026] Restarting tasks: Done
[Sun Mar  1 12:28:56 2026] efivarfs: resyncing variable state
[Sun Mar  1 12:28:56 2026] usb 3-6: new full-speed USB device number 125 using xhci_hcd
[Sun Mar  1 12:28:57 2026] efivarfs: finished resyncing variable state
[Sun Mar  1 12:28:57 2026] random: crng reseeded on system resumption
[Sun Mar  1 12:28:57 2026] usb 3-6: New USB device found, idVendor=06cb, idProduct=00fc, bcdDevice= 0
.00
[Sun Mar  1 12:28:57 2026] usb 3-6: New USB device strings: Mfr=0, Product=0, SerialNumber=1
[Sun Mar  1 12:28:57 2026] usb 3-6: SerialNumber: ab60c4c74110
[Sun Mar  1 12:28:57 2026] PM: suspend exit
[Sun Mar  1 12:28:57 2026] iwlwifi 0000:00:14.3: WFPM_UMAC_PD_NOTIFICATION: 0x20
[Sun Mar  1 12:28:57 2026] iwlwifi 0000:00:14.3: WFPM_LMAC2_PD_NOTIFICATION: 0x1f
[Sun Mar  1 12:28:57 2026] iwlwifi 0000:00:14.3: WFPM_AUTH_KEY_0: 0x90
[Sun Mar  1 12:28:57 2026] iwlwifi 0000:00:14.3: CNVI_SCU_SEQ_DATA_DW9: 0x0
[Sun Mar  1 12:28:57 2026] iwlwifi 0000:00:14.3: RFIm is deactivated, reason = 4
[Sun Mar  1 12:29:00 2026] wlp0s20f3: authenticate with be:fb:e4:4e:a1:a4 (local address=f4:6d:3f:d4:
5c:9c)
[Sun Mar  1 12:29:00 2026] wlp0s20f3: send auth to be:fb:e4:4e:a1:a4 (try 1/3)
[Sun Mar  1 12:29:00 2026] wlp0s20f3: authenticated
[Sun Mar  1 12:29:00 2026] wlp0s20f3: associate with be:fb:e4:4e:a1:a4 (try 1/3)
[Sun Mar  1 12:29:00 2026] wlp0s20f3: RX AssocResp from be:fb:e4:4e:a1:a4 (capab=0x1511 status=0 aid=
3)
[Sun Mar  1 12:29:00 2026] wlp0s20f3: associated
[Sun Mar  1 12:29:00 2026] wlp0s20f3: Limiting TX power to 36 (36 - 0) dBm as advertised by be:fb:e4:
4e:a1:a4
[Sun Mar  1 12:29:25 2026] wlp0s20f3: deauthenticating from be:fb:e4:4e:a1:a4 by local choice (Reason
: 3=DEAUTH_LEAVING)
[Sun Mar  1 12:29:26 2026] PM: suspend entry (s2idle)
[Sun Mar  1 12:29:26 2026] Filesystems sync: 0.049 seconds
```

Note the timestamp is wrong.

I tried the same thing with "journal -k" which I think gives correct timestamps, but has slightly different stuff:

```
Feb 26 19:47:25 firebrat kernel: PM: suspend entry (s2idle)
Feb 26 19:47:25 firebrat kernel: Filesystems sync: 0.026 seconds
Feb 26 22:42:41 firebrat kernel: Freezing user space processes
Feb 26 22:42:41 firebrat kernel: Freezing user space processes completed (elapsed 0.001 seconds)
Feb 26 22:42:41 firebrat kernel: OOM killer disabled.
Feb 26 22:42:41 firebrat kernel: Freezing remaining freezable tasks
Feb 26 22:42:41 firebrat kernel: Freezing remaining freezable tasks completed (elapsed 0.001 second>
Feb 26 22:42:41 firebrat kernel: printk: Suspending console(s) (use no_console_suspend to debug)
Feb 26 22:42:41 firebrat kernel: ACPI: EC: interrupt blocked
Feb 26 22:42:41 firebrat kernel: ACPI: EC: interrupt unblocked
Feb 26 22:42:41 firebrat kernel: mtk_t7xx 0000:08:00.0: Port MBIM is not opened, drop packets
Feb 26 22:42:41 firebrat kernel: mtk_t7xx 0000:08:00.0: Port MBIM is not opened, drop packets
Feb 26 22:42:41 firebrat kernel: i915 0000:00:02.0: [drm] GT0: GuC firmware i915/adlp_guc_70.bin ve>
Feb 26 22:42:41 firebrat kernel: i915 0000:00:02.0: [drm] GT0: HuC firmware i915/tgl_huc.bin versio>
Feb 26 22:42:41 firebrat kernel: nvme nvme0: 12/0/0 default/read/poll queues
Feb 26 22:42:41 firebrat kernel: i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
Feb 26 22:42:41 firebrat kernel: i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
Feb 26 22:42:41 firebrat kernel: i915 0000:00:02.0: [drm] GT0: GUC: SLPC enabled
Feb 26 22:42:41 firebrat kernel: i915 0000:00:02.0: [drm] GT0: GUC: RC enabled
Feb 26 22:42:41 firebrat kernel: mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: bound >
Feb 26 22:42:41 firebrat kernel: OOM killer enabled.
Feb 26 22:42:41 firebrat kernel: Restarting tasks: Starting
Feb 26 22:42:41 firebrat kernel: usb 3-6: USB disconnect, device number 124
Feb 26 22:42:41 firebrat kernel: Restarting tasks: Done
Feb 26 22:42:41 firebrat kernel: efivarfs: resyncing variable state
Feb 26 22:42:41 firebrat kernel: usb 3-6: new full-speed USB device number 125 using xhci_hcd
Feb 26 22:42:41 firebrat kernel: efivarfs: finished resyncing variable state
Feb 26 22:42:41 firebrat kernel: random: crng reseeded on system resumption
Feb 26 22:42:41 firebrat kernel: usb 3-6: New USB device found, idVendor=06cb, idProduct=00fc, bcdD>
Feb 26 22:42:41 firebrat kernel: usb 3-6: New USB device strings: Mfr=0, Product=0, SerialNumber=1
Feb 26 22:42:41 firebrat kernel: usb 3-6: SerialNumber: ab60c4c74110
Feb 26 22:42:41 firebrat kernel: PM: suspend exit
Feb 26 22:42:42 firebrat kernel: iwlwifi 0000:00:14.3: WFPM_UMAC_PD_NOTIFICATION: 0x20
Feb 26 22:42:42 firebrat kernel: iwlwifi 0000:00:14.3: WFPM_LMAC2_PD_NOTIFICATION: 0x1f
Feb 26 22:42:42 firebrat kernel: iwlwifi 0000:00:14.3: WFPM_AUTH_KEY_0: 0x90
Feb 26 22:42:42 firebrat kernel: iwlwifi 0000:00:14.3: CNVI_SCU_SEQ_DATA_DW9: 0x0
Feb 26 22:42:42 firebrat kernel: iwlwifi 0000:00:14.3: RFIm is deactivated, reason = 4
Feb 26 22:42:45 firebrat kernel: wlp0s20f3: authenticate with be:fb:e4:4e:a1:a4 (local address=f4:6>
Feb 26 22:42:45 firebrat kernel: wlp0s20f3: send auth to be:fb:e4:4e:a1:a4 (try 1/3)
Feb 26 22:42:45 firebrat kernel: wlp0s20f3: authenticated
Feb 26 22:42:45 firebrat kernel: wlp0s20f3: associate with be:fb:e4:4e:a1:a4 (try 1/3)
Feb 26 22:42:45 firebrat kernel: wlp0s20f3: RX AssocResp from be:fb:e4:4e:a1:a4 (capab=0x1511 statu>
Feb 26 22:42:45 firebrat kernel: wlp0s20f3: associated
Feb 26 22:42:45 firebrat kernel: wlp0s20f3: Limiting TX power to 36 (36 - 0) dBm as advertised by b>
Feb 26 22:43:10 firebrat kernel: wlp0s20f3: deauthenticating from be:fb:e4:4e:a1:a4 by local choice>
Feb 26 22:43:10 firebrat kernel: PM: suspend entry (s2idle)
Feb 26 22:43:10 firebrat kernel: Filesystems sync: 0.049 seconds
```

And again at later time:

```
Feb 26 22:43:10 firebrat kernel: PM: suspend entry (s2idle)
Feb 26 22:43:10 firebrat kernel: Filesystems sync: 0.049 seconds
Feb 27 02:29:06 firebrat kernel: Freezing user space processes
Feb 27 02:29:06 firebrat kernel: Freezing user space processes completed (elapsed 0.001 seconds)
Feb 27 02:29:06 firebrat kernel: OOM killer disabled.
Feb 27 02:29:06 firebrat kernel: Freezing remaining freezable tasks
Feb 27 02:29:06 firebrat kernel: Freezing remaining freezable tasks completed (elapsed 0.001 second>
Feb 27 02:29:06 firebrat kernel: printk: Suspending console(s) (use no_console_suspend to debug)
Feb 27 02:29:06 firebrat kernel: ACPI: EC: interrupt blocked
Feb 27 02:29:06 firebrat kernel: ACPI: EC: interrupt unblocked
Feb 27 02:29:06 firebrat kernel: mtk_t7xx 0000:08:00.0: Port MBIM is not opened, drop packets
Feb 27 02:29:06 firebrat kernel: i915 0000:00:02.0: [drm] GT0: GuC firmware i915/adlp_guc_70.bin ve>
Feb 27 02:29:06 firebrat kernel: i915 0000:00:02.0: [drm] GT0: HuC firmware i915/tgl_huc.bin versio>
Feb 27 02:29:06 firebrat kernel: nvme nvme0: 12/0/0 default/read/poll queues
Feb 27 02:29:06 firebrat kernel: i915 0000:00:02.0: [drm] GT0: HuC: authenticated for all workloads
Feb 27 02:29:06 firebrat kernel: i915 0000:00:02.0: [drm] GT0: GUC: submission enabled
Feb 27 02:29:06 firebrat kernel: i915 0000:00:02.0: [drm] GT0: GUC: SLPC enabled
Feb 27 02:29:06 firebrat kernel: i915 0000:00:02.0: [drm] GT0: GUC: RC enabled
Feb 27 02:29:06 firebrat kernel: mei_hdcp 0000:00:16.0-b638ab7e-94e2-4ea2-a552-d1c54b627f04: bound >
Feb 27 02:29:06 firebrat kernel: OOM killer enabled.
Feb 27 02:29:06 firebrat kernel: Restarting tasks: Starting
Feb 27 02:29:06 firebrat kernel: usb 3-6: USB disconnect, device number 125
Feb 27 02:29:06 firebrat kernel: Restarting tasks: Done
Feb 27 02:29:06 firebrat kernel: efivarfs: resyncing variable state
Feb 27 02:29:06 firebrat kernel: usb 3-6: new full-speed USB device number 126 using xhci_hcd
Feb 27 02:29:06 firebrat kernel: efivarfs: finished resyncing variable state
Feb 27 02:29:06 firebrat kernel: random: crng reseeded on system resumption
Feb 27 02:29:06 firebrat kernel: mtk_t7xx 0000:08:00.0: Port MBIM is not opened, drop packets
Feb 27 02:29:06 firebrat kernel: usb 3-6: New USB device found, idVendor=06cb, idProduct=00fc, bcdD>
Feb 27 02:29:06 firebrat kernel: usb 3-6: New USB device strings: Mfr=0, Product=0, SerialNumber=1
Feb 27 02:29:06 firebrat kernel: usb 3-6: SerialNumber: ab60c4c74110
Feb 27 02:29:06 firebrat kernel: PM: suspend exit
Feb 27 02:29:07 firebrat kernel: iwlwifi 0000:00:14.3: WFPM_UMAC_PD_NOTIFICATION: 0x20
Feb 27 02:29:07 firebrat kernel: iwlwifi 0000:00:14.3: WFPM_LMAC2_PD_NOTIFICATION: 0x1f
Feb 27 02:29:07 firebrat kernel: iwlwifi 0000:00:14.3: WFPM_AUTH_KEY_0: 0x90
Feb 27 02:29:07 firebrat kernel: iwlwifi 0000:00:14.3: CNVI_SCU_SEQ_DATA_DW9: 0x0
Feb 27 02:29:07 firebrat kernel: iwlwifi 0000:00:14.3: RFIm is deactivated, reason = 4
Feb 27 02:29:08 firebrat kernel: mtk_t7xx 0000:08:00.0: Port MBIM is not opened, drop packets
Feb 27 02:29:10 firebrat kernel: wlp0s20f3: authenticate with be:fb:e4:4e:a1:a4 (local address=f4:6>
Feb 27 02:29:10 firebrat kernel: wlp0s20f3: send auth to be:fb:e4:4e:a1:a4 (try 1/3)
Feb 27 02:29:10 firebrat kernel: wlp0s20f3: authenticated
Feb 27 02:29:10 firebrat kernel: wlp0s20f3: associate with be:fb:e4:4e:a1:a4 (try 1/3)
Feb 27 02:29:10 firebrat kernel: wlp0s20f3: RX AssocResp from be:fb:e4:4e:a1:a4 (capab=0x1511 statu>
Feb 27 02:29:10 firebrat kernel: wlp0s20f3: associated
Feb 27 02:29:10 firebrat kernel: wlp0s20f3: Limiting TX power to 36 (36 - 0) dBm as advertised by b>
Feb 27 02:29:35 firebrat kernel: wlp0s20f3: deauthenticating from be:fb:e4:4e:a1:a4 by local choice>
Feb 27 02:29:35 firebrat kernel: PM: suspend entry (s2idle)
```

Logs do indicate that ModemManager is being stopped and started as expected before/after sleep.

Logs show that I put computer to sleep at 19:47, then it work up at 22:42, 02:29, 07:27, and 07:57 - the last time being intentional waking.

The  USB device that is regularly referenced appears to be a fingerprint reader. Haven't attempted to get this working under Linux. I don't think this is causing problems.

Bus 003 Device 005: ID 06cb:00fc Synaptics, Inc. Prometheus Fingerprint Reader
