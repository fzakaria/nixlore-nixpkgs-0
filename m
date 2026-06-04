From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: support cross-compilation of Rust build.rs script
Date: Thu, 04 Jun 2026 17:45:31 +0000
Message-ID: <526949.rc3357913608@nixpkgs.nixlore.dev>
In-Reply-To: <526949.rc3351581649@nixpkgs.nixlore.dev>
References: <526949@nixpkgs.nixlore.dev> <526949.rc3351581649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526949#discussion_r3357913608
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -173,6 +173,8 @@ stdenv.mkDerivation (finalAttrs: {
>                       "RUST_TARGET_DIR = target/${stdenv.hostPlatform.rust.cargoShortTarget}/"
>    '';
>  
> +  depsBuildBuild = lib.optionals rustSupport [ buildPackages.stdenv.cc ];

Thank you for the review. I have added a short comment as suggested.
