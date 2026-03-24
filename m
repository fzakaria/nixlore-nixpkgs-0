From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: samba: nmbd crashes on startup
Date: Tue, 24 Mar 2026 08:21:01 +0000
Message-ID: <502964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502964
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `nmbd` daemon crashes on startup:

### Steps to reproduce

Enable `services.samba.enable` on nixpkgs 6c9a78c09ff4d6c21d0319114873508a6ec01655 .
I'm not sure yet if any particular configuration causes it, but my settings files are pretty vanilla.

### Expected behaviour

`nmbd` should not crash.

### Screenshots

_No response_

### Relevant log output
```console
Mar 24 08:47:57 servername nmbd[11930]: [2026/03/24 08:47:57.552190,  0] ../../lib/util/fault.c:178(smb_panic_log)
Mar 24 08:47:57 servername nmbd[11930]:   ===============================================================
Mar 24 08:47:57 servername nmbd[11930]: [2026/03/24 08:47:57.552308,  0] ../../lib/util/fault.c:179(smb_panic_log)
Mar 24 08:47:57 servername nmbd[11930]:   INTERNAL ERROR: Signal 6: Aborted in nmbd () () pid 11930 (4.22.7)
Mar 24 08:47:57 servername nmbd[11930]: [2026/03/24 08:47:57.552361,  0] ../../lib/util/fault.c:186(smb_panic_log)
Mar 24 08:47:57 servername nmbd[11930]:   If you are running a recent Samba version, and if you think this problem is not yet fixed in the latest versions, please consider reporting this bug, see https://wiki.samba.org/index.php/Bug_Repor>
Mar 24 08:47:57 servername nmbd[11930]: [2026/03/24 08:47:57.552432,  0] ../../lib/util/fault.c:191(smb_panic_log)
Mar 24 08:47:57 servername nmbd[11930]:   ===============================================================
Mar 24 08:47:57 servername nmbd[11930]: [2026/03/24 08:47:57.552480,  0] ../../lib/util/fault.c:192(smb_panic_log)
Mar 24 08:47:57 servername nmbd[11930]:   PANIC (pid 11930): Signal 6: Aborted in 4.22.7
Mar 24 08:47:57 servername nmbd[11930]: [2026/03/24 08:47:57.552695,  0] ../../lib/util/fault.c:261(log_stack_trace)
Mar 24 08:47:57 servername nmbd[11930]:   BACKTRACE:
Mar 24 08:47:57 servername nmbd[11930]:    #0 log_stack_trace + 0x33 [ip=0x7f77c1495613] [sp=0x7ffd7677cb00]
Mar 24 08:47:57 servername nmbd[11930]:    #1 smb_panic + 0x11 [ip=0x7f77c1495a11] [sp=0x7ffd7677d450]
Mar 24 08:47:57 servername nmbd[11930]:    #2 sig_fault + 0x7d [ip=0x7f77c1495abd] [sp=0x7ffd7677d470]
Mar 24 08:47:57 servername nmbd[11930]:    #3 <unknown symbol> [ip=0x7f77c1253790] [sp=0x7ffd7677d540]
Mar 24 08:47:57 servername nmbd[11930]:    #4 __pthread_kill_implementation + 0x12c [ip=0x7f77c12b0dcc] [sp=0x7ffd7677daf0]
Mar 24 08:47:57 servername nmbd[11930]:    #5 gsignal + 0x1e [ip=0x7f77c125365e] [sp=0x7ffd7677db40]
Mar 24 08:47:57 servername nmbd[11930]:    #6 abort + 0x26 [ip=0x7f77c123a350] [sp=0x7ffd7677db60]
Mar 24 08:47:57 servername nmbd[11930]:    #7 __libc_message_impl.cold + 0x5 [ip=0x7f77c123b3c8] [sp=0x7ffd7677dc20]
Mar 24 08:47:57 servername nmbd[11930]:    #8 __fortify_fail + 0x19 [ip=0x7f77c1342b79] [sp=0x7ffd7677dd60]
Mar 24 08:47:57 servername nmbd[11930]:    #9 __chk_fail + 0x14 [ip=0x7f77c1342444] [sp=0x7ffd7677dd70]
Mar 24 08:47:57 servername nmbd[11930]:    #10 __strlcpy_chk + 0x19 [ip=0x7f77c13441d9] [sp=0x7ffd7677dd80]
Mar 24 08:47:57 servername nmbd[11930]:    #11 become_local_master_browser + 0xbc [ip=0x55b07e12d4ec] [sp=0x7ffd7677dd90]
Mar 24 08:47:57 servername nmbd[11930]:    #12 run_elections + 0x117 [ip=0x55b07e130427] [sp=0x7ffd7677ddc0]
Mar 24 08:47:57 servername nmbd[11930]:    #13 main + 0x793 [ip=0x55b07e129993] [sp=0x7ffd7677de60]
Mar 24 08:47:57 servername nmbd[11930]:    #14 __libc_start_call_main + 0x75 [ip=0x7f77c123c285] [sp=0x7ffd7677e0b0]
Mar 24 08:47:57 servername nmbd[11930]:    #15 __libc_start_main + 0x88 [ip=0x7f77c123c338] [sp=0x7ffd7677e150]
Mar 24 08:47:57 servername nmbd[11930]:    #16 _start + 0x25 [ip=0x55b07e12a375] [sp=0x7ffd7677e1b0]
Mar 24 08:47:57 servername nmbd[11930]: [2026/03/24 08:47:57.573188,  0] ../../source3/lib/dumpcore.c:318(dump_core)
Mar 24 08:47:57 servername nmbd[11930]:   coredump is handled by helper binary specified at /proc/sys/kernel/core_pattern
Mar 24 08:47:57 servername
```
### Additional context

Previous issues with samba/nmbd (e.g. https://github.com/NixOS/nixpkgs/issues/19013) have been related to `tevent`, and https://github.com/NixOS/nixpkgs/pull/488496 is part of the commit range in which things broke, although I don't see how one causes the other yet.

Currently bisecting, but it takes a while.
```
git bisect start
# status: waiting for both good and bad commits
# good: [b40629efe5d6ec48dd1efba650c797ddbd39ace0] botan3: 3.10.0 -> 3.11.0 (#500384)
git bisect good b40629efe5d6ec48dd1efba650c797ddbd39ace0
# status: waiting for bad commit, 1 good commit known
# bad: [6c9a78c09ff4d6c21d0319114873508a6ec01655] Revert #493445: initrd secrets refactor (#501963)
git bisect bad 6c9a78c09ff4d6c21d0319114873508a6ec01655
# bad: [6743bc9b96f6a59ffc62233fbc0a251b2bd82d23] Merge master into staging-next
git bisect bad 6743bc9b96f6a59ffc62233fbc0a251b2bd82d23
# bad: [eff166cdf87e550647b4e952422ce61dedc8cee4] Merge staging-next into staging
git bisect bad eff166cdf87e550647b4e952422ce61dedc8cee4
# bad: [3af4a2b8e14f98ae1ff395b2cb854c31bf435989] python3Packages.shellingham: fix for darwin by patching the absolute path to procps
git bisect bad 3af4a2b8e14f98ae1ff395b2cb854c31bf435989
# bad: [ac05545cace3d1d605567b1438acac8bd5c942dc] tree-sitter: 0.25.10 → 0.26.3 (#482787)
git bisect bad ac05545cace3d1d605567b1438acac8bd5c942dc
# bad: [9158c593e6dd8d254b947b448e6aaf3fde7825d5] Merge staging-next into staging
git bisect bad 9158c593e6dd8d254b947b448e6aaf3fde7825d5
# good: [fcb40ba7cf0d5c4c2a2be43e3e4e4229a64e4711] Merge staging-next into staging
git bisect good fcb40ba7cf0d5c4c2a2be43e3e4e4229a64e4711
# good: [9c9f0bf2adee4a8ae964534e307c58758133bacd] libheif:  1.20.2 -> 1.21.2, python3Packages.pillow-heif: 1.1.1 -> 1.2.0 (#483070)
git bisect good 9c9f0bf2adee4a8ae964534e307c58758133bacd
```
```
Bisecting: 10 revisions left to test after this (roughly 3 steps)
[430279363fb7e3a35ca73a960b91ec53375b0ad3] python3Packages.pdm-backend: 2.4.6 -> 2.4.7 (#489288)
```
### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260318.6743bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xyr1q9vgzy6lcvjszb0i7x8bf8ywfz5j-source`
```
(note that the nixpkgs commit being used is part of my git bisect)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/502964
