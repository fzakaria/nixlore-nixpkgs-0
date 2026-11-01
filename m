From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pcscd` loses all CCID readers permanently after S3 resume (unprivileged `User=pcscd` vs systemd `uaccess` ACL)
Date: Sun, 01 Nov 2026 23:55:55 +0000
Message-ID: <580462.c6565794473@nixpkgs.nixlore.dev>
In-Reply-To: <580462@nixpkgs.nixlore.dev>
References: <580462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580462#issuecomment-6565794473
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two findings since the original report change what the report should be used for, and one recommendation in it is wrong.

Environment unchanged: NixOS `26.05.20261004.0d9e9b8`, kernel `7.2.9`, systemd `260.4`,
pcsc-lite `2.4.1`, libccid `1.7.1`, ACS `072f:223b`, `sleep state = [deep]` (S3, not s2idle).
`serviceConfig.User = "root"` remains applied, so the ACL path below is no longer live on this host.

### 1. The reported symptom is only the loud variant. There is a silent one.

The original report describes `pcsc_scan` printing `No reader found`. That is what happens when
resume re-enumerates the device and `pcscd` is refused access to the new node — the NixOS bug, and
the diagnosis stands.

With the ACL bug fixed (`User = "root"`), a *different* failure appears on later suspend/resume
cycles of the same boot. The reader is not lost. It is listed as working:
```console
$ pcsc_scan -c -n
 Reader 0: ACS ACR1252 1S CL Reader [ACR1252 Dual Reader PICC] 00 00
  Card state: Card inserted, Shared Mode,
  ATR: 3B 8D 80 01 80 73 C0 21 C0 57 59 75 62 69 4B 65 79 F9
```
and nothing can use it:
```
connect(shared)              rv=00000000   (43.12 s to return)
get_atr                      rv=8010000b   (SCARD_E_SHARING_VIOLATION)
tx_get_status                — never completes, process killed at 60 s
```
`timeout 12 opensc-tool -r 'ACS ACR1252 …' -s '00:A4:04:00:08:A0:00:00:05:27:21:01:01'` → `rc=124`.
`timeout 25 gpg --card-status` → terminated by timeout, no output.

Kernel side, the difference is stark. Loud variant:
```
00:06:32 kernel: xhci-pci-prom21 0000:0d:00.0: xHC error in resume, USBSTS 0x401, Reinit
00:06:32 kernel: usb 6-10: USB disconnect, device number 4
00:06:33 kernel: usb 6-10: new full-speed USB device number 6 using xhci-pci-prom21
00:06:35 pcscd: ccid_usb.c:1294:WriteUSB() write failed (6/4): -4 LIBUSB_ERROR_NO_DEVICE
```
Silent variant, two further cycles of the same boot:
```
00:31:31 kernel: PM: suspend entry (deep)
00:31:42 kernel: ACPI: PM: Waking up from system sleep state S3
00:47:53 kernel: PM: suspend entry (deep)
00:49:51 kernel: ACPI: PM: Waking up from system sleep state S3
```
No `xHC error in resume`, no port or device messages, device address unchanged (`6-10` still
address 6). No udev event of any kind, so `pcscd` is never notified and keeps its handle. The first
transaction afterwards logs:
```
00:51:47 pcscd: commands.c:1650:CCID_Receive Activity aborted by Host
00:51:47 pcscd: ../src/ifdwrapper.c:548:IFDTransmit() Card not transacted: 612
00:51:47 pcscd: ../src/winscard.c:1622:SCardTransmit() Card not transacted: rv=SCARD_E_NOT_TRANSACTED
```
and the daemon then reports the reader as present and card-inserted indefinitely.

Recovery is `systemctl restart pcscd` — no replug, no reboot. Immediately afterwards the same
sequence completes: ATR in 0.05 s, `SELECT` returning `SW=9000` in 0.30 s, `gpg --card-status`
returns the full card record. The reader and card were never at fault.

**Why this matters for this issue:** the proposed `User = "root"` fix is necessary but *not
sufficient* on this hardware. A reader that advertises itself as functional while every operation
hangs is a worse failure to triage than `No reader found`, because nothing in the log identifies it
as a PC/SC transport problem. Readers who apply the module change and still see smartcard failures
after resume are probably hitting this, not a residual ACL problem — check whether `pcsc_scan` lists
the reader. If it does, this issue is not the cause.

### 2. Recommendation in "Notes specific to this machine" is wrong: `power/control="on"` fixes neither variant

The original report notes that `92_pcscd_ccid.rules:77` sets `ATTR{power/control}="auto"` and calls
it "a separate source of dropouts for this reader class", implying that forcing `on` is a
mitigation. Tested directly, with the rule live:
```console
$ cat /sys/bus/usb/devices/6-10/power/control
on
$ cat /sys/bus/usb/devices/6-10/power/runtime_status
active
```
Both failure modes still occurred, with runtime suspend disabled for the device. Runtime PM is
excluded as a cause; the rule is harmless but should not be recommended as a fix for this issue.

### 3. The libccid gap has a second, worse form

The original report's "Secondary problem" section covers one case: repeated `LIBUSB_ERROR_ACCESS`
from `OpenUSBByName()`, then silence. That case at least logs its own cause.

The silent variant has no error at all in the transport layer. `pcscd` holds a handle to a USB
device the kernel believes is intact, receives no hotplug event, and has no mechanism to notice that
no transaction can complete. It continues to serve cached reader and card state to clients. Suggested
upstream changes for this form (filed separately, see below): mark a slot for re-initialisation after
N consecutive ICC failures on a device still present on the bus; stop presenting "card inserted" when
the ICC state cannot be confirmed; and retry `OpenUSBByName()` on a backoff rather than abandoning
the slot after two attempts.

### 4. The resume-hook snippet in the original report does not run after resume

This one I got wrong myself and propagated into my own configuration, so it is worth stating
plainly. `systemd.special(7)`:

> In order to hook program code after the actual system sleep operation (i.e. to be run after the
> system woke up again), place the command in `ExecStop=` instead, and make sure to enable
> `StopWhenUnneeded=` and `RemainAfterExit=`.

A unit pulled in by `sleep.target` with `After=sleep.target` and the command in `ExecStart=` is
started on the way *into* sleep, not on the way out. The unit I am running, which is derived from
that snippet, illustrates the failure — `systemctl list-dependencies sleep.target` currently shows:
```
sleep.target
○ ├─pcscd-recover.service     <- inactive, and did nothing across three resumes
  ├─sleep-actions.service     <- active
  └─tlp-sleep.service         <- active
```
The two units on this machine that *do* fire correctly both use the documented shape (`Before=`,
`RemainAfterExit=`, work in `ExecStop=`):
```ini
# tlp-sleep.service
Before=sleep.target
StopWhenUnneeded=yes
Type=oneshot
RemainAfterExit=yes
ExecStart=… tlp suspend
ExecStop=…  tlp resume
WantedBy=sleep.target
```
The correct form of the recovery hook is therefore:
```nix
systemd.services.pcscd-recover = {
  description = "Restart PC/SC after resume";
  wantedBy = [ "sleep.target" ];
  unitConfig = {
    Before = [ "sleep.target" ];
    StopWhenUnneeded = true;
  };
  serviceConfig = {
    type = "oneshot";
    remainAfterExit = true;
    # nothing on the way in; restart on the way out, when sleep.target stops
    execStop = "${pkgs.systemd}/bin/systemctl try-restart pcscd.service";
  };
};
```
Until that is corrected, the hook is not what recovers the reader on this machine — the manual
`systemctl restart pcscd` is. Anyone applying the snippet from the original report will get a unit
that stops `pcscd` immediately before suspend and never brings it back.

A second trap in the same unit, found only after rebuilding: `systemd.services.<name>.serviceConfig`
keys are written to the unit file **verbatim**, so they must be systemd-native CamelCase. Writing
`execStop = …` instead of `ExecStop = …` produces a unit file that systemd rejects at load time with
a warning that is easy to miss, and the unit silently never runs:
```
/etc/systemd/system/pcscd-recover.service:10: Unknown key 'execStop' in section [Service], ignoring.
/etc/systemd/system/pcscd-recover.service:11: Unknown key 'remainAfterExit' in section [Service], ignoring.
/etc/systemd/system/pcscd-recover.service:12: Unknown key 'type' in section [Service], ignoring.
pcscd-recover.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
```
NixOS evaluates this configuration without complaint. `systemctl status <unit>` reports
`Loaded: bad-setting`, which is the only cheap signal that the generated unit is invalid.

One more note on verification, since the obvious check does not work: `sleep.target` is **inactive**
between suspend cycles, so `systemctl is-active pcscd-recover` reads `inactive` on a correctly
configured system and proves nothing. The check has to be temporal, taken after a resume:
```sh
journalctl -u pcscd-recover -b --no-pager -o short-monotonic | tail
journalctl -b -o short-monotonic --no-pager | grep "Waking up from system sleep" | tail -1
```
A working hook shows `Stopping Restart PC/SC after resume…` a few hundred milliseconds after the
`Waking up` line, the same shape `tlp-sleep.service` produces:
```
[ 2519.605838] systemd[1]: Starting TLP suspend/resume...
[ 2519.693953] systemd[1]: Finished TLP suspend/resume.
[ 2554.751569] kernel: ACPI: PM: Waking up from system sleep state S3
[ 2554.829984] systemd[1]: Stopping TLP suspend/resume...
[ 2555.039371] systemd[1]: tlp-sleep.service: Deactivated successfully.
```
Also relevant: the packaged unit passes `-x`, i.e. `--auto-exit` in pcsc-lite 2.4.1 (`pcscd --help`:
"`-x, --auto-exit  pcscd will quit after 60 seconds of inactivity`"; idle lifetime measured at 63–65 s).
That accidental 60-second process death is currently the only thing that sometimes heals the silent
variant. Anyone who makes `pcscd` resident by dropping `--auto-exit` will convert an intermittent
wedge into a permanent one unless a resume-triggered restart is added at the same time.

### 5. Controller identification, since it affects who reads this report

`0000:0d:00.0` is `1022:43fc` — AMD 800 Series Chipset USB 3.x XHCI, i.e. Promontory 21, the USB
block present on essentially every AM5 board. `1b21:1142` is the *subsystem* ID. `lsusb -t` prints
the string "ASM1142 USB 3.1 Host Controller" for it, which has sent at least two people looking for
ASMedia driver bugs. Searching for the failure therefore needs `1022:43fc` and `xhci-pci-prom21`.

Relevant to the trigger: no PROM21 device ID (`43f7`, `43f9`, `43fa`, `43fc`, `43fd`) carries a
resume quirk in `xhci_pci_quirks()`, while `XHCI_RESET_ON_RESUME` is applied to a dozen other
controllers that cannot save/restore. `xhci-pci-prom21.c` adds no USB or resume behaviour of its own
(it is `xhci_pci_common_probe()` plus an hwmon auxiliary device), so the resume path is entirely
generic. The root cause of the re-enumeration is being reported to `linux-usb@vger.kernel.org`
separately.

The CPU-native controllers on this host, which avoid the teardown, are `1022:15b6`, `1022:15b7`
(USB 3.1 xHCI) and `1022:15b8` (USB 2.0 xHCI). Keyboard and mouse on `1022:15b7` survive every
resume described above without incident.
