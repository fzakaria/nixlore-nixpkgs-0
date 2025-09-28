From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fig2dev: fix build with gcc15
Date: Sun, 28 Sep 2025 12:10:46 +0000
Message-ID: <446748.rc2385639098@nixpkgs.nixlore.dev>
In-Reply-To: <446748.rc2385610056@nixpkgs.nixlore.dev>
References: <446748@nixpkgs.nixlore.dev> <446748.rc2385610056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446748#discussion_r2385639098
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fig2dev/package.nix b/pkgs/by-name/fi/fig2dev/package.nix
> @@ -24,6 +25,14 @@ stdenv.mkDerivation rec {
> [...]
>      ./CVE-2025-31162.patch
>      ./CVE-2025-31163.patch
> +
> +    # Fix build with gcc15
> +    # https://sourceforge.net/p/mcj/fig2dev/ci/ab4eee3cf0d0c1d861d64b9569a5d1497800cae2
> +    (fetchpatch {
> +      name = "fig2dev-prototypes.patch";
> +      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-gfx/fig2dev/files/fig2dev-3.2.9a-prototypes.patch?id=93644497325b6df7a17f8bd05ad0495607aa5c34";

I think we need this in case gentoo decides to delete or change patch in any way, otherwise it will point to the "current" state of the patch file in their repo.
`93644497325b6df7a17f8bd05ad0495607aa5c34` is the commit id they added patch in:
https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=93644497325b6df7a17f8bd05ad0495607aa5c34
