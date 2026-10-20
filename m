From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codegraph: fix node segfault
Date: Tue, 20 Oct 2026 17:49:38 +0000
Message-ID: <576488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576488
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes a segfault that ocurrs in the vendored node binary. I switched it to the nixpkgs node binary.

This is the segfault i got:
```
PID: 517747 (node)
UID: 1000 (thesn)
GID: 100 (users)
Signal: 11 (SEGV)
Timestamp: Tue 2026-10-20 18:21:14 CEST (5s ago)
Command Line: /nix/store/3mqhw7fmmwibnlw3mvl3d7v0bs9vlz1k-codegraph-1.6.2/lib/codegraph/node --liftoff-only --disable-warning=ExperimentalWarning /nix/store/3mqhw7fmmwibnlw3mvl3d7v0bs9vlz1k-codegraph-1.6.2/lib/codegraph/lib/dist/bin/codegraph.js prompt-hook
Executable: /nix/store/3mqhw7fmmwibnlw3mvl3d7v0bs9vlz1k-codegraph-1.6.2/lib/codegraph/node
Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-com.anthropic.Claude-3472.scope
Unit: user@1000.service
User Unit: app-com.anthropic.Claude-3472.scope
Slice: user-1000.slice
Owner UID: 1000 (thesn)
Hostname: nixos
Storage: /var/lib/systemd/coredump/core.node.1000.03e6e81997bc427bb624de0a8a33a65a.517747.1792513274000000.zst (present)
Size on Disk: 50.2K
Message: Process 517747 (node) of user 1000 dumped core.

Stack trace of thread 517747:
#0 0x00007cdae5473a74 dl_main (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x25a74)
#1 0x00007cdae5470630 _dl_sysdep_start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x22630)
#2 0x00007cdae5471ee1 _dl_start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x23ee1)
#3 0x00007cdae5470be8 _start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x22be8)
ELF object binary architecture: AMD x86-64
```



- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576488
base-commit: c716f3e1f5d2ead2ce090c03c20405cef5c0e2e7
