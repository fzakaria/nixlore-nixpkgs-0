From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixDependencies: use `override` only
Date: Tue, 09 Sep 2025 11:32:27 +0000
Message-ID: <439943.rc2333175238@nixpkgs.nixlore.dev>
In-Reply-To: <439943.patch.441705f190fd@nixpkgs.nixlore.dev>
References: <439943@nixpkgs.nixlore.dev> <439943.patch.441705f190fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439943#discussion_r2333175238
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
> @@ -40,18 +49,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      initialMarkStackSizeFlag = lib.optionals (initialMarkStackSize != null) [
> +        "INITIAL_MARK_STACK_SIZE=${toString initialMarkStackSize}"
> +      ];
> +
> +      cflagsExtra = noSoftVDB ++ initialMarkStackSizeFlag;
> +    in
> +    lib.optionals (cflagsExtra != [ ]) [
> +      "CFLAGS_EXTRA=${lib.concatMapStringsSep " " defineFlag cflagsExtra}"

Putting it straight into `makeFlags` like this doesn't work when there's more than 1 flag in `cflagsExtra`. Try `pkgsCross.powernv.nixVersions.nix_2_28.passthru.boehmgc`:

```
build flags: -j20 SHELL=/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash CFLAGS_EXTRA=-DNO_SOFT_VDB -DINITIAL_MARK_STACK_SIZE=1048576
make: invalid option -- 'D'
```

This needs to be added via `makeFlagsArray+=()` in one of the phases I think, because that approach supports flags that contain spaces.
