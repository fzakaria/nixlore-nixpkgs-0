From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.39.7 -> 0.40.1
Date: Wed, 05 Aug 2026 06:45:44 +0000
Message-ID: <548977.rc3718518461@nixpkgs.nixlore.dev>
In-Reply-To: <548977.rc3717534109@nixpkgs.nixlore.dev>
References: <548977@nixpkgs.nixlore.dev> <548977.rc3717534109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548977#discussion_r3718518461
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -68,15 +67,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -
> -  postInstall = ''
> -    installManPage target/dist/*.1
> -    installShellCompletion target/dist/lx.{bash,fish} --zsh target/dist/_lx
> -  '';
> +  postInstall =
> +    let
> +      lx = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/lx";

Added a guard with a fallback to `cargo xtask`.
`pkgsCross.aarch64-multiplatform.lux-cli` builds successfully on my machine.
