From: "plan5" <plan5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jabcode-writer AND jabcode-reader
Date: Tue, 16 Dec 2025 14:50:54 +0000
Message-ID: <471369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471369
X-GitHub-Login: plan5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Run this on x86_64 (other Hydra builds seem to be working).
```
nix-shell -p jabcode-reader
```
and
```
nix-shell -p jabcode-writer
```

Error output is identical.


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/315745468

### Relevant log output

```console
this derivation will be built:
  /nix/store/7p4y7jacwd1i7wxlbx3pr0s28r0crayp-jabcode-reader-unstable-2022-06-17.drv
building '/nix/store/7p4y7jacwd1i7wxlbx3pr0s28r0crayp-jabcode-reader-unstable-2022-06-17.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/jv13a4ckxsxnxqhd3jb3lwzdzfc32jdm-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
gcc -c -I. -I../jabcode -I../jabcode/include -O2 -std=c11 jabreader.c -o jabreader.o
gcc jabreader.o -L../jabcode/build -ljabcode -L../jabcode/lib -ltiff -lpng16 -lz -lm -O2 -std=c11 -o bin/jabcodeReader
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: ../jabcode/lib/libtiff.a(tif_close.o): relocation R_X86_64_32 against `.rodata.str1.1' can not be used when making a PIE object; recompile with -fPIE
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: failed to set dynamic section sizes: bad value
collect2: error: ld returned 1 exit status
make: *** [Makefile:10: bin/jabcodeReader] Error 1
error: Cannot build '/nix/store/7p4y7jacwd1i7wxlbx3pr0s28r0crayp-jabcode-reader-unstable-2022-06-17.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/qdzr1wv2m5xdmll0xa51qgdzhi4pfj9a-jabcode-reader-unstable-2022-06-17
```

### Additional context

Hydra job fails for x86_64 only.
Local attempt was also x86_64.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.1734.c8cfcd6ccd42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/cyhkpcc06gv501j5780x3spgwk5d8blw-nixos-25.11/nixos`

### Notify maintainers

@xaverdh Thanks for providing the package!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471369
