From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: use webkitgtk_4_1, fix python support
Date: Fri, 25 Jul 2025 23:07:29 +0000
Message-ID: <428027.rc2232160693@nixpkgs.nixlore.dev>
In-Reply-To: <428027.rc2231201000@nixpkgs.nixlore.dev>
References: <428027@nixpkgs.nixlore.dev> <428027.rc2231201000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428027#discussion_r2232160693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
> @@ -165,6 +177,9 @@ stdenv.mkDerivation rec {
>            FinanceQuote
>          ]
>        }"
> +
> +    chmod +x $out/share/gnucash/python/pycons/*.py
> +    patchShebangs $out/share/gnucash/python/pycons/*.py

I am not sure if the scripts are called anywhere and they had shebangs unlike some other files I looked at, so I'd rather patch them then leaving them out and not using the correct python.
