From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Wed, 15 Apr 2026 18:29:35 +0000
Message-ID: <510169.rc3088584224@nixpkgs.nixlore.dev>
In-Reply-To: <510169.rc3087647556@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev> <510169.rc3087647556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#discussion_r3088584224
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

I'm unsure how to name them from within the package itself, since they're part of `rustPlatform` and it doesn't have accessors for them. I considered trying to go through `rust.packages.prebuilt` but I'm not sure if that would be a problem in the cross-compile case.

I suppose I could add a `bootstrapRustPackages ? null` parameter and provide that in the `callPackage` args?
