From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Sun, 24 Aug 2025 02:16:47 +0000
Message-ID: <434721.rc2296441316@nixpkgs.nixlore.dev>
In-Reply-To: <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2296441316
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -18,18 +18,55 @@ let
> [...]
> +          # New method for v7+ versions
> +          mkdir -p "$oo_dir"
> +          cd "$oo_dir"
> +          unzip ${onlyoffice_newfetch oo.version oo.hash}
> +          echo "${oo.version}" > "$oo_dir/.version"
> +
> +          # Clean up help files and dictionaries as per upstream (using relative paths since we're in $oo_dir)
> +          rm -rf web-apps/apps/documenteditor/main/resources/help

(nitpick) this is fine as it is but I think it'd be ok to remove `web-apps/apps/*/main/resources/help` and not bother listing each path individually?
