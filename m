From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-check: patch to fix x86_64-darwin, rust 1.88
Date: Fri, 25 Jul 2025 15:10:31 +0000
Message-ID: <427427.rc2231377884@nixpkgs.nixlore.dev>
In-Reply-To: <427427.rc2230698090@nixpkgs.nixlore.dev>
References: <427427@nixpkgs.nixlore.dev> <427427.rc2230698090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427427#discussion_r2231377884
X-GitHub-Login: bryango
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

> Is it possible in the Rust ecosystem to write in a `Cargo.toml` file that only certain host platforms should compile dependencies differently?

Yeah this is also the first thing I thought about (because there are similar conditional compilation constructs that may be used), but turns out it is not possible (modulo some workarounds[^workaround]); see: https://github.com/rust-lang/cargo/issues/4897

[^workaround]: A particular workaround: one can define a [custom compilation profile](https://doc.rust-lang.org/cargo/reference/profiles.html#custom-profiles), but it's impossible to tie the profile to a specific platform, so the profile-switching logic still needs to be implemented in nix.
