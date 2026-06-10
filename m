From: "biancafurstenau" <biancafurstenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bluetooth: Bluetooth adapters missing
Date: Wed, 10 Jun 2026 12:43:33 +0000
Message-ID: <530344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530344
X-GitHub-Login: biancafurstenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)
- Unstable (26.11)

### Describe the bug

Six weeks ago, the Bluetooth on my Dell Pro 14 Premium PA14250 “stopped working” through a NixOS upgrade (that was still on 25.11 stable, though I have since switched to 26.11 unstable)..

What I concretely did to notice this issue was click the Bluetooth icon in the Cinnamon taskbar, which brought up Blueman. I toggled Bluetooth on in there and all it did was make the Bluetooth icon turn to activated and vanish from the taskbar after a few seconds (and keep showing the toggle as Bluetooth on in Blueman). The “Adapter” menu only offers the option to exit and most other clickables are greyed out.

### Steps to reproduce

Presumably, trying to run a current NixOS on an identical device would show the same behaviour, but all I know is that booting into the configurations I built in the last six weeks on my device reliably does not give me bluetooth.

### Expected behaviour

Bluetooth just works.[™](https://tvtropes.org/pmwiki/pmwiki.php/Main/Tradesnark)

### Screenshots

https://github.com/user-attachments/assets/065f3f85-50d6-4a03-9d62-44a39844a3e8

### Relevant log output
```console
NixOS 25.11.3928.2c3e5ec5df46, linuxPackages_latest $ dmesg | grep -i bluetooth
[   33.826566] Bluetooth: Core ver 2.22
[   33.826576] NET: Registered PF_BLUETOOTH protocol family
[   33.826576] Bluetooth: HCI device and connection manager initialized
[   33.826579] Bluetooth: HCI socket layer initialized
[   33.826580] Bluetooth: L2CAP socket layer initialized
[   33.826581] Bluetooth: SCO socket layer initialized
[   33.842167] Bluetooth: hci0: Device revision is 0
[   33.842173] Bluetooth: hci0: Secure boot is enabled
[   33.842174] Bluetooth: hci0: OTP lock is disabled
[   33.842175] Bluetooth: hci0: API lock is enabled
[   33.842175] Bluetooth: hci0: Debug lock is disabled
[   33.842175] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[   33.842177] Bluetooth: hci0: Bootloader timestamp 2023.33 buildtype 1 build 45995
[   33.843269] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-iml.sfi
[   33.843276] Bluetooth: hci0: Boot Address: 0x30098800
[   33.843278] Bluetooth: hci0: Firmware Version: 221-46.25
[   33.902650] Bluetooth: hci0: Waiting for firmware download to complete
[   33.902653] Bluetooth: hci0: Firmware loaded in 57986 usecs
[   33.904940] Bluetooth: hci0: Waiting for device to boot
[   33.904944] Bluetooth: hci0: Device booted in 2230 usecs
[   33.904944] Bluetooth: hci0: Waiting for device transition to d0
[   33.904945] Bluetooth: hci0: Device moved to D0 in 0 usecs
[   33.905073] Bluetooth: hci0: dsbr: enable: 0x01 value: 0x0b
[   33.908075] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-pci.sfi
[   33.908087] Bluetooth: hci0: Boot Address: 0x10000800
[   33.908088] Bluetooth: hci0: Firmware Version: 221-46.25
[   34.479129] Bluetooth: hci0: Waiting for firmware download to complete
[   34.479140] Bluetooth: hci0: Firmware loaded in 557675 usecs
[   34.516540] Bluetooth: hci0: Received gp1 mailbox interrupt
[   34.516773] Bluetooth: hci0: Waiting for device to boot
[   34.516997] Bluetooth: hci0: Device booted in 36956 usecs
[   34.516998] Bluetooth: hci0: Waiting for device transition to d0
[   34.517187] Bluetooth: hci0: Device moved to D0 in 185 usecs
[   34.518462] Bluetooth: hci0: Found Intel DDC parameters: intel/ibt-0190-0291-pci.ddc
[   34.518677] Bluetooth: hci0: Applying Intel DDC parameters completed
[   34.518999] Bluetooth: hci0: Firmware timestamp 2025.46 buildtype 1 build 4829
[   34.519000] Bluetooth: hci0: Firmware SHA1: 0xc7c5b316
[   34.519295] Bluetooth: hci0: Fseq status: Success (0x00)
[   34.519297] Bluetooth: hci0: Fseq executed: 00.00.04.202
[   34.519297] Bluetooth: hci0: Fseq BT Top: 00.00.04.202
[   36.997421] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   36.997425] Bluetooth: BNEP socket layer initialized
[   36.999062] Bluetooth: MGMT ver 1.23
[   58.052348] Bluetooth: RFCOMM TTY layer initialized
[   58.052354] Bluetooth: RFCOMM socket layer initialized
[   58.052355] Bluetooth: RFCOMM ver 1.11

NixOS 25.11.9840.a4bf06618f0b, linuxPackages_latest $ dmesg | grep -i bluetooth
[   11.259147] Bluetooth: Core ver 2.22
[   11.261450] NET: Registered PF_BLUETOOTH protocol family
[   11.261453] Bluetooth: HCI device and connection manager initialized
[   11.261455] Bluetooth: HCI socket layer initialized
[   11.261457] Bluetooth: L2CAP socket layer initialized
[   11.261462] Bluetooth: SCO socket layer initialized
[   11.288013] Bluetooth: hci0: Device revision is 0
[   11.288017] Bluetooth: hci0: Secure boot is enabled
[   11.288017] Bluetooth: hci0: OTP lock is disabled
[   11.288018] Bluetooth: hci0: API lock is enabled
[   11.288018] Bluetooth: hci0: Debug lock is disabled
[   11.288019] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[   11.288020] Bluetooth: hci0: Bootloader timestamp 2023.33 buildtype 1 build 45995
[   11.289070] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-iml.sfi
[   11.289073] Bluetooth: hci0: Boot Address: 0x30098800
[   11.289074] Bluetooth: hci0: Firmware Version: 107-8.26
[   11.348419] Bluetooth: hci0: Waiting for firmware download to complete
[   11.348423] Bluetooth: hci0: Firmware loaded in 57959 usecs
[   11.350656] Bluetooth: hci0: Waiting for device to boot
[   11.350686] Bluetooth: hci0: Device booted in 2201 usecs
[   11.350687] Bluetooth: hci0: Waiting for device transition to d0
[   11.350688] Bluetooth: hci0: Device moved to D0 in 0 usecs
[   11.350829] Bluetooth: hci0: dsbr: enable: 0x01 value: 0x0b
[   11.353402] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-pci.sfi
[   11.353409] Bluetooth: hci0: Boot Address: 0x10000800
[   11.353410] Bluetooth: hci0: Firmware Version: 107-8.26
[   11.369149] Bluetooth: hci0: Received gp1 mailbox interrupt
[   11.369457] Bluetooth: hci0: Received gp1 mailbox interrupt
[   11.501306] Bluetooth: hci0: Received gp1 mailbox interrupt
[   11.510237] Bluetooth: hci0: Received gp1 mailbox interrupt
[   11.510570] Bluetooth: hci0: Received gp1 mailbox interrupt
[   11.554761] Bluetooth: hci0: Received gp1 mailbox interrupt
[   11.753518] Bluetooth: hci0: Received gp1 mailbox interrupt
[   11.918766] Bluetooth: hci0: Waiting for firmware download to complete
[   11.918771] Bluetooth: hci0: Firmware loaded in 552116 usecs
[   11.955110] Bluetooth: hci0: Received gp1 mailbox interrupt
[   11.955142] Bluetooth: hci0: Controller in error state
[   13.315100] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   13.315111] Bluetooth: BNEP socket layer initialized
[   14.983744] Bluetooth: hci0: Timeout (3000 ms)  on alive interrupt, alive context: intel_reset1
[   14.983765] Bluetooth: hci0: Failed to send frame (-62)
[   14.983769] Bluetooth: hci0: sending frame failed (-62)
[   14.983791] Bluetooth: hci0: Failed to send Intel Reset command
[   14.983799] Bluetooth: hci0: Intel Soft Reset failed (-62)
[   14.983806] Bluetooth: hci0: Firmware download retry count: 1
[   15.022239] Bluetooth: hci0: Device revision is 0
[   15.022252] Bluetooth: hci0: Secure boot is enabled
[   15.022254] Bluetooth: hci0: OTP lock is disabled
[   15.022256] Bluetooth: hci0: API lock is enabled
[   15.022257] Bluetooth: hci0: Debug lock is disabled
[   15.022258] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[   15.022261] Bluetooth: hci0: Bootloader timestamp 2023.33 buildtype 1 build 45995
[   15.022716] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-iml.sfi
[   15.022720] Bluetooth: hci0: Boot Address: 0x30098800
[   15.022722] Bluetooth: hci0: Firmware Version: 107-8.26
[   15.076708] Bluetooth: hci0: Waiting for firmware download to complete
[   15.076713] Bluetooth: hci0: Firmware loaded in 52728 usecs
[   15.078977] Bluetooth: hci0: Waiting for device to boot
[   15.078979] Bluetooth: hci0: Device booted in 2209 usecs
[   15.078979] Bluetooth: hci0: Waiting for device transition to d0
[   15.078980] Bluetooth: hci0: Device moved to D0 in 0 usecs
[   15.079180] Bluetooth: hci0: dsbr: enable: 0x01 value: 0x0b
[   15.081368] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-pci.sfi
[   15.081379] Bluetooth: hci0: Boot Address: 0x10000800
[   15.081381] Bluetooth: hci0: Firmware Version: 107-8.26
[   15.151954] Bluetooth: hci0: Received gp1 mailbox interrupt
[   15.302699] Bluetooth: hci0: Received gp1 mailbox interrupt
[   15.302872] Bluetooth: hci0: Received gp1 mailbox interrupt
[   15.340259] Bluetooth: hci0: Received gp1 mailbox interrupt
[   15.358384] Bluetooth: hci0: Received gp1 mailbox interrupt
[   15.389982] Bluetooth: hci0: Received gp1 mailbox interrupt
[   15.390127] Bluetooth: hci0: Received gp1 mailbox interrupt
[   15.642747] Bluetooth: hci0: Waiting for firmware download to complete
[   15.642759] Bluetooth: hci0: Firmware loaded in 548229 usecs
[   15.678516] Bluetooth: hci0: Received gp1 mailbox interrupt
[   15.678556] Bluetooth: hci0: Controller in error state
[   18.695756] Bluetooth: hci0: Timeout (3000 ms)  on alive interrupt, alive context: intel_reset1
[   18.695773] Bluetooth: hci0: Failed to send frame (-62)
[   18.695774] Bluetooth: hci0: sending frame failed (-62)
[   18.695881] Bluetooth: hci0: Failed to send Intel Reset command
[   18.695889] Bluetooth: hci0: Intel Soft Reset failed (-62)

NixOS 26.11pre1011622.a799d3e3886d, linuxPackages_6_18 $ dmesg | grep -i bluetooth
[   12.864358] Bluetooth: Core ver 2.22
[   12.864369] NET: Registered PF_BLUETOOTH protocol family
[   12.864370] Bluetooth: HCI device and connection manager initialized
[   12.864372] Bluetooth: HCI socket layer initialized
[   12.864374] Bluetooth: L2CAP socket layer initialized
[   12.864376] Bluetooth: SCO socket layer initialized
[   12.884487] Bluetooth: hci0: Device revision is 0
[   12.884489] Bluetooth: hci0: Secure boot is enabled
[   12.884490] Bluetooth: hci0: OTP lock is disabled
[   12.884491] Bluetooth: hci0: API lock is enabled
[   12.884492] Bluetooth: hci0: Debug lock is disabled
[   12.884492] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[   12.884493] Bluetooth: hci0: Bootloader timestamp 2023.33 buildtype 1 build 45995
[   12.885810] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-iml.sfi
[   12.885817] Bluetooth: hci0: Boot Address: 0x30098800
[   12.885818] Bluetooth: hci0: Firmware Version: 99-13.26
[   12.946144] Bluetooth: hci0: Waiting for firmware download to complete
[   12.946150] Bluetooth: hci0: Firmware loaded in 58920 usecs
[   12.948409] Bluetooth: hci0: Waiting for device to boot
[   12.948422] Bluetooth: hci0: Device booted in 2209 usecs
[   12.948423] Bluetooth: hci0: Waiting for device transition to d0
[   12.948424] Bluetooth: hci0: Device moved to D0 in 0 usecs
[   12.948569] Bluetooth: hci0: dsbr: enable: 0x01 value: 0x0b
[   12.951329] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-pci.sfi
[   12.951338] Bluetooth: hci0: Boot Address: 0x10000800
[   12.951339] Bluetooth: hci0: Firmware Version: 99-13.26
[   13.092334] Bluetooth: hci0: Received gp1 mailbox interrupt
[   13.093485] Bluetooth: hci0: Received gp1 mailbox interrupt
[   13.093631] Bluetooth: hci0: Received gp1 mailbox interrupt
[   13.097227] Bluetooth: hci0: Received gp1 mailbox interrupt
[   13.101778] Bluetooth: hci0: Received gp1 mailbox interrupt
[   13.101904] Bluetooth: hci0: Received gp1 mailbox interrupt
[   13.500669] Bluetooth: hci0: Waiting for firmware download to complete
[   13.500672] Bluetooth: hci0: Firmware loaded in 536464 usecs
[   13.536868] Bluetooth: hci0: Received gp1 mailbox interrupt
[   13.536889] Bluetooth: hci0: Controller in error state
[   14.202838] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   14.202849] Bluetooth: BNEP socket layer initialized
[   16.518599] Bluetooth: hci0: Timeout (3000 ms)  on alive interrupt, alive context: intel_reset1
[   16.518613] Bluetooth: hci0: Failed to send frame (-62)
[   16.518615] Bluetooth: hci0: sending frame failed (-62)
[   16.518722] Bluetooth: hci0: Failed to send Intel Reset command
[   16.518730] Bluetooth: hci0: Intel Soft Reset failed (-62)
[   16.518735] Bluetooth: hci0: Firmware download retry count: 1
[   16.557563] Bluetooth: hci0: Device revision is 0
[   16.557567] Bluetooth: hci0: Secure boot is enabled
[   16.557568] Bluetooth: hci0: OTP lock is disabled
[   16.557568] Bluetooth: hci0: API lock is enabled
[   16.557569] Bluetooth: hci0: Debug lock is disabled
[   16.557569] Bluetooth: hci0: Minimum firmware build 1 week 10 2014
[   16.557570] Bluetooth: hci0: Bootloader timestamp 2023.33 buildtype 1 build 45995
[   16.557746] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-iml.sfi
[   16.557749] Bluetooth: hci0: Boot Address: 0x30098800
[   16.557750] Bluetooth: hci0: Firmware Version: 99-13.26
[   16.633389] Bluetooth: hci0: Waiting for firmware download to complete
[   16.633400] Bluetooth: hci0: Firmware loaded in 73878 usecs
[   16.635671] Bluetooth: hci0: Waiting for device to boot
[   16.635693] Bluetooth: hci0: Device booted in 2214 usecs
[   16.635694] Bluetooth: hci0: Waiting for device transition to d0
[   16.635694] Bluetooth: hci0: Device moved to D0 in 0 usecs
[   16.637999] Bluetooth: hci0: dsbr: enable: 0x01 value: 0x0b
[   16.640328] Bluetooth: hci0: Found device firmware: intel/ibt-0190-0291-pci.sfi
[   16.640336] Bluetooth: hci0: Boot Address: 0x10000800
[   16.640337] Bluetooth: hci0: Firmware Version: 99-13.26
[   16.694388] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.694571] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.738431] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.738550] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.744934] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.745050] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.768773] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.768891] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.788547] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.890809] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.890941] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.905551] Bluetooth: hci0: Received gp1 mailbox interrupt
[   16.905679] Bluetooth: hci0: Received gp1 mailbox interrupt
[   17.233046] Bluetooth: hci0: Waiting for firmware download to complete
[   17.233052] Bluetooth: hci0: Firmware loaded in 578829 usecs
[   17.268597] Bluetooth: hci0: Received gp1 mailbox interrupt
[   17.268640] Bluetooth: hci0: Controller in error state
[   20.293625] Bluetooth: hci0: Timeout (3000 ms)  on alive interrupt, alive context: intel_reset1
[   20.293655] Bluetooth: hci0: Failed to send frame (-62)
[   20.293661] Bluetooth: hci0: sending frame failed (-62)
[   20.293700] Bluetooth: hci0: Failed to send Intel Reset command
[   20.293710] Bluetooth: hci0: Intel Soft Reset failed (-62)
```
### Additional context

* I did my best to fix or pinpoint the problem, but I of course cannot fully guarantee the absence of user error and the presence of a bug. As far as I can tell, it is a regression, though.
* The problem coincided with a change of the Linux kernel from version 6.18.5 to 7.0.1, but persists on current unstable both with `linuxPackages_latest` and `linuxPackages_6_18`.
* While #523819 contains very little information, the Linux kernel versions affected seem to be different, so I made a new issue.
* The problem coincided with a change of the Linux kernel from version 6.18.5 to 7.0.1, but persists on current unstable both with `linuxPackages_latest` and `linuxPackages_6_18`.
* All I can glean from `dmesg | grep -i bluetooth` is that firmware versions seem to be decreasing monotonically and there are a lot of gp1 mailbox interrupts in the problematic cases – unfortunately, I was unable to figure out what that actually means in this context.
* I did not keep notes of all the bluetooth debugging tricks I found online and tried, but if they were of the form “If you do *X* and it results in *Y*, then the problem is probably *Z*”, then I did *X*, but it always resulted in something other than *Y*, leaving us at the rather unspecific initial description of “Bluetooth does not work”.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.0.11, NixOS, 26.11 (Zokor), 26.11pre1011622.a799d3e3886d`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/86qajb7wx25jji6mcmm7h26s7lsn0frl-nixos/nixos`

### Notify maintainers

[I was unable to find out who the maintainers of the bluetooth module are. The [`bluetooth.nix`](https://github.com/NixOS/nixpkgs/blob/a799d3e3886da994fa307f817a6bc705ae538eeb/nixos/modules/services/hardware/bluetooth.nix) file does not seem to have the `meta.maintainers` field.]

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530344
