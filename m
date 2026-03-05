From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: use installFonts hook
Date: Thu, 05 Mar 2026 11:53:51 +0000
Message-ID: <495675.rc2889524746@nixpkgs.nixlore.dev>
In-Reply-To: <495675.patch.11698393d895@nixpkgs.nixlore.dev>
References: <495675@nixpkgs.nixlore.dev> <495675.patch.11698393d895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495675#discussion_r2889524746
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
> @@ -15,14 +16,13 @@ stdenvNoCC.mkDerivation {
>      hash = "sha256-V0zWbNYT3RGO9vjX+GHfO38ywMozcZVJkBZH+8G5sC0=";
>    };
>  
> +  nativeBuildInputs = [ installFonts ];
> +
>    dontBuild = true;
>  
> +  # default installPhase invokes python, but we still want the font hook to run

Do you mean that the upstream package has a Makefile that tries to use Python during installation?
