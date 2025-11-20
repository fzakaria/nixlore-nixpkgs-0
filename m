From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docuum: update build to use `finalAttrs:` idiom
Date: Thu, 20 Nov 2025 00:19:42 +0000
Message-ID: <462948.rc2543943083@nixpkgs.nixlore.dev>
In-Reply-To: <462948.rc2541328356@nixpkgs.nixlore.dev>
References: <462948@nixpkgs.nixlore.dev> <462948.rc2541328356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462948#discussion_r2543943083
X-GitHub-Login: Aleksanaa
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

Remove `with lib;`
