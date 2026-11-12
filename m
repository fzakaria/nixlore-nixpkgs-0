From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Thu, 12 Nov 2026 14:27:29 +0000
Message-ID: <586824.rc4551728387@nixpkgs.nixlore.dev>
In-Reply-To: <586824.patch.cddb729d79df@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.patch.cddb729d79df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4551728387
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
> @@ -109,18 +110,20 @@ buildPythonPackage (finalAttrs: {
> [...]
> +  ]
> +  ++ finalAttrs.passthru.optional-dependencies.test;
>  
> -  pythonRelaxDeps = [
> -    "numpy"
> -    "scipy"
> +  disabledTests = [
> +    # imagecodecs in nixpkgs is built without ccittfax4

Maybe we can add this feature to `imagecodecs`?
