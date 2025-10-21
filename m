From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.89.0 -> 1.90.0
Date: Tue, 21 Oct 2025 14:06:47 +0000
Message-ID: <451179.rc2448482735@nixpkgs.nixlore.dev>
In-Reply-To: <451179.rc2423222721@nixpkgs.nixlore.dev>
References: <451179@nixpkgs.nixlore.dev> <451179.rc2423222721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451179#discussion_r2448482735
X-GitHub-Login: winterqt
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

> No, this only seems to be required to build cargo

This makes me somewhat suspect... I'd argue that if this were true, we wouldn't even need it to build Cargo, just rustc. :thinking:
