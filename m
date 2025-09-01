From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mado: init at 0.3.0
Date: Mon, 01 Sep 2025 13:59:42 +0000
Message-ID: <438541.c3242489434@nixpkgs.nixlore.dev>
In-Reply-To: <438541@nixpkgs.nixlore.dev>
References: <438541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438541#issuecomment-3242489434
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a derivation I wrote with the help of [`nix-init`](https://github.com/nix-community/nix-init):
>
> ```nix
> {
>   lib,
>   rustPlatform,
>   fetchFromGitHub,
>   pkg-config,
>   oniguruma,
>   rust-jemalloc-sys,
> }:
> 
> rustPlatform.buildRustPackage (finalAttrs: {
>   pname = "mado";
>   version = "0.3.0";
> 
>   src = fetchFromGitHub {
>     owner = "akiomik";
>     repo = "mado";
>     tag = "v${finalAttrs.version}";
>     hash = "sha256-wAuV4w0dKfUbJVLTdp59/u4y13SPy3wkRfTlpvyE/zY=";
>   };
> 
>   cargoHash = "sha256-fkalUnPkjjzhLaACh+WQP4tG5VzZ7wmrh5T1DVgSDwM=";
> 
>   nativeBuildInputs = [
>     pkg-config
>   ];
> 
>   buildInputs = [
>     oniguruma
>     rust-jemalloc-sys
>   ];
> 
>   env = {
>     RUSTONIG_SYSTEM_LIBONIG = true;
>   };
> 
>   checkFlags = [
>     # seem to be slightly broken inside of the build sandbox
>     "--skip=check_empty_stdin_with_file"
>     "--skip=check_stdin"
>     "--skip=check_stdin_with_file"
>     "--skip=generate_shell_completion_invalid"
>     "--skip=unknown_command"
>   ];
> 
>   meta = {
>     description = "A fast Markdown linter written in Rust";
>     homepage = "https://github.com/akiomik/mado";
>     changelog = "https://github.com/akiomik/mado/blob/v${finalAttrs.version}/CHANGELOG.md";
>     license = lib.licenses.asl20;
>     maintainers = with lib.maintainers; [ jasonxue1 ];
>     mainProgram = "mado";
>   };
> })
> ```
>
> Hope that helps.

I thought it's faster to install it with bin file instead of building from source.
Maybe I should add it to <cache.nixos.org>?
