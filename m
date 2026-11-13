From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Fri, 13 Nov 2026 15:56:19 +0000
Message-ID: <586824.rc4565561690@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4551728387@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4551728387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4565561690
X-GitHub-Login: phanirithvij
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

From https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4565362721 there is a pr in staging which adds this support.

So I will disable this test for now with a fixme comment to remove it later, and leave it for next time.
