From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: add iOS and iOS simulator cross-compilation
Date: Tue, 12 May 2026 15:35:09 +0000
Message-ID: <512100.rc3227753272@nixpkgs.nixlore.dev>
In-Reply-To: <512100.rc3227113727@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev> <512100.rc3227113727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100#discussion_r3227753272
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

kicking off a new build now, I don't think I tried building bash on its own since my process was mostly get zlib working in nixpkgs, then try compiling xmtp's ios libraries. if it doesn't work on its own i'll need to fix the build
I've been using xcode 26.3, so if it works on that sdk i'll switch to 26.0 and see if for some reason that could be it
should have an answer soon, most things were cached

locally i'm also based off `master` rather than `staging`, so another build i'll try (that one probably will take longer)
