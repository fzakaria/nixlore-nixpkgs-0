From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] roboto*: use installFonts
Date: Thu, 05 Mar 2026 06:44:45 +0000
Message-ID: <496792.rc2887986089@nixpkgs.nixlore.dev>
In-Reply-To: <496792.patch.87799c59c359@nixpkgs.nixlore.dev>
References: <496792@nixpkgs.nixlore.dev> <496792.patch.87799c59c359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496792#discussion_r2887986089
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roboto/package.nix b/pkgs/by-name/ro/roboto/package.nix
> @@ -14,13 +15,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    runHook preInstall
> +  nativeBuildInputs = [ installFonts ];
>  
> -    install -Dm644 unhinted/static/*.ttf -t $out/share/fonts/truetype
> -
> -    runHook postInstall
> -  '';
> +  preInstall = "cd unhinted/static";

Thats what we have `sourceRoot` for


```suggestion
  sourceRoot = "${finalAttrs.src.name}/unhinted/static";
```
