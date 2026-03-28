From: "LeonFroelje" <LeonFroelje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel: NULL pointer dereference when connecting bluetooth mouse
Date: Sat, 28 Mar 2026 14:21:33 +0000
Message-ID: <504376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504376
X-GitHub-Login: LeonFroelje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have updated my NixOS system yesterday and since then whenever I try to use my Bluetooth mouse (Logitech M750) my system crashes.
The moment the mouse connects via Bluetooth, the system immediately crashes. The keyboard (Logitech K950) works fine, however.  The system also works just fine up until the point I try to use the mouse.
I am not entirely sure which package this concerns, I tried to look for anything involving HID, but didn't find anything.  Before the update everything worked fine.

### Steps to reproduce

- Boot system
- Login
- Try to use mouse
- System crashes

### Expected behavior

- Boot system
- Login
- Try to use mouse
- System doesn't crash

### Screenshots

_No response_

### Relevant log output
```console
Mär 28 14:58:14 pc-leon kernel: input: Logi K950 Keyboard as /devices/virtual/misc/uhid/0005:046D:B386.0004/input/input21
Mär 28 14:58:14 pc-leon kernel: input: Logi K950 as /devices/virtual/misc/uhid/0005:046D:B386.0004/input/input22
Mär 28 14:58:14 pc-leon kernel: input: Logi K950 as /devices/virtual/misc/uhid/0005:046D:B386.0004/input/input23
Mär 28 14:58:14 pc-leon kernel: hid-generic 0005:046D:B386.0004: input,hidraw3: BLUETOOTH HID v0.08 Keyboard [Logi K950] on f4:3b:d8:6f:3a:14
Mär 28 14:58:16 pc-leon kernel: input: Logi K950 as /devices/virtual/misc/uhid/0005:046D:B386.0004/input/input25
Mär 28 14:58:16 pc-leon kernel: hid-vivaldi 0005:046D:B386.0004: input,hidraw3: BLUETOOTH HID v0.08 Keyboard [Logi K950] on f4:3b:d8:6f:3a:14
Mär 28 14:58:36 pc-leon kernel: input: Logi M750 Mouse as /devices/virtual/misc/uhid/0005:046D:B02C.0005/input/input26
Mär 28 14:58:36 pc-leon kernel: hid-generic 0005:046D:B02C.0005: input,hidraw4: BLUETOOTH HID v0.14 Mouse [Logi M750] on f4:3b:d8:6f:3a:14
Mär 28 14:58:36 pc-leon kernel: mousedev: PS/2 mouse device common for all mice
Mär 28 14:58:36 pc-leon kernel: BUG: kernel NULL pointer dereference, address: 0000000000000028
Mär 28 14:58:36 pc-leon kernel: #PF: supervisor read access in kernel mode
Mär 28 14:58:36 pc-leon kernel: #PF: error_code(0x0000) - not-present page
Mär 28 14:58:36 pc-leon kernel: PGD 1adf66067 P4D 1adf66067 PUD 0 
Mär 28 14:58:36 pc-leon kernel: Oops: Oops: 0000 [#1] SMP NOPTI
Mär 28 14:58:36 pc-leon kernel: CPU: 1 UID: 1000 PID: 3000 Comm: .kwin_wayland-w Tainted: P           O        6.18.19 #1-NixOS PREEMPT(lazy) 
Mär 28 14:58:36 pc-leon kernel: Tainted: [P]=PROPRIETARY_MODULE, [O]=OOT_MODULE
Mär 28 14:58:36 pc-leon kernel: Hardware name: Gigabyte Technology Co., Ltd. B760M DS3H DDR4/B760M DS3H DDR4, BIOS F3 03/07/2023
Mär 28 14:58:36 pc-leon kernel: RIP: 0010:_nv000582kms+0x4/0x10 [nvidia_modeset]
Mär 28 14:58:36 pc-leon kernel: Code: 87 50 01 00 00 60 6b 4f c9 48 c7 87 38 01 00 00 b0 69 4f c9 48 c7 87 40 01 00 00 80 6d 4f c9 c3 66 0f 1f 44 00 00 f3 0f 1e fa <0f> b6 47 28 c3 0f 1f 80 00 00 00 00 89 c9 48 8d 04 49 48 c1 e0 04
Mär 28 14:58:36 pc-leon kernel: RSP: 0018:ffffd30107c4fc38 EFLAGS: 00010206
Mär 28 14:58:36 pc-leon kernel: RAX: ffffffffc94f71a0 RBX: ffff89d9f2842b00 RCX: 0000040000000000
Mär 28 14:58:36 pc-leon kernel: RDX: 0000000000000000 RSI: ffff89d972461ff2 RDI: 0000000000000000
Mär 28 14:58:36 pc-leon kernel: RBP: ffffd30107c4fc68 R08: ffff89d9757b51d8 R09: 0000000000000000
Mär 28 14:58:36 pc-leon kernel: R10: ffff89d972462018 R11: ffffd30107c4fb90 R12: 0000000000000000
Mär 28 14:58:36 pc-leon kernel: R13: ffff89d9f2842b08 R14: 0000000000000000 R15: 0000000000000000
Mär 28 14:58:36 pc-leon kernel: FS:  00007fe394bc3d00(0000) GS:ffff89dd689d0000(0000) knlGS:0000000000000000
Mär 28 14:58:36 pc-leon kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
Mär 28 14:58:36 pc-leon kernel: CR2: 0000000000000028 CR3: 0000000122fc4006 CR4: 0000000000f72ef0
Mär 28 14:58:36 pc-leon kernel: PKRU: 55555554
Mär 28 14:58:36 pc-leon kernel: Call Trace:
Mär 28 14:58:36 pc-leon kernel:  <TASK>
Mär 28 14:58:36 pc-leon kernel:  nv_drm_framebuffer_create+0x20c/0x450 [nvidia_drm]
Mär 28 14:58:36 pc-leon kernel:  drm_internal_framebuffer_create+0x426/0x5a0
Mär 28 14:58:36 pc-leon kernel:  ? __pfx_drm_mode_addfb2_ioctl+0x10/0x10
Mär 28 14:58:36 pc-leon kernel:  drm_mode_addfb2+0x47/0x110
```
### Additional context
When booting the system using a previous generation and then updating to the new generation everything works fine. The issue only occurs after I boot into the updated generation.

### System metadata

This is the system metadata before the update
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260107.5912c17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source`
```
This is the metadata after the update
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504376
