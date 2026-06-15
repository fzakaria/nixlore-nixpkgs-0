From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: generate Rust bindings
Date: Mon, 15 Jun 2026 01:49:28 +0000
Message-ID: <531534.rc3410657224@nixpkgs.nixlore.dev>
In-Reply-To: <531534.patch.74a7a22ea1d2@nixpkgs.nixlore.dev>
References: <531534@nixpkgs.nixlore.dev> <531534.patch.74a7a22ea1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531534#discussion_r3410657224
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -29,10 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      cmakeMinimal
>      ninja
> +  ]
> +  ++ lib.optionals withRustBindings [
> +    rust-bindgen
> +    rustfmt

```suggestion

```
(and at the top of the file) this was made optional in https://github.com/aws/aws-lc/commit/b2e3d6698b6153b13082a181d7f4dda12319d24d, and it just gracefully degrades to prettyplease. i don't think we particularly need generated bindings to be pretty, so i think it'd be reasonable to drop the rustfmt dependency.
