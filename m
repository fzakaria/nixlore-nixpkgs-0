From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-wt: 0.29.2 -> 0.29.3
Date: Tue, 22 Sep 2026 13:11:27 +0000
Message-ID: <565111.c5777131901@nixpkgs.nixlore.dev>
In-Reply-To: <565111@nixpkgs.nixlore.dev>
References: <565111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565111#issuecomment-5777131901
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Sorry about this :(
Do you have an idea for something i could have done wrong?

```
┌─[sigmanificient@Sigmachine] - [~] - [3872]
└─[$] nix-build -E '{ remote }:
  let
    parts = builtins.split ":" remote;
    owner = builtins.elemAt parts 0;
    branch = builtins.elemAt parts 2;
    pkgs = import (fetchTarball {
      url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
    }) { config = { };  };
  in with pkgs; git-wt' --argstr "remote" "NixOS:fa512dd393b39d80a75d6a7e179cb8c4fddbe3cb" --cores 10
unpacking 'https://github.com/NixOS/nixpkgs/archive/fa512dd393b39d80a75d6a7e179cb8c4fddbe3cb.tar.gz' into the Git cache...
this derivation will be built:
  /nix/store/pb88vvq6lgfh2kcb39fa2xzjbdjg9xxl-git-wt-0.29.3.drv
these 3 paths will be fetched (60.5 MiB download, 227.5 MiB unpacked):
  /nix/store/sv11frznnks2m1fifkf8a5z2xrr7dw9q-git-wt-0.29.3-go-modules
  /nix/store/4l04h8656as4i291mpcg38wz9m4k8acp-go-1.26.7
  /nix/store/jy7m96ak7kymp0f4005ymdk9hflqsrr5-source
copying path '/nix/store/sv11frznnks2m1fifkf8a5z2xrr7dw9q-git-wt-0.29.3-go-modules' from 'https://cache.nixos.org'...
copying path '/nix/store/jy7m96ak7kymp0f4005ymdk9hflqsrr5-source' from 'https://cache.nixos.org'...
copying path '/nix/store/4l04h8656as4i291mpcg38wz9m4k8acp-go-1.26.7' from 'https://cache.nixos.org'...
building '/nix/store/pb88vvq6lgfh2kcb39fa2xzjbdjg9xxl-git-wt-0.29.3.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/jy7m96ak7kymp0f4005ymdk9hflqsrr5-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./cmd
Building subPackage ./e2e
github.com/k1LoW/git-wt/e2e: no non-test Go files in /build/source/e2e
Building subPackage ./internal/git
Building subPackage ./testutil
Building subPackage ./version
Running phase: checkPhase
ok      github.com/k1LoW/git-wt/e2e     54.133s
ok      github.com/k1LoW/git-wt/internal/git    1.581s
checkPhase completed in 1 minutes 0 seconds
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/r929pklbi6p645pkr5k71k289l4ldniz-git-wt-0.29.3
shrinking /nix/store/r929pklbi6p645pkr5k71k289l4ldniz-git-wt-0.29.3/bin/git-wt
checking for references to /build/ in /nix/store/r929pklbi6p645pkr5k71k289l4ldniz-git-wt-0.29.3...
patching script interpreter paths in /nix/store/r929pklbi6p645pkr5k71k289l4ldniz-git-wt-0.29.3
stripping (with command strip and flags -S -p) in /nix/store/r929pklbi6p645pkr5k71k289l4ldniz-git-wt-0.29.3/bin
/nix/store/r929pklbi6p645pkr5k71k289l4ldniz-git-wt-0.29.3
```
