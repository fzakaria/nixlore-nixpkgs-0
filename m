From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Wed, 15 Apr 2026 15:39:09 +0000
Message-ID: <510169.rc3087647556@nixpkgs.nixlore.dev>
In-Reply-To: <510169.r4114893820@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev> <510169.r4114893820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#discussion_r3087647556
X-GitHub-Login: alyssais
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

Quoting pkgs/README.md:

> Please do not introduce new uses of overrideAttrs or overridePythonAttrs in Nixpkgs.

Can't we always deny references to the build Cargo and rustc?
