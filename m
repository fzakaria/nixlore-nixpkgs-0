From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.89.0 -> 1.90.0
Date: Sun, 12 Oct 2025 00:02:53 +0000
Message-ID: <451179.rc2423225521@nixpkgs.nixlore.dev>
In-Reply-To: <451179.rc2423224114@nixpkgs.nixlore.dev>
References: <451179@nixpkgs.nixlore.dev> <451179.rc2423224114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451179#discussion_r2423225521
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -97,8 +97,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    );
>  
> -  # Increase codegen units to introduce parallelism within the compiler.
> -  RUSTFLAGS = "-Ccodegen-units=10";
> +  RUSTFLAGS = lib.concatStringsSep " " [
> +    # Increase codegen units to introduce parallelism within the compiler.
> +    "-Ccodegen-units=10"
> +    # Upstream defaults to lld, we want to use our linker

Already noticed that a minute ago while testing aarch64-linux, will push a fix in a minute!
