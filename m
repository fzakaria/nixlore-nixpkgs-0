From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Thu, 16 Apr 2026 03:00:53 +0000
Message-ID: <510169.rc3090566419@nixpkgs.nixlore.dev>
In-Reply-To: <510169.rc3087647556@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev> <510169.rc3087647556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#discussion_r3090566419
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -120,10 +120,17 @@ in
> [...]
>          cargo =
>            if (!fastCross) then
> -            self.callPackage ./cargo.nix {
> +            (self.callPackage ./cargo.nix {
>                # Use boot package set to break cycle
>                rustPlatform = bootRustPlatform;
> -            }
> +            }).overrideAttrs

Arguably I'd think that `rustPlatform` actually should just provide a way to access cargo and rustc, except it already did that and that was turned into deprecated aliases. I get that when using `pkgs.rustPlatform` it's better to just use `pkgs.rustc` and `pkgs.cargo`, but when using custom rust platforms (and we do expose `pkgs.makeRustPlatform` so anyone can make their own custom rust platform) that's not the same after all and so we've ended up in a situation where a Rust package can't reliably name its own compiler.
