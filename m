From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] funnelweb: fix build with gcc15
Date: Wed, 01 Apr 2026 12:18:52 +0000
Message-ID: <505655.rc3021724960@nixpkgs.nixlore.dev>
In-Reply-To: <505655.rc3021724093@nixpkgs.nixlore.dev>
References: <505655@nixpkgs.nixlore.dev> <505655.rc3021724093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505655#discussion_r3021724960
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/funnelweb/package.nix b/pkgs/by-name/fu/funnelweb/package.nix
> @@ -13,6 +13,11 @@ stdenv.mkDerivation {
> [...]
> +  postPatch = ''
> +    substituteInPlace source/style.h \
> +      --replace-fail "typedef unsigned        bool   ; /* Unsigned, [0,1].                          */" ""
> +  '';
> +
>    buildPhase = ''
>      cd source
>      ${stdenv.cc}/bin/cc -D__linux__ -o fw *.c

An alternative and possibly cleaner way is to just add `-std=gnu17` here. (I saw that ArchLinux's [AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=funnelweb) uses `gnu99`, but that's older, and it can be built on `gnu17` just fine.)
