From: "ajdlinux" <ajdlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pixiecore
Date: Sat, 09 May 2026 15:17:23 +0000
Message-ID: <518420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518420
X-GitHub-Login: ajdlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

1. Build pixiecore using nixpkgs `0c88e1f2bdb93d5999019e99cb0e61e1fe2af4c5` and the following overlay, which will trigger a rebuild of the `go-modules` derivation, and also print the contents of the relevant environment variable that causes the issue:
```
  nixpkgs.overlays = [
    (final: prev: {
      pixiecore = prev.pixiecore.overrideAttrs (old: {
         version = "0-buildfailtest";
        # env = { NIX_DEBUG = 7; };
        preBuild = ''
          echo "=== NIX_CFLAGS_COMPILE ==="
          printf '%s\n' "$NIX_CFLAGS_COMPILE"

          # don't run in our go-modules phase but only in the normal build phase
          if echo $NIX_CFLAGS_COMPILE | grep -q xz; then
            rm -rf ./third_party/ipxe
            cp -r ${pkgs.ipxe.src} ./third_party/ipxe
            chmod -R u+w ./third_party/ipxe
            make update-ipxe -j$NIX_BUILD_CORES
          fi
        '';
      });
    })
  ];
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
pixiecore> util/zbin.c:7:10: fatal error: lzma.h: No such file or directory
pixiecore>     7 | #include <lzma.h>
pixiecore>       |          ^~~~~~~~
pixiecore> compilation terminated.
pixiecore> make[2]: *** [Makefile.housekeeping:1451: util/zbin32] Error 1
pixiecore> make[2]: *** Waiting for unfinished jobs....
pixiecore> rm bin/version.ipxe.pxe.o bin/version.undionly.kpxe.o
pixiecore> make[1]: *** [Makefile.housekeeping:166: bin/ipxe.pxe] Error 2
pixiecore> make[1]: *** Waiting for unfinished jobs....
pixiecore>   [LD] bin-i386-efi/ipxe.efi.tmp
pixiecore>   [FINISH] bin-i386-efi/ipxe.efi
pixiecore> rm bin-i386-efi/version.ipxe.efi.o
pixiecore>   [AR] bin-x86_64-efi/blib.a
pixiecore>   [LD] bin-x86_64-efi/ipxe.efi.tmp
pixiecore>   [FINISH] bin-x86_64-efi/ipxe.efi
pixiecore> rm bin-x86_64-efi/version.ipxe.efi.o
pixiecore> make[1]: Leaving directory '/build/source/third_party/ipxe/src'
pixiecore> make: *** [Makefile:51: update-ipxe] Error 2
error: Cannot build '/nix/store/dm4di5hvy3sm4hsd97l2fxdj4rgg1jzl-pixiecore-0-buildfailtest-go-modules.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/i3h5acji03lcf5mc10qs5jw0x1xvibzn-pixiecore-0-buildfailtest-go-modules
error: Cannot build '/nix/store/zy6djsy0rq59r4a4h2kv5cf4i4mqvyqc-pixiecore-0-buildfailtest.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x0spx97k5hj9h4ix823jhz7i7pzidvbq-pixiecore-0-buildfailtest
error: Build failed due to failed dependency
```
### Additional context

The prebuild hook is invoked when building both the `pixiecore` and `pixiecore-go-modules` derivations, but `ipxe` can't be built in the go-modules phase, where we don't have `xz` as an input. The hook detects which phase it's in by grepping `NIX_CFLAGS_COMPILE` for `xz`, and compiling `ipxe` if there is a match.

When building `pixiecore-go-modules`, `libxcrypt-4.5.2` is brought in (maybe as a dependency of perl, I think?), causing cc-wrapper's `ccWrapper_addCVars()` to add its `include/` directory to `NIX_CFLAGS_COMPILE`.

In nixpkgs `0c88e1f2bdb93d5999019e99cb0e61e1fe2af4c5`, the current build of `libxcrypt` has the hash `fcn7j45ia0vf1x6cjbmmff725xza1l4b`, resulting in `NIX_CFLAGS_COMPILE+=' -isystem /nix/store/fcn7j45ia0vf1x6cjbmmff725xza1l4b-libxcrypt-4.5.2/include'`.

Unfortunately, that hash happens to contain the letters `xz`, causing the prebuild hook to try and fail to build `ipxe`.

I'll open a PR shortly to change the check to test for `go-modules` in the derivation name instead.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3+deb14-amd64, Debian GNU/Linux, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/5k6s9wr9jhp17059bqkcljczz6a4qiql-nixpkgs/nixpkgs`

### Notify maintainers

@bbigras @Mic92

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
GitHub: https://github.com/NixOS/nixpkgs/issues/518420
