From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Fri, 26 Sep 2025 14:54:07 +0000
Message-ID: <434721.rc2382669473@nixpkgs.nixlore.dev>
In-Reply-To: <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2382669473
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -14,22 +14,53 @@
> [...]
> +      else
> +        ''
> +          cp -a "${onlyoffice_oldfetch oo.rev oo.hash}/." "$oo_dir"
> +          chmod -R +w "$oo_dir"
> +          echo "${oo.rev}" > "$oo_dir/.commit"
> +
> +          # Clean up help files as per upstream
> +          rm -rf "$oo_dir/web-apps/apps/*/main/resources/help"

Ah, I hadn't noticed but this wildcard is not expanded, the `*` needs to be outside of quotes to work (for example `lib/node_modules/cryptpad/www/common/onlyoffice/dist/v5/web-apps/apps/spreadsheeteditor/main/resources/help/` was not removed)

I've also fixed that in my branch, that saves quite a bit of space (2.9GB -> 2.2GB)
