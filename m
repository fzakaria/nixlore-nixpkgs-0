From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: add macOS app bundles
Date: Fri, 04 Sep 2026 21:05:13 +0000
Message-ID: <522055.rc3937878464@nixpkgs.nixlore.dev>
In-Reply-To: <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
References: <522055@nixpkgs.nixlore.dev> <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522055#discussion_r3937878464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -42,74 +33,93 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  preConfigure = ''
> +    substituteInPlace configure.ac --replace-fail "AC_PREREQ(2.61)" "AC_PREREQ(2.64)"
> +    gnulib-tool --update --more-symlinks
> +    autoreconf -fi
> +  '';
> +
>    preBuild = ''

We should put all those code changes in a patch file
