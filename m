From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: fix darwin build
Date: Sat, 06 Sep 2025 10:51:32 +0000
Message-ID: <440536.rc2326916973@nixpkgs.nixlore.dev>
In-Reply-To: <440536.rc2326583814@nixpkgs.nixlore.dev>
References: <440536@nixpkgs.nixlore.dev> <440536.rc2326583814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440536#discussion_r2326916973
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -90,29 +90,34 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Do not intercept memalign on darwin
> +    (lib.optional (lib.versions.majorMinor version == "25.8" && stdenv.hostPlatform.isDarwin)
> +      (fetchpatch {
> +        url = "https://github.com/ClickHouse/ClickHouse/commit/0cfd2dbe981727fb650f3b9935f5e7e7e843180f.patch";
> +        sha256 = "1iNYZbugX2g2dxNR1ZiUthzPnhLUR8g118aG23yhgUo=";
> +      })
> +    )
> +  ];

`lib.optional` returns a list, you wrapped it in another list
https://ryantm.github.io/nixpkgs/functions/library/lists/#function-library-lib.lists.optional
