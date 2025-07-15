From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: generate completions when cross compiling (and possible)
Date: Tue, 15 Jul 2025 02:28:27 +0000
Message-ID: <425270.rc2206149450@nixpkgs.nixlore.dev>
In-Reply-To: <425270.patch.b7e3dedd717e@nixpkgs.nixlore.dev>
References: <425270@nixpkgs.nixlore.dev> <425270.patch.b7e3dedd717e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425270#discussion_r2206149450
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -82,6 +83,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    buildNoDefaultFeatures = true;
>  
>    postInstall =
> +    let
> +      niri = "${stdenv.hostPlatform.emulator buildPackages} ${placeholder "out"}/bin/niri";

usage of emulator is discouraged, see https://github.com/NixOS/nixpkgs/pull/422712
