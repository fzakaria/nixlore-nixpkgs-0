From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: patch to fix x86_64-darwin, rust 1.88
Date: Fri, 25 Jul 2025 12:59:14 +0000
Message-ID: <427427.rc2231026306@nixpkgs.nixlore.dev>
In-Reply-To: <427427.rc2230698090@nixpkgs.nixlore.dev>
References: <427427@nixpkgs.nixlore.dev> <427427.rc2230698090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427427#discussion_r2231026306
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-check/package.nix b/pkgs/by-name/hy/hydra-check/package.nix
> @@ -23,6 +24,13 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-G9M+1OWp2jlDeSDFagH/YOCdxGQbcru1KFyKEUcMe7g=";
>  
> +  patches =
> +    lib.optional
> +      (lib.hasPrefix "1.88" buildPackages.rustc.version && stdenv.buildPlatform.system == "x86_64-darwin")

Hmm OK since this is could be a performance penalty, maybe it _is_ a good reason to apply this patch only for (hostPlatform) `x86_64-darwin`. I have a question: Is it possible in the Rust ecosystem to write in a `Cargo.toml` file that only certain host platforms should compile dependencies differently?
