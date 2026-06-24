From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd: remove xtask build tool from package output
Date: Wed, 24 Jun 2026 08:37:48 +0000
Message-ID: <530358.rc3465698107@nixpkgs.nixlore.dev>
In-Reply-To: <530358.patch.74f5fb0bc9e4@nixpkgs.nixlore.dev>
References: <530358@nixpkgs.nixlore.dev> <530358.patch.74f5fb0bc9e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530358#discussion_r3465698107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sd/package.nix b/pkgs/by-name/sd/sd/package.nix
> @@ -21,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [ installShellFiles ];
>  
>    postInstall = ''
> +    rm $out/bin/xtask

Can we use cargoBuildFlags like in #533856? To avoid having to compile and link it in the first place.
