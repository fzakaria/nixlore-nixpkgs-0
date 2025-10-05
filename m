From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Sun, 05 Oct 2025 21:49:12 +0000
Message-ID: <445078.rc2404683266@nixpkgs.nixlore.dev>
In-Reply-To: <445078.rc2378071698@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.rc2378071698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2404683266
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib3mf/package.nix b/pkgs/by-name/li/lib3mf/package.nix
> @@ -93,6 +93,11 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-warn "RAND_cleanup();" "" \
>        --replace-warn "EVP_cleanup();" "" \
>        --replace-warn "CRYPTO_cleanup_all_ex_data();" ""
> +
> +    # Fix CMake export
> +    substituteInPlace cmake/lib3mfConfig.cmake \
> +      --replace-fail "$""{LIB3MF_ROOT_DIR}/include" "$""{LIB3MF_ROOT_DIR}/include/lib3mf" \
> +      --replace-fail "$""{LIB3MF_ROOT_DIR}/lib" "$out/lib"

https://github.com/3MFConsortium/lib3mf/pull/434
