From: "Dinth" <Dinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubikey-manager: Recent update breaks yubioath-flutter
Date: Fri, 12 Sep 2025 09:27:51 +0000
Message-ID: <442315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442315
X-GitHub-Login: Dinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Recent update of yubikey-manager (v5.8.0) breaks yubioath-flutter. An upcoming version of yubioath is meant to fix the issue, but for now i think that ykman should be frozen on the previous version until the fix is released

### Steps to reproduce

1. Install both yubioath-flutter and yubikey-manager from unstable
2. yubioath-flutter will be stuck on "The helper process is not responding"

### Expected behaviour

yubioath-flutter should work correctly

### Screenshots

_No response_

### Relevant log output
```console
21:46:22.694 [desktop.init] INFO: Logging initialized, outputting to stderr
21:46:22.696 [desktop.init] INFO: Window hidden on startup: false
21:46:22.696 [desktop.init] INFO: Starting Helper subprocess: /nix/store/ddzfgk53w4xyh3s94yf0yd9ah0rjp93f-yubioath-flutter-7.2.3/app/yubioath-flutter/helper/authenticator-helper
21:46:22.699 [desktop.init] INFO: Helper process started
21:46:22.700 [main] INFO: Running Yubico Authenticator...
{app_version: 7.2.3, dart: 3.8.1 (stable) (Wed May 28 00:47:25 2025 -0700) on "linux_x64", os: linux, os_version: Linux 6.16.5 #1-NixOS SMP PREEMPT_DYNAMIC Thu Sep  4 14:55:53 UTC 2025}
21:46:22.840 [helper] ERROR: Traceback (most recent call last):
21:46:22.840 [helper] ERROR:   File "/nix/store/9pj4nk0qri5g3qyb4mi7a26iaqi32fq2-yubioath-flutter-helper-7.2.3/bin/.authenticator-helper-wrapped", line 18, in <module>
21:46:22.840 [helper] ERROR:     from helper import run_rpc_pipes, run_rpc_socket
21:46:22.840 [helper] ERROR:   File "/nix/store/9pj4nk0qri5g3qyb4mi7a26iaqi32fq2-yubioath-flutter-helper-7.2.3/lib/python3.13/site-packages/helper/__init__.py",line 16, in <module>
21:46:22.840 [helper] ERROR:     from .device import RootNode
21:46:22.840 [helper] ERROR:   File "/nix/store/9pj4nk0qri5g3qyb4mi7a26iaqi32fq2-yubioath-flutter-helper-7.2.3/lib/python3.13/site-packages/helper/device.py", line 24, in <module>
21:46:22.840 [helper] ERROR:     from .fido import Ctap2Node
21:46:22.840 [helper] ERROR:   File "/nix/store/9pj4nk0qri5g3qyb4mi7a26iaqi32fq2-yubioath-flutter-helper-7.2.3/lib/python3.13/site-packages/helper/fido.py", line 30, in <module>
21:46:22.840 [helper] ERROR:     from ykman.hid import list_ctap_devices as list_ctap
21:46:22.840 [helper] ERROR:   File "/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/hid/__init__.py", line 38, in <module>
21:46:22.840 [helper] ERROR:     from .fido import list_ctap_devices
21:46:22.840 [helper] ERROR:   File "/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/hid/fido.py", line 9, in <module>
21:46:22.840 [helper] ERROR:     from ..device import YkmanDevice
21:46:22.840 [helper] ERROR:   File "/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/device.py",line 48, in <module>
21:46:22.840 [helper] ERROR:     from .hid import (
21:46:22.840 [helper] ERROR:         list_ctap_devices as _list_ctap_devices,
21:46:22.840 [helper] ERROR:     )
21:46:22.840 [helper] ERROR: ImportError: cannot import name 'list_ctap_devices' from partially initialized module 'ykman.hid' (most likely due to a circular import) (/nix/store/qb40318anr97c0cxr4sbq1alwffqa23m-python3.13-yubikey-manager-5.8.0/lib/python3.13/site-packages/ykman/hid/__init__.py)
[ERROR:flutter/runtime/dart_vm_initializer.cc(40)] Unhandled Exception: Bad state: No elements
*** *** *** *** *** *** *** *** *** *** *** *** *** *** *** ***
pid: 40679, tid: 140666359224000, name io.flutter.ui
os: linux arch: x64 comp: no sim: no
build_id: 'c01700374746af96d1ca0392cd3b8b1e'
isolate_dso_base: 7fef54028000, vm_dso_base: 7fef54028000
isolate_instructions: 7fef54322b80, vm_instructions: 7fef5431c000
#00 abs 00007fef5470eac4 virt 00000000006e6ac4 _kDartIsolateSnapshotInstructions+0x3ebf44
#01 abs 00007fef5470f096 virt 00000000006e7096 _kDartIsolateSnapshotInstructions+0x3ec516
#02 abs 00007fef5470efbe virt 00000000006e6fbe _kDartIsolateSnapshotInstructions+0x3ec43e
#03 abs 00007fef5470ef8e virt 00000000006e6f8e _kDartIsolateSnapshotInstructions+0x3ec40e
#04 abs 00007fef54771bdf virt 0000000000749bdf _kDartIsolateSnapshotInstructions+0x44f05f
#05 abs 00007fef546a923c virt 000000000068123c _kDartIsolateSnapshotInstructions+0x3866bc
#06 abs 00007fef546a91d7 virt 00000000006811d7 _kDartIsolateSnapshotInstructions+0x386657
#07 abs 00007fef54397825 virt 000000000036f825 _kDartIsolateSnapshotInstructions+0x74ca5
#08 abs 00007fef544bd12d virt 000000000049512d _kDartIsolateSnapshotInstructions+0x19a5ad
#09 abs 00007fef544bd0dd virt 00000000004950dd _kDartIsolateSnapshotInstructions+0x19a55d
#10 abs 00007fef544bd0b2 virt 00000000004950b2 _kDartIsolateSnapshotInstructions+0x19a532
#11 abs 00007fef54771bdf virt 0000000000749bdf _kDartIsolateSnapshotInstructions+0x44f05f
#12 abs 00007fef546a923c virt 000000000068123c _kDartIsolateSnapshotInstructions+0x3866bc
#13 abs 00007fef546a91d7 virt 00000000006811d7 _kDartIsolateSnapshotInstructions+0x386657
#14 abs 00007fef54397825 virt 000000000036f825 _kDartIsolateSnapshotInstructions+0x74ca5
#15 abs 00007fef5439786a virt 000000000036f86a _kDartIsolateSnapshotInstructions+0x74cea
#16 abs 00007fef5437b0b1 virt 00000000003530b1 _kDartIsolateSnapshotInstructions+0x58531
#17 abs 00007fef5437c46d virt 000000000035446d _kDartIsolateSnapshotInstructions+0x598ed
#18 abs 00007fef5437c362 virt 0000000000354362 _kDartIsolateSnapshotInstructions+0x597e2
#19 abs 00007fef5479bf43 virt 0000000000773f43 _kDartIsolateSnapshotInstructions+0x4793c3
#20 abs 00007fef544bd6ba virt 00000000004956ba _kDartIsolateSnapshotInstructions+0x19ab3a
#21 abs 00007fef54771bdf virt 0000000000749bdf _kDartIsolateSnapshotInstructions+0x44f05f
#22 abs 00007fef546a923c virt 000000000068123c _kDartIsolateSnapshotInstructions+0x3866bc
#23 abs 00007fef546a91d7 virt 00000000006811d7 _kDartIsolateSnapshotInstructions+0x386657
#24 abs 00007fef54397825 virt 000000000036f825 _kDartIsolateSnapshotInstructions+0x74ca5
#25 abs 00007fef5439786a virt 000000000036f86a _kDartIsolateSnapshotInstructions+0x74cea
#26 abs 00007fef5437b0b1 virt 00000000003530b1 _kDartIsolateSnapshotInstructions+0x58531
#27 abs 00007fef5437c46d virt 000000000035446d _kDartIsolateSnapshotInstructions+0x598ed
#28 abs 00007fef5437c527 virt 0000000000354527 _kDartIsolateSnapshotInstructions+0x599a7
#29 abs 00007fef5437c6dd virt 00000000003546dd _kDartIsolateSnapshotInstructions+0x59b5d
#30 abs 00007fef5479bf43 virt 0000000000773f43 _kDartIsolateSnapshotInstructions+0x4793c3
#31 abs 00007fef544bd6ba virt 00000000004956ba _kDartIsolateSnapshotInstructions+0x19ab3a
#32 abs 00007fef54771bdf virt 0000000000749bdf _kDartIsolateSnapshotInstructions+0x44f05f
#33 abs 00007fef546a923c virt 000000000068123c _kDartIsolateSnapshotInstructions+0x3866bc
#34 abs 00007fef546a91d7 virt 00000000006811d7 _kDartIsolateSnapshotInstructions+0x386657
#35 abs 00007fef54397825 virt 000000000036f825 _kDartIsolateSnapshotInstructions+0x74ca5
#36 abs 00007fef5437a390 virt 0000000000352390 _kDartIsolateSnapshotInstructions+0x57810
#37 abs 00007fef5437a2e8 virt 00000000003522e8 _kDartIsolateSnapshotInstructions+0x57768
#38 abs 00007fef545e1b41 virt 00000000005b9b41 _kDartIsolateSnapshotInstructions+0x2befc1
#39 abs 00007fef545e1a92 virt 00000000005b9a92 _kDartIsolateSnapshotInstructions+0x2bef12
#40 abs 00007fef54771a23 virt 0000000000749a23 _kDartIsolateSnapshotInstructions+0x44eea3
#41 abs 00007fef546f7f6a virt 00000000006cff6a _kDartIsolateSnapshotInstructions+0x3d53ea
#42 abs 00007fef544f2781 virt 00000000004ca781 _kDartIsolateSnapshotInstructions+0x1cfc01
#43 abs 00007fef544f2688 virt 00000000004ca688 _kDartIsolateSnapshotInstructions+0x1cfb08
#44 abs 00007fef54399941 virt 0000000000371941 _kDartIsolateSnapshotInstructions+0x76dc1
#45 abs 00007fef545e2a25 virt 00000000005baa25 _kDartIsolateSnapshotInstructions+0x2bfea5
#46 abs 00007fef5437ef50 virt 0000000000356f50 _kDartIsolateSnapshotInstructions+0x5c3d0
#47 abs 00007fef543398d2 virt 00000000003118d2 _kDartIsolateSnapshotInstructions+0x16d52
#48 abs 00007fef54771acd virt 0000000000749acd _kDartIsolateSnapshotInstructions+0x44ef4d
#49 abs 00007fef5433983e virt 000000000031183e _kDartIsolateSnapshotInstructions+0x16cbe
```
### Additional context

Upstream: https://github.com/Yubico/yubioath-flutter/issues/1992

### System metadata

michal@dinth-nixos-desktop:~/ > nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.5`
- channels(root): `"nixos-25.05"`
- nixpkgs: `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source`

### Notify maintainers

@benley @Lassulus @pinpox @NickCao
@lukegb
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442315
