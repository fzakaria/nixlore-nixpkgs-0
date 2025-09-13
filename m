From: "Artoria2e5" <Artoria2e5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_{lqx,xanmod_{stable,latest}}.apfs
Date: Sat, 13 Sep 2025 11:41:35 +0000
Message-ID: <442599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442599
X-GitHub-Login: Artoria2e5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-shell -p linuxKernel.packages.linux_xanmod_latest.apfs` is sufficient.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307580202

### Relevant log output
```console
$ nix log /nix/store/n7hdnc7qbih9gnpv2xqww8qhc0hzxk8j-apfs-0.3.14-6.16.6.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/y3c1nsrzn9vrqa2g6ryi46cg6z4jngh1-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash CC=/nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/bin/gcc LD=/nix/store/c43ry7z24x3jhnjlj4gpay8a4g>
./genver.sh
make -C /nix/store/h5pp7d5yx2icb3zy3jf44smyh3bazqyv-linux-xanmod-6.16.6-dev/lib/modules/6.16.6-xanmod1/build M=/build/source
make[1]: Entering directory '/nix/store/h5pp7d5yx2icb3zy3jf44smyh3bazqyv-linux-xanmod-6.16.6-dev/lib/modules/6.16.6-xanmod1/build'
make[2]: Entering directory '/build/source'
  CC [M]  btree.o
  CC [M]  compress.o
compress.c: In function 'apfs_compress_read_folio':
compress.c:425:19: error: 'struct page' has no member named 'index'
  425 |         off = page->index << PAGE_SHIFT;
      |                   ^~
make[4]: *** [/nix/store/h5pp7d5yx2icb3zy3jf44smyh3bazqyv-linux-xanmod-6.16.6-dev/lib/modules/6.16.6-xanmod1/source/scripts/Makefile.build:287: compress.o] Error 1
make[3]: *** [/nix/store/h5pp7d5yx2icb3zy3jf44smyh3bazqyv-linux-xanmod-6.16.6-dev/lib/modules/6.16.6-xanmod1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/h5pp7d5yx2icb3zy3jf44smyh3bazqyv-linux-xanmod-6.16.6-dev/lib/modules/6.16.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [/nix/store/h5pp7d5yx2icb3zy3jf44smyh3bazqyv-linux-xanmod-6.16.6-dev/lib/modules/6.16.6-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/h5pp7d5yx2icb3zy3jf44smyh3bazqyv-linux-xanmod-6.16.6-dev/lib/modules/6.16.6-xanmod1/build'
make: *** [Makefile:23: default] Error 2
```
### Additional context

Also https://hydra.nixos.org/build/307579870. Appears to be fixed upstream in https://github.com/linux-apfs/linux-apfs-rw/commit/a3c23dffc3c916de985e3f6d4fbbe614f90a93b9.

There is a separate compliant upstream about 6.17 so might want to look forward for a fix there.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250901.96f31a5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/m35r8yr6dn4yxabfq4z9iqp5d8w1aa7w-source`

### Notify maintainers

@Luflosi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442599
