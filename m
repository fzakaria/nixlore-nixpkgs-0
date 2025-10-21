From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.89.0 -> 1.90.0
Date: Tue, 21 Oct 2025 22:59:34 +0000
Message-ID: <451179.rc2449924644@nixpkgs.nixlore.dev>
In-Reply-To: <451179.rc2423222721@nixpkgs.nixlore.dev>
References: <451179@nixpkgs.nixlore.dev> <451179.rc2423222721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451179#discussion_r2449924644
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -62,6 +62,12 @@ rustPlatform.buildRustPackage.override
>      # fixes: the cargo feature `edition` requires a nightly version of Cargo, but this is the `stable` channel
>      RUSTC_BOOTSTRAP = 1;
>  
> +    RUSTFLAGS = lib.concatStringsSep " " [
> +      # Upstream defaults to lld, we want to use our linker
> +      "-Clinker-features=-lld"
> +      "-Clink-self-contained=-linker"
> +    ];

Confirmed on x86_64-linux that rustc works fine in a stdenv that does not have lld in PATH:

```nix
{ pkgs ? import (builtins.getFlake "github:nixos/nixpkgs/72155d28e214de9f7f1cbad4c46be4163720054b") { } }:
pkgs.stdenv.mkDerivation {
  name = "test-rustc";
  src = ./src;

  nativeBuildInputs = [ pkgs.rustc ];

  buildPhase = ''
    rustc main.rs
  '';

  installPhase = ''
    mkdir -p $out/bin
    mv main $out/bin/
  '';
}
```
