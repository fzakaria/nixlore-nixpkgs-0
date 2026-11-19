From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2_13: fix CVE-2026-76781
Date: Thu, 19 Nov 2026 23:59:03 +0000
Message-ID: <588819.rc4636729194@nixpkgs.nixlore.dev>
In-Reply-To: <588819.rc4635234601@nixpkgs.nixlore.dev>
References: <588819@nixpkgs.nixlore.dev> <588819.rc4635234601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588819#discussion_r4636729194
X-GitHub-Login: gepbird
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

Oops, that should be `includes`, fixed.
I was first excluding files but had to exclude 3 due to conflicts, so switched to include the single file, except the final diff was messed up. The hash was already correct.
