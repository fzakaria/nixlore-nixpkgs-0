From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-web: 1.3.13 -> 1.3.24
Date: Wed, 18 Mar 2026 20:31:45 +0000
Message-ID: <495113.rc2956061912@nixpkgs.nixlore.dev>
In-Reply-To: <495113.rc2937320160@nixpkgs.nixlore.dev>
References: <495113@nixpkgs.nixlore.dev> <495113.rc2937320160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495113#discussion_r2956061912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -106,12 +106,74 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    nixpkgs_dir="$PWD"
> +    while [[ ! -f "$nixpkgs_dir/maintainers/scripts/update.nix" ]]; do
> +      nixpkgs_dir="$(dirname "$nixpkgs_dir")"
> +      if [[ "$nixpkgs_dir" == "/" ]]; then
> +        echo "Error: Could not find nixpkgs root. Are you running this inside nixpkgs?"
> +        exit 1
> +      fi
> +    done

Just use a fixed amount of relative paths. Not like that is going to change often.
