From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2_13: fix CVE-2026-76781
Date: Thu, 19 Nov 2026 21:17:53 +0000
Message-ID: <588819.rc4635234601@nixpkgs.nixlore.dev>
In-Reply-To: <588819.patch.9009c1a116f7@nixpkgs.nixlore.dev>
References: <588819@nixpkgs.nixlore.dev> <588819.patch.9009c1a116f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588819#discussion_r4635234601
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -44,6 +44,14 @@ let
> [...]
>          })
> +
> +        (fetchpatch {
> +          name = "CVE-2026-76781.patch";
> +          url = "https://gitlab.gnome.org/GNOME/libxml2/-/commit/c63248941708bc1d2e3a4292954593312212f6ca.patch";
> +          hash = "sha256-Xz6quAmfKi0tsr3FLpF6w7S1aJUzKhPJ4EW7ig2aL8g=";
> +          # other files are only test related and don't apply cleanly
> +          excludes = [ "catalog.c" ];

I'm confused, do we not want the `catalog.c` change? Looking at the change it seems to me that's the only change we should really have no?
