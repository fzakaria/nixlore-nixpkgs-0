From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-web: 1.3.13 -> 1.3.24
Date: Sun, 15 Mar 2026 20:40:52 +0000
Message-ID: <495113.rc2937322188@nixpkgs.nixlore.dev>
In-Reply-To: <495113.patch.c6aac500b1a3@nixpkgs.nixlore.dev>
References: <495113@nixpkgs.nixlore.dev> <495113.patch.c6aac500b1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495113#discussion_r2937322188
X-GitHub-Login: SuperSandro2000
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

note: this may require manual interventaion as not every version is packaged.
