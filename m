From: "nicegamer7" <nicegamer7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-web: 1.3.13 -> 1.3.24
Date: Wed, 18 Mar 2026 13:28:17 +0000
Message-ID: <495113.rc2953446970@nixpkgs.nixlore.dev>
In-Reply-To: <495113.rc2937322188@nixpkgs.nixlore.dev>
References: <495113@nixpkgs.nixlore.dev> <495113.rc2937322188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495113#discussion_r2953446970
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -106,12 +106,74 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    # Construct new attribute name
> +    wasm_bindgen_attr="wasm-bindgen-cli_''${wasm_bindgen_version//./_}"
> +
> +    # 6. Replace old attribute name in file
> +    sed -i "s/wasm-bindgen-cli_[0-9_]\+/$wasm_bindgen_attr/g" "$file_path"
> +
> +    echo "Successfully updated wasm-bindgen-cli to $wasm_bindgen_attr"

Yes, I knew that as I made the script. I only made the script so that r-ryantm could open PRs more often, so that they can be merged easier.
