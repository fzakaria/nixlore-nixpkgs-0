From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Sat, 21 Feb 2026 15:54:32 +0000
Message-ID: <463720.c3939003057@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-3939003057
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got it working with `buildRustPackage`

```nix
{ pkgs ? import ./. { } }:
let
  pkgs' = pkgs.pkgsCross.wasi32;
in
pkgs'.rustPlatform.buildRustPackage (finalAttrs: {
  name = "hello-world";
  version = "0.0.0";

  # cargo init --bin --name hello-world
  src = ./wasitest;
  cargoHash = "sha256-oCU9tRykvD/lzHo75X07l3143ZrKi15WY1Dv231yhQI=";

  cargoBuildFlags = [ "--target wasm32-wasip1" ];
  env.RUSTFLAGS = "-C linker=wasm-ld";
  nativeBuildInputs = [ pkgs'.buildPackages.lld ];
})
```

IMO, the packages should not have to specify the last three lines to actually work
