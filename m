From: "zirancumin" <zirancumin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cdecl: 18.5 -> 18.7.2
Date: Sun, 18 Oct 2026 16:20:15 +0000
Message-ID: <575496.rc4307759983@nixpkgs.nixlore.dev>
In-Reply-To: <575496.rc4307081011@nixpkgs.nixlore.dev>
References: <575496@nixpkgs.nixlore.dev> <575496.rc4307081011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575496#discussion_r4307759983
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
> @@ -70,9 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    maintainers = with lib.maintainers; [ sigmanificient ];
> +    maintainers = with lib.maintainers; [
> +      sigmanificient
> +      zirancumin
> +    ];
>      platforms = lib.platforms.unix;
>      mainProgram = "cdecl";
> -    broken = true;

Thank you for your review! I'm not very familiar with glibc, but I guess the broken reason for `cdecl-18.5` may be in glibc 2.43 and above, `memrchr` is now a macro, so `lib/string.in.h` attempts to incorrectly redeclare it.
You can try my patch for `cdecl-18.5`, it can build successfully on my machine.
https://github.com/zirancumin/cdecl/commit/57b2237bc161b16393d7205d4bd1594644ad4829.patch
I found some similar questions, for example:
https://github.com/openwrt/openwrt/issues/22137
https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=297629
In the new version of cdecl, this problem appears to have been fixed by using new gnulib files.
