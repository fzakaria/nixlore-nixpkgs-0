From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia driver: unable to resume from suspend
Date: Mon, 06 Jul 2026 18:39:02 +0000
Message-ID: <539036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539036
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Since the upgrade to 26.05 i can't resume from suspend.

After login, i see a black screen with a cursor that i can't move. I can switch to tty1 and see nvidia errors.

### Steps to reproduce

0. suspend the system
1. wake up computer by pressing any key on the keyboard
2. login (lightdm)

### Expected behaviour

be able to continue using the computer

### Screenshots

_No response_

### Relevant log output

dmesg:
```console
[Mon Jul  6 21:09:39 2026] NVRM: GPU at PCI:0000:01:00: GPU-4f644561-a4ec-7c79-3adf-6beb276cb35f
[Mon Jul  6 21:09:39 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 11 Error
[Mon Jul  6 21:09:39 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 18 Error
[Mon Jul  6 21:09:39 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405840=0xa2040800
[Mon Jul  6 21:09:39 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405848=0x80000000
[Mon Jul  6 21:09:39 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=1756, name=.gala-wrapped, Graphics Exception: channel 0x00000005, Class 0000c997, Offset 00000000, Data 00000000
[Mon Jul  6 21:09:39 2026] rfkill: input handler enabled
[Mon Jul  6 21:09:43 2026] r8169 0000:04:00.0 enp4s0: Link is Up - 1Gbps/Full - flow control rx/tx
[Mon Jul  6 21:09:44 2026] usb 1-1: current rate 16000 is different from the runtime rate 32000
[Mon Jul  6 21:09:44 2026] usb 1-1: current rate 16000 is different from the runtime rate 32000
[Mon Jul  6 21:09:44 2026] usb 1-1: current rate 16000 is different from the runtime rate 32000
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 11 Error
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 18 Error
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405840=0xa2040800
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405848=0x80000000
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3173, name=WebKitWebProces, Graphics Exception: channel 0x0000005c, Class 0000c997, Offset 00000000, Data 00000000
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 11 Error
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 18 Error
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405840=0xa2040800
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405848=0x80000000
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3173, name=WebKitWebProces, Graphics Exception: channel 0x0000003c, Class 0000c997, Offset 00000000, Data 00000000
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3173, name=WebKitWebProces, Graphics Exception: Shader Program Header 11 Error
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3173, name=WebKitWebProces, Graphics Exception: Shader Program Header 18 Error
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3173, name=WebKitWebProces, Graphics Exception: ESR 0x405840=0xa2040800
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3173, name=WebKitWebProces, Graphics Exception: ESR 0x405848=0x80000000
[Mon Jul  6 21:09:50 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3173, name=WebKitWebProces, Graphics Exception: channel 0x00000050, Class 0000c997, Offset 00000000, Data 00000000
[Mon Jul  6 21:09:51 2026] rfkill: input handler disabled
[Mon Jul  6 21:09:51 2026] [drm:nv_drm_atomic_apply_modeset_config [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Failed to initialize semaphore for plane fence
[Mon Jul  6 21:09:51 2026] [drm:nv_drm_atomic_commit [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Failed to apply atomic modeset.  Error code: -11
[Mon Jul  6 21:09:56 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3063, name=.epiphany-wrapp, Graphics Exception: Shader Program Header 18 Error
[Mon Jul  6 21:09:56 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3063, name=.epiphany-wrapp, Graphics Exception: ESR 0x405840=0x82040000
[Mon Jul  6 21:09:56 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3063, name=.epiphany-wrapp, Graphics Exception: ESR 0x405848=0x80000000
[Mon Jul  6 21:09:56 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=3173, name=WebKitWebProces, Graphics Exception: channel 0x0000004d, Class 0000c997, Offset 00000000, Data 00000000
[Mon Jul  6 21:10:58 2026] [drm:nv_drm_atomic_commit [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Flip event timeout on head 1
[Mon Jul  6 21:11:01 2026] [drm:nv_drm_atomic_commit [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Flip event timeout on head 1
[Mon Jul  6 21:11:01 2026] rfkill: input handler enabled
```
journal:
```console
Jul 06 20:02:48 gaming kernel: PM: suspend exit
Jul 06 20:02:48 gaming kernel: rfkill: input handler enabled
Jul 06 20:02:48 gaming systemd[1]: user.slice: Unit now thawed.
Jul 06 20:02:48 gaming systemd[1]: user-78.slice: Unit now thawed.
Jul 06 20:02:48 gaming systemd-sleep[21364]: Successfully thawed unit 'user.slice'.
Jul 06 20:02:48 gaming systemd[1]: user-1000.slice: Unit now thawed.
Jul 06 20:02:48 gaming systemd[1]: session-2.scope: Unit now thawed.
Jul 06 20:02:48 gaming systemd[1]: user@1000.service: Unit now thawed.
Jul 06 20:02:48 gaming systemd[1]: systemd-suspend.service: Deactivated successfully.
Jul 06 20:02:48 gaming systemd[1]: Finished System Suspend.
Jul 06 20:02:48 gaming io.elementary.monitor[1947]: GPUNvidia.vala:76: Could not query NV_CTRL_GPU_CORE_TEMPERATURE attribute!
Jul 06 20:02:48 gaming systemd[1]: Stopped target Sleep.
Jul 06 20:02:48 gaming systemd[1]: Reached target Suspend.
Jul 06 20:02:48 gaming systemd-logind[858]: Operation 'suspend' finished.
Jul 06 20:02:48 gaming systemd-resolved[714]: Closing all remaining TCP connections.
Jul 06 20:02:48 gaming systemd-resolved[714]: Resetting learnt feature levels on all servers.
Jul 06 20:02:48 gaming ModemManager[1687]: <msg> [sleep-monitor-systemd] system is resuming
Jul 06 20:02:48 gaming systemd[1]: Starting Load/Save RF Kill Switch Status...
Jul 06 20:02:48 gaming systemd[1]: Starting Logrotate Service...
Jul 06 20:02:48 gaming systemd[1]: Stopped target Suspend.
Jul 06 20:02:48 gaming systemd[1]: Stopping Sleep Actions...
Jul 06 20:02:48 gaming kernel: Generic FE-GE Realtek PHY r8169-0-400:00: attached PHY driver (mii_bus:phy_addr=r8169-0-400:00, irq=MAC)
Jul 06 20:02:48 gaming systemd[1]: sleep-actions.service: Deactivated successfully.
Jul 06 20:02:48 gaming systemd[1]: Stopped Sleep Actions.
Jul 06 20:02:48 gaming acpid[825]: client connected from 21503[0:0]
Jul 06 20:02:48 gaming acpid[825]: 1 client rule loaded
Jul 06 20:02:48 gaming systemd[1]: Stopped target Bluetooth Support.
Jul 06 20:02:48 gaming systemd[1]: Started Load/Save RF Kill Switch Status.
Jul 06 20:02:48 gaming systemd[1]: Reached target Bluetooth Support.
Jul 06 20:02:48 gaming systemd[1718]: Reached target Bluetooth.
Jul 06 20:02:48 gaming kernel: Bluetooth: hci1: RTL: fw version 0xdfc6d922
Jul 06 20:02:48 gaming kernel: r8169 0000:04:00.0 enp4s0: Link is Down
Jul 06 20:02:48 gaming systemd-timesyncd[521]: Network configuration changed, trying to establish connection.
Jul 06 20:02:48 gaming bluetoothd[828]: Battery Provider Manager created
Jul 06 20:02:48 gaming kernel: Bluetooth: MGMT ver 1.23
Jul 06 20:02:48 gaming bluetoothd[828]: Failed to set default system config for hci1
Jul 06 20:02:48 gaming systemd[1]: logrotate.service: Deactivated successfully.
Jul 06 20:02:48 gaming systemd[1]: Finished Logrotate Service.
Jul 06 20:02:48 gaming gala[1773]: g_settings_get_value: assertion 'G_IS_SETTINGS (settings)' failed
Jul 06 20:02:48 gaming gala[1773]: g_variant_get_type: assertion 'value != NULL' failed
Jul 06 20:02:48 gaming gala[1773]: g_variant_type_is_subtype_of: assertion 'g_variant_type_check (type)' failed
Jul 06 20:02:48 gaming gala[1773]: g_variant_get_boolean: assertion 'g_variant_is_of_type (value, G_VARIANT_TYPE_BOOLEAN)' failed
Jul 06 20:02:48 gaming gala[1773]: g_variant_unref: assertion 'value != NULL' failed
Jul 06 20:02:48 gaming gala[1773]: g_settings_get_value: assertion 'G_IS_SETTINGS (settings)' failed
Jul 06 20:02:48 gaming gala[1773]: g_variant_get_type: assertion 'value != NULL' failed
Jul 06 20:02:48 gaming gala[1773]: g_variant_type_is_subtype_of: assertion 'g_variant_type_check (type)' failed
Jul 06 20:02:48 gaming gala[1773]: g_variant_get_boolean: assertion 'g_variant_is_of_type (value, G_VARIANT_TYPE_BOOLEAN)' failed
Jul 06 20:02:48 gaming gala[1773]: g_variant_unref: assertion 'value != NULL' failed
Jul 06 20:02:48 gaming kernel: NVRM: GPU at PCI:0000:01:00: GPU-4f644561-a4ec-7c79-3adf-6beb276cb35f
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, pid=21503, name=X, Graphics Exception: Shader Program Header 11 Error
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, pid=21503, name=X, Graphics Exception: Shader Program Header 18 Error
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, pid=21503, name=X, Graphics Exception: ESR 0x405840=0xa2040800
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, pid=21503, name=X, Graphics Exception: ESR 0x405848=0x80000000
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, pid=2997, name=Logseq-OG, Graphics Exception: channel 0x0000001d, Class 0000c997, Offset 00000000, Data 00000000
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 11 Error
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 18 Error
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405840=0xa2040800
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405848=0x80000000
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, pid=17266, name=logseq, Graphics Exception: channel 0x00000020, Class 0000c997, Offset 00000000, Data 00000000
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 31, pid=502, name=systemd-modules, channel 0x01000023, intr 00000000. MMU Fault: ENGINE CE2_PBDMA0 HUBCLIENT_ESC faulted @ 0x1_21011000. Fault is of type FAULT_PDE ACCESS_TYPE_VIRT_READ
Jul 06 20:02:48 gaming kernel: NVRM: Xid (PCI:0000:01:00): 154, GPU recovery action changed from 0x0 (None) to 0x2 (Node Reboot Required)
Jul 06 20:02:48 gaming kernel: NVRM: nvGpuOpsReportFatalError: uvm encountered global fatal error 0x60, requiring os reboot to recover.
Jul 06 20:02:48 gaming acpid[825]: client connected from 21503[0:0]
Jul 06 20:02:48 gaming acpid[825]: 1 client rule loaded
Jul 06 20:02:48 gaming io.elementary.monitor[1947]: GPUNvidia.vala:76: Could not query NV_CTRL_GPU_CORE_TEMPERATURE attribute!
Jul 06 20:02:49 gaming systemd-logind[858]: New session 'c2' of user 'lightdm' with class 'greeter' and type 'x11'.
...
Jul 06 20:02:59 gaming acpid[825]: client 21503[0:0] has disconnected
Jul 06 20:02:59 gaming acpid[825]: client 21503[0:0] has disconnected
Jul 06 20:02:59 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 11 Error
Jul 06 20:02:59 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 18 Error
Jul 06 20:02:59 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405840=0xa2040800
Jul 06 20:02:59 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405848=0x80000000
Jul 06 20:02:59 gaming kernel: NVRM: Xid (PCI:0000:01:00): 13, pid=1773, name=.gala-wrapped, Graphics Exception: channel 0x00000005, Class 0000c997, Offset 00000000, Data
 00000000
Jul 06 20:02:59 gaming gala[1773]: Failed to make thread 'KMS thread' high priority scheduled: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Destination does not
 exist
...
Jul 06 20:03:00 gaming gala[1773]: Failed to make thread 'KMS thread' high priority scheduled: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Destination does not exist
Jul 06 20:03:00 gaming gala[22254]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Jul 06 20:03:00 gaming gala[22254]: > Warning:          Unsupported maximum keycode 709, clipping.
Jul 06 20:03:00 gaming gala[22254]: >                   X11 cannot support keycodes above 255.
Jul 06 20:03:00 gaming gala[22254]: > Warning:          Virtual modifier Hyper multiply defined
Jul 06 20:03:00 gaming gala[22254]: >                   Using 0, ignoring 0
Jul 06 20:03:00 gaming gala[22254]: > Warning:          Virtual modifier ScrollLock multiply defined
Jul 06 20:03:00 gaming gala[22254]: >                   Using 0, ignoring 0
Jul 06 20:03:00 gaming gala[22254]: Errors from xkbcomp are not fatal to the X server
Jul 06 20:03:00 gaming kernel: [drm:nv_drm_atomic_apply_modeset_config [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Failed to initialize semaphore for plane fence
Jul 06 20:03:00 gaming kernel: [drm:nv_drm_atomic_commit [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Failed to apply atomic modeset.  Error code: -11
...
Jul 06 20:07:45 gaming kernel: [drm:nv_drm_atomic_commit [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00000100] Flip event timeout on head 0
Jul 06 20:07:45 gaming kernel: rfkill: input handler enabled

...
Jul 06 20:08:19 gaming gala[1773]: gala_window_state_saver_save_window_state: assertion 'window != NULL' failed
Jul 06 20:08:19 gaming pipewire[2097]: mod.x11-bell: X11 I/O error handler called on display :0
Jul 06 20:08:19 gaming pipewire[2097]: mod.x11-bell: X11 display (:0) has encountered a fatal I/O error
Jul 06 20:08:19 gaming systemd[1718]: Stopping Gala on Wayland...
Jul 06 20:08:19 gaming systemd[1718]: Stopping PipeWire Multimedia Service...
```
### Additional context

I'm using the Pantheon desktop, which has a lot of issues since 25.11.

I'm using the default kernel version: 6.18.37
```console
modinfo nvidia | grep '^version'
version:        595.45.04
```
```
  # use proprietary gpu driver
  services.xserver.videoDrivers = [ "nvidia" ];

  # allow unfree firmware
  hardware.enableRedistributableFirmware = true;

  hardware.nvidia = {
    modesetting.enable = true;
    # Nvidia power management. Experimental, does cause sleep/suspend to fail.
    powerManagement.enable = false;
    nvidiaSettings = true;
    open = true;
    #package = config.boot.kernelPackages.nvidiaPackages.stable; #580
    package = config.boot.kernelPackages.nvidiaPackages.beta; #590
    #package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
    #  version = "580.126.09";
    #  sha256_64bit = "sha256-TKxT5I+K3/Zh1HyHiO0kBZokjJ/YCYzq/QiKSYmG7CY=";
    #  sha256_aarch64 = "sha256-c5PEKxEv1vCkmOHSozEnuCG+WLdXDcn41ViaUWiNpK0=";
    #  openSha256 = "sha256-ychsaurbQ2KNFr/SAprKI2tlvAigoKoFU1H7+SaxSrY=";
    #  settingsSha256 = "sha256-4SfCWp3swUp+x+4cuIZ7SA5H7/NoizqgPJ6S9fm90fA=";
    #  persistencedSha256 = "sha256-J1UwS0o/fxz45gIbH9uaKxARW+x4uOU1scvAO4rHU5Y=";
    #};
  };
```
It also happens with `package = config.boot.kernelPackages.nvidiaPackages.stable;`.
```
modinfo nvidia | grep '^version'
version:        595.71.05
```
#### Workaround

Use the driver from nixos-unstable:
```
  hardware.nvidia = {
    modesetting.enable = true;
    # Nvidia power management. Experimental, does cause sleep/suspend to fail.
    powerManagement.enable = false;
    nvidiaSettings = true;
    open = true;
    #package = config.boot.kernelPackages.nvidiaPackages.stable;
    #package = config.boot.kernelPackages.nvidiaPackages.beta;
    package = config.boot.kernelPackages.nvidiaPackages.mkDriver { # from nixos-unstable
      version = "595.84";
      sha256_64bit = "sha256-mcQE5SExvye8ptoCaNzOPr7cenOrF0BxqZXPGmxeugY=";
      sha256_aarch64 = "sha256-GloNdDFfmXFVu4FAlNNk2qzqLOuw2N5CKatKkcSrQxk=";
      openSha256 = "sha256-pEmA2tUcOKwUPKy6N0QvS49Pdut4/7Phs/JhjdyBcNY=";
      settingsSha256 = "sha256-QrnBM+sdWO4GanO62rxpHmRrjYkYpl5RD6fIiHq4C4A=";
      persistencedSha256 = "sha256-50xYdgx7EEThbaMp4QS8GADbxj0mhBXh8QQN0tWMwRg=";
    };
  };
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidia-x11/default.nix#L74-L79

I'm still seeing these lines in dmesg:
```
[Mon Jul  6 21:55:26 2026] NVRM: GPU at PCI:0000:01:00: GPU-4f644561-a4ec-7c79-3adf-6beb276cb35f
[Mon Jul  6 21:55:26 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 11 Error
[Mon Jul  6 21:55:26 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: Shader Program Header 18 Error
[Mon Jul  6 21:55:26 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405840=0xa2040800
[Mon Jul  6 21:55:26 2026] NVRM: Xid (PCI:0000:01:00): 13, Graphics Exception: ESR 0x405848=0x80000000
[Mon Jul  6 21:55:26 2026] NVRM: Xid (PCI:0000:01:00): 13, pid=1753, name=.gala-wrapped, Graphics Exception: channel 0x00000005, Class 0000c997, Offset 00000000, Data 00000000
[Mon Jul  6 21:57:11 2026] NVRM: VM: invalid mmap context
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.3869.95ca1e203c07`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"agenix, home-manager-26.05.tar.gz, nixos-26.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/snl5y2ljnxfaz7a7hih2f67n1wvj69jk-nixos-26.05/nixos`

#### Hardware

- Intel i9-9900K Prozessor mit 3,6GHz
- G.Skill Ripjaws 32 GB DDR4 RAM (3200 MHz)
-  Samsung 970 EVO Plus 1TB NVMe M.2 SSD
-  NVidia GeForce RTX 4070 mit 12 GB VRAM
-  Gigabyte Z390 UD Mainboard
-  Noctua NH-D15 Kühler
-  be quiet! Straight Power 11 650 Watt Netzteil
-  Antec One Midi Tower Gehäuse

### Notify maintainers

@Kiskae @edwtjo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539036
