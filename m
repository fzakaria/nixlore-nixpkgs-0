From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.89.0 -> 1.90.0
Date: Sat, 11 Oct 2025 23:54:40 +0000
Message-ID: <451179.rc2423222721@nixpkgs.nixlore.dev>
In-Reply-To: <451179.patch.72155d28e214@nixpkgs.nixlore.dev>
References: <451179@nixpkgs.nixlore.dev> <451179.patch.72155d28e214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451179#discussion_r2423222721
X-GitHub-Login: emilazy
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

Are we going to need this on every single Rust package? It seems like we’d have to bake it into `pkgs/build-support/rust/hooks/default.nix` for Cargo, but it would be a lot better to find a way to make the compiler work out of the box – otherwise other build systems and command‐line use of `rustc` will be broken too.

Putting it in the wrapper would be a potential last resort if we can’t figure out anything better.
