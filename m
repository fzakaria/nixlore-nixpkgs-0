From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Thu, 14 May 2026 06:09:21 +0000
Message-ID: <512100.rc3239435458@nixpkgs.nixlore.dev>
In-Reply-To: <512100.rc3227113727@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.rc3227113727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3239435458
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -27,6 +27,16 @@ let
> [...]
> +  # bash's AC_RUN_IFELSE cross-compile fallback already marks it unavailable, so
> +  # only the clang availability warning needs silencing pre-18.4.
> +  isIos = stdenv.hostPlatform.isiOS;
> +  iosBelow = v: isIos && lib.versionOlder (stdenv.hostPlatform.darwinMinVersion or "0") v;
> +
> +  iosCflags = lib.optionalString (iosBelow "18.4") "-Wno-unguarded-availability-new";
> +
> +  iosConfigureFlags = lib.optionals isIos [ "ac_cv_func_getentropy=no" ];

Awesome, can confirm it builds on my machine:

```console
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --option sandbox relaxed -E '
      let
        pkgs = import (fetchTarball {
          url = "https://github.com/NixOS/nixpkgs/archive/f9ef44b5c38174dfeed5ba336388c885b248cff9.tar.gz";
          sha256 = "1ykjcnnw0mrhs8h3s082zlw98wz0rka6mknhis268yjsz6anxpvs";
        }) {
          overlays = [
            (final: prev: {
              darwin = prev.darwin.overrideScope (dfinal: dprev: {
                xcode = dprev.xcode_26_Apple_silicon;
              });
            })
          ];
        };
      in
        [
          pkgs.darwin.xcode
          pkgs.pkgsCross.iphone64.bash
          pkgs.pkgsCross.iphone64-simulator.bash
        ]
      '
/nix/store/f321s6jn4dz7nvkxf6rmigg5lgr8bnv1-Xcode.app
/nix/store/winjp1s3r01ah4bzy11lap1h8834mqaj-bash-interactive-arm64-apple-ios-5.3p9
/nix/store/9zqjw4m0npy0q60yalp4c0cjs1qqppj1-bash-interactive-aarch64-apple-ios-simulator-5.3p9
$ vtool -show-build result-2/bin/bash
result-2/bin/bash:
Load command 11
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOS
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
$ vtool -show-build result-3/bin/bash
result-3/bin/bash:
Load command 10
      cmd LC_BUILD_VERSION
  cmdsize 32
 platform IOSSIMULATOR
    minos 14.0
      sdk 26.0
   ntools 1
     tool LD
  version 954.16
```
