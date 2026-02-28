From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.sqlite
Date: Sat, 28 Feb 2026 12:11:50 +0000
Message-ID: <495182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495182
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build .#pkgsLLVM.sqlite`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.
At least I haven't found pkgsLLVM packages besides stdenv.

### Relevant log output

```console
sqlite-x86_64-unknown-linux-gnu> Time: misc4.test 6 ms
sqlite-x86_64-unknown-linux-gnu> Time: misc5.test 30 ms
sqlite-x86_64-unknown-linux-gnu> Time: misc6.test 4 ms
sqlite-x86_64-unknown-linux-gnu> Time: misc8.test 6 ms
sqlite-x86_64-unknown-linux-gnu> Time: misuse.test 5 ms
sqlite-x86_64-unknown-linux-gnu> Time: mjournal.test 5 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmap1.test 76 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmap2.test 79 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmap3.test 9 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmapcorrupt.test 5 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmapwarm.test 23 ms
sqlite-x86_64-unknown-linux-gnu> Time: multiplex.test 292 ms
sqlite-x86_64-unknown-linux-gnu> Time: multiplex2.test 51 ms
sqlite-x86_64-unknown-linux-gnu> SQLite compiled without SQLITE_ENABLE_8_3_NAMES. Skipping tests multiplex3-*.
sqlite-x86_64-unknown-linux-gnu> Time: multiplex3.test 4 ms
sqlite-x86_64-unknown-linux-gnu> Time: multiplex4.test 8 ms
sqlite-x86_64-unknown-linux-gnu> Time: mutex1.test 5 ms
sqlite-x86_64-unknown-linux-gnu> Time: nan.test 24 ms
sqlite-x86_64-unknown-linux-gnu> Time: nockpt.test 6 ms
sqlite-x86_64-unknown-linux-gnu> Time: nolock.test 6 ms
sqlite-x86_64-unknown-linux-gnu> Time: normalize.test 4 ms
sqlite-x86_64-unknown-linux-gnu> Time: notify1.test 123 ms
sqlite-x86_64-unknown-linux-gnu> Running sqlite3_blocking_step test for 5 seconds
sqlite-x86_64-unknown-linux-gnu> libgcc_s.so.1 must be installed for pthread_exit to work
sqlite-x86_64-unknown-linux-gnu> make: *** [/build/sqlite-src-3510200/main.mk:1852: tcltest] Aborted (core dumped)
```

Coredump backtrace:
```
Module libunwind.so.1 without build-id.
Module libz.so.1 without build-id.
Module libtcl8.6.so without build-id.
Stack trace of thread 1636:
#0  0x00007ffff7b70bac __pthread_kill_implementation (libc.so.6 + 0x98bac)
#1  0x00007ffff7b19526 raise (libc.so.6 + 0x41526)
#2  0x00007ffff7b01305 abort (libc.so.6 + 0x29305)
#3  0x00007ffff7b02347 __libc_message_impl.cold (libc.so.6 + 0x2a347)
#4  0x00007ffff7b641d9 __libc_fatal (libc.so.6 + 0x8c1d9)
#5  0x00007ffff7b6ff84 pthread_exit (libc.so.6 + 0x97f84)
#6  0x00007ffff7f7ec2c TclpThreadExit (libtcl8.6.so + 0x188c2c)
#7  0x00007ffff7f5b1c4 Tcl_ExitThread (libtcl8.6.so + 0x1651c4)
#8  0x0000555555607b65 n/a (/build/sqlite-src-3510200/testfixture + 0xb3b65)
#9  0x00007ffff7b6edf0 start_thread (libc.so.6 + 0x96df0)
#10 0x00007ffff7bedfbc __clone3 (libc.so.6 + 0x115fbc)
```

### Additional context

Maybe related to https://github.com/NixOS/nixpkgs/issues/213453

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/7ghfjg08m0ijxhpwkaacl0yhhh4pnd99-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/azm88nn29hmfnrrmh1rv0wp32a7kvwmd-lix-2.94.0/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

- @RossComputerGuy (because of pkgsLLVM)
- @np (sqlite maintainer)
- @infinisil @alyssais @reckenrode  (touched sqlite test this year)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495182
