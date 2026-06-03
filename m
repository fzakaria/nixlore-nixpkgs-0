From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: support cross-compilation of Rust build.rs script
Date: Wed, 03 Jun 2026 20:12:48 +0000
Message-ID: <526949.rc3351581649@nixpkgs.nixlore.dev>
In-Reply-To: <526949.patch.0ad3d6f1e721@nixpkgs.nixlore.dev>
References: <526949@nixpkgs.nixlore.dev> <526949.patch.0ad3d6f1e721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526949#discussion_r3351581649
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -173,6 +173,8 @@ stdenv.mkDerivation (finalAttrs: {
>                       "RUST_TARGET_DIR = target/${stdenv.hostPlatform.rust.cargoShortTarget}/"
>    '';
>  
> +  depsBuildBuild = lib.optionals rustSupport [ buildPackages.stdenv.cc ];

I'd like a short comment to explain why this is necessary, so people don't need to go spelunking in the commit history.
