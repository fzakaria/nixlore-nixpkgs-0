From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dprint:_Fix_build_failure_with_Rust_=E2=89=A5_1?= =?utf-8?q?.89.0?=
Date: Tue, 26 Aug 2025 02:43:16 +0000
Message-ID: <436967.rc2299594950@nixpkgs.nixlore.dev>
In-Reply-To: <436967.patch.db1c469ba9be@nixpkgs.nixlore.dev>
References: <436967@nixpkgs.nixlore.dev> <436967.patch.db1c469ba9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436967#discussion_r2299594950
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
> @@ -24,7 +25,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-Lt6CzSzppu5ULhzYN5FTCWtWK3AA4/8jRzXgQkU4Tco=";
>    };
>  
> -  cargoHash = "sha256-1opQaR3vbm/DpDY5oQ1VgA4nf0nCBknxfgOSPZQbtV4=";
> +  cargoPatches = [
> +    # Upgrade wasmer to 6.1.0-rc.3 to fix build failure with Rust ≥ 1.89.0
> +    (fetchpatch {

Since the upstream PR is still open, I understand we should vendor the patches rather than using `fetchpatch`.

https://github.com/NixOS/nixpkgs/blob/5d5636cb5eb7b492c4ca6070ef9b44675bf9c3a3/pkgs/README.md#L620-L658
