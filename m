From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Wed, 13 May 2026 20:49:46 +0000
Message-ID: <512100.rc3237367471@nixpkgs.nixlore.dev>
In-Reply-To: <512100.rc3227113727@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.rc3227113727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3237367471
X-GitHub-Login: insipx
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

https://github.com/NixOS/nixpkgs/pull/512100/changes/f9ef44b5c38174dfeed5ba336388c885b248cff9 should fix bash compile
