From: "carlosedp" <carlosedp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Verilator: Error building version 5.040 on MacOS
Date: Fri, 26 Sep 2025 21:55:24 +0000
Message-ID: <446458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446458
X-GitHub-Login: carlosedp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Error when building Verilator on MacOS.

Full logs attached.

### Steps to reproduce
```sh
❯ nix shell nixpkgs#verilator
error: Cannot build '/nix/store/rggp5kbl39p1nz18wp3rzy2941i81a5x-verilator-5.040.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/x8agbrlcgsrx91h9ds4g9wj170s3r8rk-verilator-5.040
       Last 25 log lines:
       > In file included from ../V3Hash.cpp:17:
       > ../V3Hash.h:50:11: error: call to constructor of 'V3Hash' is ambiguous
       >    50 |         : V3Hash{reinterpret_cast<uintptr_t>(val)} {}
       >       |           ^     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../V3Hash.h:39:14: note: candidate constructor
       >    39 |     explicit V3Hash(uint32_t val)
       >       |              ^
       > ../V3Hash.h:41:14: note: candidate constructor
       >    41 |     explicit V3Hash(uint64_t val)
       >       |              ^
       > ../V3Hash.h:45:14: note: candidate constructor
       >    45 |     explicit V3Hash(int32_t val)
       >       |              ^
       > ../V3Hash.h:47:14: note: candidate constructor
       >    47 |     explicit V3Hash(int64_t val)
       >       |              ^
       > 1 error generated.
       > make[2]: *** [../Makefile_obj:382: V3Hash.o] Error 1
       > make[2]: Leaving directory '/nix/var/nix/builds/nix-47017-1127044424/source/src/obj_dbg'
       > make[1]: *** [Makefile:85: ../bin/verilator_bin_dbg] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > make[2]: Leaving directory '/nix/var/nix/builds/nix-47017-1127044424/source/src/obj_opt'
       > make[1]: *** [Makefile:79: ../bin/verilator_bin] Error 2
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-47017-1127044424/source/src'
       > make: *** [Makefile:149: verilator_exe] Error 2
       For full logs, run:
         nix-store -l /nix/store/rggp5kbl39p1nz18wp3rzy2941i81a5x-verilator-5.040.drv
```
### Expected behaviour

Package to be built

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/3j563al2i894fvmf4g4h97xg3hnrhw02-DarwinTools-1
  /nix/store/q3nq30aj57gr1l1167qhcy8pcbjwb7v8-nix-info
copying path '/nix/store/3j563al2i894fvmf4g4h97xg3hnrhw02-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/q3nq30aj57gr1l1167qhcy8pcbjwb7v8-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/m7q8nkl26w1r9v3ajhmb47vy1dy5p0jp-nixpkgs/nixpkgs`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

[error.log](https://github.com/user-attachments/files/22568437/error.log)

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446458
