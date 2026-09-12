From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcc: turn off executable stack
Date: Sat, 12 Sep 2026 14:56:10 +0000
Message-ID: <497678.c5646652292@nixpkgs.nixlore.dev>
In-Reply-To: <497678@nixpkgs.nixlore.dev>
References: <497678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497678#issuecomment-5646652292
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review shows there arent many affected packages => Rebased onto master not staging.

To show that it does fix the pthread_exit unwinding issue, I created a small reproducer.
It is buildable with nix-build and when the nixpkgs source is switched to master it produces the SIGABRT.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497678`
Commit: `964966fbdf77668a4c8e59bec713f2bc67d2602b`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- hareThirdParty.hare-png

  ✅ 17 packages built:

- box86
- hare
- bonsai
- hareThirdParty.hare-http
- hareThirdParty.hare-json
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- hareThirdParty.hare-xml
- haredo
- haredoc
- himitsu
- tests.cross.mbuffer
- tests.makeBinaryWrapper
- treecat
- hareThirdParty.hare-ev
- hareHook
- hareThirdParty.hare-compress

## Reproducer
```nix
# Initially discovered when trying to build pkgsLLVM.sqlite.
# Something in sqlite's tcl tests called pthread_exit which then aborted.
#
# - pthread_exit in glibc wants to unwind using the unwinder from libgcc instead
#   of libunwind.
# - When pthread_exit wants to unwind, it attempts to dlopen "libgcc_s.so.1".
# - For some reason libgcc_s.so.1 wants an executable stack, but glibc no longer
#   makes the stack executable when a shared library wants it.
#
# Details: https://github.com/NixOS/nixpkgs/issues/495182#issuecomment-4016674626

{
  pkgs ?
    import
      (builtins.fetchTarball {
        # This PR
        url = "https://github.com/nixos/nixpkgs/archive/964966fbdf77668a4c8e59bec713f2bc67d2602b.tar.gz";
        sha256 = "sha256-FVUDFueXR2SEv1phnt6l7LZzO8qmcv/mjXg1LuUqYxU=";
        # master from 2026-09-12
        # url = "https://github.com/nixos/nixpkgs/archive/f92745e493f4afca22f88e20cfabc735b59a329b.tar.gz";
        # sha256 = "sha256-xEqha7oSqsHFwl3jbWibiY+Ai9Dm69HnuLfPNzfxJeY=";
      })
      {
        localSystem = {
          system = "x86_64-linux";
        };
        crossSystem = {
          system = "x86_64-linux";
          useLLVM = true;
          linker = "lld";
        };
      },
}:

pkgs.callPackage (
  {
    stdenv,
    writeText,
  }:
  let
    main_c = writeText "main.c" ''
      #include <stdio.h>
      #include <pthread.h>

      int main() {
          puts("hello world");
          pthread_exit(NULL);
      }
    '';
  in
  stdenv.mkDerivation {
    pname = "pthread-exit";
    version = "1";
    dontUnpack = true;

    buildPhase = ''
      $CC ${main_c} -o pthread-exit
    '';

    doCheck = true;
    checkPhase = ''
      ./pthread-exit
    '';

    installPhase = ''
      mkdir -p $out/bin
      cp pthread-exit $out/bin
    '';
  }
) { }
```
