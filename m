From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.89.0 -> 1.90.0
Date: Sun, 12 Oct 2025 00:05:17 +0000
Message-ID: <451179.rc2423226773@nixpkgs.nixlore.dev>
In-Reply-To: <451179.rc2423222721@nixpkgs.nixlore.dev>
References: <451179@nixpkgs.nixlore.dev> <451179.rc2423222721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451179#discussion_r2423226773
X-GitHub-Login: NyCodeGHG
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

No, this only seems to be required to build cargo
