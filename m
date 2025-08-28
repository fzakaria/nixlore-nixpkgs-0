From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.3.0 -> 2025.6.0
Date: Thu, 28 Aug 2025 11:55:22 +0000
Message-ID: <434721.rc2307177439@nixpkgs.nixlore.dev>
In-Reply-To: <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
References: <434721@nixpkgs.nixlore.dev> <434721.patch.447aaff2fd16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434721#discussion_r2307177439
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -14,22 +14,53 @@
> [...]
> +          cd "$oo_dir"
> +          unzip ${onlyoffice_newfetch oo.version oo.hash}
> +          echo "${oo.version}" > "$oo_dir/.version"
> +
> +          # Clean up help files and dictionaries as per upstream
> +          ${lib.optionalString (oo.subdir == "v7") ''
> +            rm -rf web-apps/apps/*/main/resources/help
> +            rm -rf web-apps/apps/common/main/resources/help/

(this one is redundant with the wildcard above)
