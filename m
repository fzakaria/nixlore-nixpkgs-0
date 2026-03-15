From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-web: 1.3.13 -> 1.3.24
Date: Sun, 15 Mar 2026 20:39:57 +0000
Message-ID: <495113.rc2937321079@nixpkgs.nixlore.dev>
In-Reply-To: <495113.patch.c6aac500b1a3@nixpkgs.nixlore.dev>
References: <495113@nixpkgs.nixlore.dev> <495113.patch.c6aac500b1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495113#discussion_r2937321079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -106,12 +106,74 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # 2. Get absolute path of this file
> +    pos=$(nix-instantiate --eval --strict --expr '(import ./. {}).ente-web.meta.position' | tr -d '"')
> +    file_path="''${pos%:*}" # Strips the trailing line number (e.g., :123)
> +
> +    if [[ ! -f "$file_path" ]]; then
> +      echo "Could not find package file at $file_path"
> +      exit 1
> +    fi

We can hardcode this, too
