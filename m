From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmake: Searches for qmlcachegen in the wrong directory
Date: Sat, 23 May 2026 22:59:10 +0000
Message-ID: <486645.c4526749406@nixpkgs.nixlore.dev>
In-Reply-To: <486645@nixpkgs.nixlore.dev>
References: <486645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486645#issuecomment-4526749406
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `flake.nix`:
>
> ```
> {
>   description = "My Rust Project";
> 
>   inputs = {
>     flake-utils.url = "github:numtide/flake-utils";
>     nixpkgs.url = "github:NixOS/nixos-25.11";
>     rust-overlay = {
>       url = "github:oxalica/rust-overlay";
>       inputs.nixpkgs.follows = "nixpkgs";
>     };
>   };
> 
>   outputs = { self, nixpkgs, flake-utils, rust-overlay }:
>     flake-utils.lib.eachDefaultSystem (system:
>     let
>       overlays = [ (import rust-overlay) ];
>       pkgs = import nixpkgs {
>         inherit system overlays;
>       };
>     in
>     {
>       devShells.default = import ./shell.nix { inherit pkgs; };
>     }
>   );
> }
> ```
>
> `shell.nix`:
>
> ```
> { pkgs ? import <nixpkgs> { } }:
> let
>   rustVersion = "latest";
>   rust = pkgs.rust-bin.stable.${rustVersion}.default.override {
>     extensions = [
>       "rust-src" # for rust-analyzer
>     ];
>   };
>   qtEnv = with pkgs.qt6; env "qt-custom-${qtbase.version}" [
>     qtdeclarative
>   ];
> in
> pkgs.mkShell {
>   nativeBuildInputs = with pkgs; [
>     qtEnv
>     makeWrapper
>   ] ++ (with rust-bin.stable.latest.default; [
>     rustc
>     cargo
>     rustfmt
>     rust-analyzer
>     clippy
>   ]);
>   buildInputs = [
>     rust
>   ] ++ (with pkgs; [
>     rust-analyzer
>     pkg-config
>     libglvnd
>     qtEnv
>     kdePackages.kirigami
>   ]);
>   RUST_SRC_PATH = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}";
>   shellHook = ''
>     # Add Qt-related environment variables.
>     # https://discourse.nixos.org/t/python-qt-woes/11808/10
>     setQtEnvironment=$(mktemp)
>     random=$(openssl rand -base64 20 | sed "s/[^a-zA-Z0-9]//g")
>     makeWrapper "$(type -p sh)" "$setQtEnvironment" "''${qtWrapperArgs[@]}" --argv0 "$random"
>     sed "/$random/d" -i "$setQtEnvironment"
>     source "$setQtEnvironment"
>     export QMAKE="${qtEnv}/bin/qmake"
>   '';
> }
> ```
>
> I `cd` into the directory and run `nix develop --command zsh` (`nix develop` should suffice, but I prefer zsh). I can then run `cargo build`, `cargo run`, etc. You probably don't need all of the packages in that shell: some are additional dev tools, some are extra dependencies of my project.

i had to add
`export QML2_IMPORT_PATH="$QML2_IMPORT_PATH:$NIXPKGS_QML_SEARCH_PATHS"`
to shell hook to let me run cargo run. tbf i think qt wrapper hook should handle it while packaging but for devenev i think it is needed
