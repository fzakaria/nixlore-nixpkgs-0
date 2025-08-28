From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Thu, 28 Aug 2025 12:12:08 +0000
Message-ID: <434721.rc2307215721@nixpkgs.nixlore.dev>
In-Reply-To: <434721.rc2296440931@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.rc2296440931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2307215721
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -18,18 +18,55 @@ let
> [...]
> +    ${
> +      if oo ? "version" then
> +        ''
> +          # New method for v7+ versions
> +          mkdir -p "$oo_dir"
> +          cd "$oo_dir"
> +          unzip ${onlyoffice_newfetch oo.version oo.hash}
> +          echo "${oo.version}" > "$oo_dir/.version"

(ah, $oo_dir is an absolute path, so this works with or without it)
