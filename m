From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pcscd` loses all CCID readers permanently after S3 resume (unprivileged `User=pcscd` vs systemd `uaccess` ACL)
Date: Thu, 29 Oct 2026 10:55:54 +0000
Message-ID: <580462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580462
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

On NixOS, `pcscd` runs as the unprivileged `pcscd` user and reaches its readers only through
the *owning group* of `/dev/bus/usb/BBB/DDD`. systemd's `uaccess` mechanism rewrites the ACL of
every CCID/smartcard reader node and pins the owning-group entry to `---`. Therefore, whenever a
reader is enumerated **while a login session exists** (hotplug, resume from S3/Suspend-to-RAM),
`pcscd` cannot open the node and the reader is lost permanently, with `LIBUSB_ERROR_ACCESS` in the
log. A reboot restores it because cold enumeration happens before any session exists, which is why
the bug presents as "works after boot, dead after suspend".

This is not device-specific in principle: it applies to any CCID reader (`bInterfaceClass` `0b`) on
a system where `pcscd` relies on group membership. The ACR1252 is the device on which I hit it.

## Affected system

| Item | Value |
| --- | --- |
| Host | ASRock B850I Lightning WiFi, BIOS 4.10 |
| NixOS | `26.05.20261004.0d9e9b8 (Yarara)` |
| Kernel | `7.2.9` `#1-NixOS SMP PREEMPT_DYNAMIC Sat Oct 3 10:43:16 UTC 2026` |
| systemd | `260 (260.4)` |
| pcsc-lite | `2.4.1` (`pcsclite-with-polkit-2.4.1`) |
| ccid (libccid) | `1.7.1` |
| Reader | ACS `072f:223b` "ACR1252 Dual Reader", `bcdDevice 1.10` |
| Controller | `0000:0d:00.0` AMD 800 Series Chipset USB 3.x XHCI (subsystem ASMedia `1b21:1142`), driver `xhci-pci-prom21`, USB bus 6, port `6-10` |
| Services | `services.pcscd.enable = true`, `plugins = [ ccid acsccid ifdnfc ]`, TLP enabled |

## Symptom

Reader works after a cold boot. After a suspend/resume cycle:
```console
$ pcsc_scan
PC/SC device scanner
V 1.7.4 (c) 2001-2026, Ludovic Rousseau <ludovic.rousseau@free.fr>
Using reader plug'n play mechanism
Scanning present readers...
No reader found.
```
The device is present and correctly enumerated at the USB level:
```console
$ lsusb -d 072f:
Bus 006 Device 009: ID 072f:223b Advanced Card Systems, Ltd ACR1252 Dual Reader
```
`systemctl restart pcscd` does not recover it. Unplugging and replugging does not recover it.
Only a reboot does.

## Evidence

### 1. Resume tears down and re-enumerates the device (trigger)
```
Oct 28 19:34:37 cauldron kernel: xhci-pci-prom21 0000:0d:00.0: xHC error in resume, USBSTS 0x401, Reinit
Oct 28 19:34:37 cauldron kernel: usb 6-10: USB disconnect, device number 5
Oct 28 19:34:38 cauldron kernel: usb 6-10: new full-speed USB device number 9 using xhci-pci-prom21
Oct 28 19:34:38 cauldron kernel: usb 6-10: New USB device found, idVendor=072f, idProduct=223b, bcdDevice= 1.10
```
The xHCI core re-initialises the controller after resume, so the reader is destroyed and recreated
with a new device address (`6/5` -> `6/9`).

### 2. libccid keeps the dead handle, then is refused access to the new node (fatal)
```
Oct 28 19:34:38 cauldron pcscd[6669]: ccid_usb.c:1294:WriteUSB() write failed (6/5): -4 LIBUSB_ERROR_NO_DEVICE
Oct 28 19:34:39 cauldron pcscd[6669]: ../src/ifdwrapper.c:369:IFDStatusICC() Card not transacted: 617
Oct 28 19:34:39 cauldron pcscd[6669]: ../src/eventhandler.c:334:EHStatusHandlerThread() Error communicating to: ACS ACR1252 1S CL Reader [ACR1252 Dual Reader PICC] 00 00
Oct 28 19:34:44 cauldron pcscd[6669]: ccid_usb.c:672:OpenUSBByName() Can't libusb_open(6/9): LIBUSB_ERROR_ACCESS
Oct 28 19:34:44 cauldron pcscd[6669]: ccid_usb.c:672:OpenUSBByName() Can't libusb_open(6/9): LIBUSB_ERROR_ACCESS
```
`pcscd` correctly detects the new device (`6/9`) and is denied by the kernel. After these two failed
attempts it stops retrying entirely: the reader stays absent for the following 16 hours while the
device remains present on the bus.

### 3. The node ACL denies the `pcscd` group
```console
$ ls -l /dev/bus/usb/006/009
crw-rw-r--+ 1 root pcscd 189, 648 Oct 28 19:34 /dev/bus/usb/006/009

$ getfacl -p /dev/bus/usb/006/009
# file: /dev/bus/usb/006/009
# owner: root
# group: pcscd
user::rw-
user:artem:rw-
group::---
mask::rw-
other::r--
```
Note that `ls` displays the ACL *mask* in the group field, so the node appears to be group-accessible
while it is not. Permission resolution for a process whose group matches the owning group stops at the
group class: effective permission = `group::---` AND `mask::rw-` = `---`. It never falls through to
`other::r--`, which would be useless anyway for the `O_RDWR` open that libusb performs.

Daemon identity and unit (from the package, via `systemd.packages = [ cfg.package ]`):
```console
$ ps -eo pid,user,group,cmd -C pcscd
  6669 pcscd    pcscd    /nix/store/jjzll7d6mr3b6aqka9blh67cp9cadii0-pcsclite-with-polkit-2.4.1/bin/pcscd -f -x -c /nix/store/2542vjl85yz4z47k1qh1v8bxk0m8ki6q-reader.conf

$ getent passwd pcscd; getent group pcscd
pcscd:x:987:978::/var/empty:/run/current-system/sw/bin/nologin
pcscd:x:978:
```
## Root cause

Rule evaluation order (all rule sets are merged and sorted globally by filename; confirmed with
`udevadm test` on the device syspath):

1. `60-fido-id.rules:10` — `SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{ID_USB_INTERFACES}=="*:0b????:*", ENV{ID_SMARTCARD_READER}="1"`
2. `60-fido-id.rules:12` — `ENV{ID_SMARTCARD_READER}=="1", TAG+="security-device"`
3. `70-uaccess.rules:49` — `ENV{ID_SMARTCARD_READER}=="?*", TAG+="uaccess"`
4. `73-seat-late.rules:16` — `TAG=="uaccess|xaccess-*", ENV{MAJOR}!="", RUN{builtin}+="uaccess"`
   installs an ACL of `owner rw` + `named session user rw`, with `ACL_GROUP_OBJ` pinned to `---`.
5. `92_pcscd_ccid.rules:12` (shipped by `ccid`) — `ENV{ID_USB_INTERFACES}=="*:0b0000:*", GROUP="pcscd"`.
   The subsequent `chmod(0664)` updates the *mask* class and `other`, but the POSIX ACL
   `group::` entry is untouched by `chmod`, so it stays `---`.
```
6-10: .../50-udev-default.rules:74 MODE="0664": Set mode: 0664
6-10: .../73-seat-late.rules:16 RUN{builtin}+="uaccess": Set command: uaccess
6-10: /etc/udev/rules.d/92_pcscd_ccid.rules:12 GROUP="pcscd": Set group ID: 978
6-10: CURRENT_TAGS=:systemd:security-device:seat:uaccess:
```
systemd's model is that a smartcard reader belongs to the *active local user*. NixOS's model is that a
*daemon* owns it via group membership. The two are incompatible, and `uaccess` wins.

Why cold boot works (inference, consistent with all observations above): during cold udev processing
no logind session exists yet, so `uaccess` installs no named-user entry and the node keeps plain
`root:pcscd 0664` semantics. Any event with an active session — resume, hotplug, port move — produces
the poisoned ACL.

## Reproduction

1. `services.pcscd.enable = true;` on a desktop system with a CCID reader, graphical session active.
2. Boot: reader is listed by `pcsc_scan`.
3. `systemctl suspend`, resume, or simply unplug/replug the reader while logged in.
4. `pcsc_scan` reports `No reader found`; `journalctl -u pcscd` shows `OpenUSBByName() ... LIBUSB_ERROR_ACCESS`; `getfacl` on the node shows `group::---`.

Predicted (derived from the mechanism, not yet verified on another machine): step 3 needs no suspend at
all — a plain hotplug while a session is active is sufficient, for any CCID reader. That should make it
reproducible for maintainers on generic hardware, and also means this bug is not limited to the resume
path.

## Secondary problem: libccid does not recover a re-appearing reader

Independent of permissions, `libccid` abandons a reader after a couple of failed opens and never probes
the bus again while the daemon lives:
```
ccid_usb.c:672:OpenUSBByName() Can't libusb_open(6/9): LIBUSB_ERROR_ACCESS
```
(two occurrences, then silence, device still present 16 h later)

Consequences: (a) fixing node permissions after the fact does not bring the reader back without a
`pcscd` restart; (b) even after the ACL issue is resolved, any transient open failure during a resume
race permanently removes the reader. A bounded re-probe (or relying on the udev hotplug event to retry
`OpenUSBByName` unconditionally) belongs in pcsc-lite/libccid upstream.

## Workaround used locally (confirmed working, 2026-10-29)

Run the daemon as root, i.e. the way Debian and Arch ship it, where the zeroed `group::` ACL entry is
invisible:
```nix
systemd.services.pcscd.serviceConfig.User = "root";
```
This removes the dependency on an ACL class that `uaccess` controls, is race-free, and survives both
resume and session/seat switches. The unit's remaining hardening (`ProtectSystem=strict`,
`CapabilityBoundingSet=` empty, `NoNewPrivileges`, `PrivateTmp`, `ProtectProc=invisible`) stays in force.

## Proposed upstream fixes

1. **Default `pcscd` to root in the NixOS module** (or stop overriding the group-based access model),
   matching other distributions. One line, no ordering subtleties, closes the entire class of bug for
   all CCID readers rather than one device.

2. **Keep the unprivileged user and opt CCID devices out of `uaccess`.** The rule must be evaluated
   after `70-uaccess.rules:49` and before `73-seat-late.rules:16`, because line 16 tests the tag at that
   point in rule processing and a `99-*` rule cannot cancel a builtin already recorded there. Note that
   `services.udev.extraRules` lands in `/etc/udev/rules.d/99-local.rules`, i.e. too late, so the
   filename must be pinned:

   ```nix
   environment.etc."udev/rules.d/72-ccid-no-uaccess.rules".text = ''
     # pcscd relies on the owning group; the uaccess builtin pins ACL_GROUP_OBJ to ---.
     ACTION=="add", SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ENV{ID_SMARTCARD_READER}=="?*", TAG-="uaccess"
   '';
   ```
   Trade-off: local users lose direct libusb access to readers, so tools that bypass PC/SC (`acs_tool`,
   raw libnfc-style access) need root. `security-device` and `systemd` tags remain, so `smartcard.target`
   is still pulled in. Option 2 also needs verification that logind stops rewriting the ACL once the tag
   is gone (`udevadm test ... | grep -c 'RUN{builtin}+="uaccess"'` must report `0`).

3. **Not viable as a fix**, recorded to save the next person the time:
   - `chmod`/`MODE="0666"` in a late rule — `chmod` only rewrites owner/mask/other classes, the denying
     `group::` entry is untouched.
   - a `99-*` rule with `setfacl -m g::rw %N` — works on the live node but races both `pcscd`'s reopen
     and logind re-applying `uaccess` on session activation. Fine as a manual repair, not as a fix.
   - restarting `pcscd` on resume — necessary but not sufficient; the reopen hits `EACCES` again.

## Recovery on a live system without rebooting
```sh
dev=$(lsusb -d 072f:223b | awk '{gsub(/:$/,"",$4); print "/dev/bus/usb/"$2"/"$4}')
sudo setfacl -m g::rw,m::rw "$dev"   # repairs ACL_GROUP_OBJ, which chmod cannot touch
sudo systemctl restart pcscd         # drops the stale handle to the old device address
pcsc_scan
```
## Notes specific to this machine (not part of the NixOS bug)

- The resume failure itself is a controller-level issue: `0000:0d:00.0` (AMD PROM21, ASMedia subsystem)
  returns `xHC error in resume, USBSTS 0x401, Reinit`, forcing a full re-enumeration of bus 6. Userspace
  cannot prevent it; moving the reader to a chipset-native controller (`0f:00.3`, `0f:00.4`, `10:00.0`,
  driver `xhci_hcd`) avoids the teardown. The NixOS-side bug is that the re-enumeration is fatal instead
  of transparent.
- `92_pcscd_ccid.rules:77` sets `ATTR{power/control}="auto"` for all CCID devices; combined with
  `usbcore.autosuspend=2` and TLP this is a separate source of dropouts for this reader class.
- Belt and braces for the libccid recovery gap until it is fixed upstream:

  ```nix
  systemd.services.pcscd-rescan = {
    description = "Rescan PC/SC readers after resume";
    wantedBy = [ "suspend.target" ];
    after = [ "sleep.target" ];
    serviceConfig = {
      type = "oneshot";
      execStart = "${pkgs.systemd}/bin/systemctl try-restart pcscd.service";
    };
  };
  ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580462
