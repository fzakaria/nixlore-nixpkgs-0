From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docuum: update build to use `finalAttrs:` idiom
Date: Wed, 19 Nov 2025 17:57:31 +0000
Message-ID: <462948.rc2543036568@nixpkgs.nixlore.dev>
In-Reply-To: <462948.rc2541328356@nixpkgs.nixlore.dev>
References: <462948@nixpkgs.nixlore.dev> <462948.rc2541328356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462948#discussion_r2543036568
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docuum/package.nix b/pkgs/by-name/do/docuum/package.nix
> @@ -22,12 +24,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = with lib; {

Is it the default or not needed when using `rustPlatform.buildRustPackage`?
