From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Thu, 16 Apr 2026 05:19:50 +0000
Message-ID: <510169.rc3090921046@nixpkgs.nixlore.dev>
In-Reply-To: <510169.rc3087647556@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev> <510169.rc3087647556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#discussion_r3090921046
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

I went ahead and updated the PR to undeprecate `rustPlatform.rust.{cargo,rustc}` and use that for `disallowedReferences`. I unspliced the packages at the same time because the original reason for deprecation was that they were spliced but from the wrong package set so `nativeBuildInputs = [ rustPlatform.rust.rustc ];` would misbehave. With the splicing removed that problem goes away.
