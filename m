From: "fabianbuettner" <fabianbuettner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.mips64-embedded.buildPackages.gcc15
Date: Sat, 06 Dec 2025 00:06:13 +0000
Message-ID: <468268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468268
X-GitHub-Login: fabianbuettner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build github:NixOS/nixpkgs/nixos-unstable#pkgsCross.mips64-embedded.buildPackages.gcc15 -L

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
mips64-none-elf-gcc> make: *** [Makefile:1058: all] Error 2
error: Cannot build '/nix/store/nglmr4x841k4hgcy2ac8hm0m1frnqrka-mips64-none-elf-gcc-15.2.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/31sfwmam1si43f8xibnp39fg30xw083d-mips64-none-elf-gcc-15.2.0-info
         /nix/store/aqa7qsfdymmn311cv8476vmfa8a8s11g-mips64-none-elf-gcc-15.2.0
         /nix/store/d4zhgny5ays0rwg1rdwjchlk3yyaqc3h-mips64-none-elf-gcc-15.2.0-lib
         /nix/store/qzywya5jgsczmwq9nkaa1d5amwwi9y5m-mips64-none-elf-gcc-15.2.0-man
       Last 25 log lines:
       > 0xb1b88d expand_expr_real(tree_node*, rtx_def*, machine_mode, expand_modifier, rtx_def**, bool)
       >  ../../gcc-15.2.0/gcc/expr.cc:9538
       > 0xb1b88d expand_expr(tree_node*, rtx_def*, machine_mode, expand_modifier)
       >     ../../gcc-15.2.0/gcc/expr.h:323
       > 0xb1b88d expand_expr_real_2(separate_ops const*, rtx_def*, machine_mode, expand_modifier)
       >       ../../gcc-15.2.0/gcc/expr.cc:10641
       > 0xb2436e expand_expr_real_gassign(gassign*, rtx_def*, machine_mode, expand_modifier, rtx_def**, bool)
       >        ../../gcc-15.2.0/gcc/expr.cc:11203
       > 0x9f7bd8 expand_gimple_stmt_1
       >        ../../gcc-15.2.0/gcc/cfgexpand.cc:4301
       > Please submit a full bug report, with preprocessed source (by using -freport-bug).
       > Please include the complete backtrace with any bug report.
       > See <https://gcc.gnu.org/bugs/> for instructions.
       > make[5]: *** [Makefile:587: floating_to_chars.lo] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > make[5]: Leaving directory '/build/build/mips64-none-elf/libstdc++-v3/src/c++17'
       > make[4]: *** [Makefile:797: all-recursive] Error 1
       > make[4]: Leaving directory '/build/build/mips64-none-elf/libstdc++-v3/src'
       > make[3]: *** [Makefile:577: all-recursive] Error 1
       > make[3]: Leaving directory '/build/build/mips64-none-elf/libstdc++-v3'
       > make[2]: *** [Makefile:502: all] Error 2
       > make[2]: Leaving directory '/build/build/mips64-none-elf/libstdc++-v3'
       > make[1]: *** [Makefile:12265: all-target-libstdc++-v3] Error 2
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1058: all] Error 2
       For full logs, run:
         nix log /nix/store/nglmr4x841k4hgcy2ac8hm0m1frnqrka-mips64-none-elf-gcc-15.2.0.drv
error: Cannot build '/nix/store/1b91rx2yymxnl38vlmaal4jamchjn06d-mips64-none-elf-gcc-wrapper-15.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/87xa5md0k4cvd65a38c7p900q4xns7p5-mips64-none-elf-gcc-wrapper-15.2.0-man
         /nix/store/i41i8sj5mg3l5m5fck98kv86xh1c1k5n-mips64-none-elf-gcc-wrapper-15.2.0
         /nix/store/lymd03al15h1b0qnlxj00w9dqvqpxb15-mips64-none-elf-gcc-wrapper-15.2.0-info
~/C/LexyPdf [ nix log /nix/store/nglmr4x841k4hgcy2ac8hm0m1frnqrka-mips64-none-elf-gcc-15.2.0.drv
~/C/LexyPdf [ nix log /nix/store/nglmr4x841k4hgcy2ac8hm0m1frnqrka-mips64-none-elf-gcc-15.2.0.drv
error: writing to file: Broken pipe
```
### Additional context

_No response_

### System metadata

(CC toolchain: dynamic)
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 25.11 (Xantusia), 25.11.941.c97c47f2bac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/p3znwywazg134amv3if13prh512ncz0b-nixos-25.11/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468268
