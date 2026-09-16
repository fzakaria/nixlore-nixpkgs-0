From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elegoo-slicer: init at 1.5.3.5
Date: Wed, 16 Sep 2026 18:36:56 +0000
Message-ID: <561357.rc4029491388@nixpkgs.nixlore.dev>
In-Reply-To: <561357.patch.167e188df803@nixpkgs.nixlore.dev>
References: <561357@nixpkgs.nixlore.dev> <561357.patch.167e188df803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561357#discussion_r4029491388
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elegoo-slicer/package.nix b/pkgs/by-name/el/elegoo-slicer/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/elegooofficial/ElegooSlicer/releases/download/v${version}/ElegooSlicer_Linux_V${version}.AppImage";
> +    hash = "sha256-ezs/CODQ1Ru0cshYZdG+mwwoOFQj2rocsMOyJdAQGvw=";
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {

Small nit, but this looks cleaner imo.

```suggestion
appimageTools.wrapType2 (finalAttrs: let 
    appimageContents = appimageTools.extract { inherit (finalAttrs) pname version src; };
  in {
```
