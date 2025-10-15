From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Wed, 15 Oct 2025 19:23:00 +0000
Message-ID: <451514.rc2433698453@nixpkgs.nixlore.dev>
In-Reply-To: <451514.patch.b225803c3e59@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.patch.b225803c3e59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2433698453
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter-en/package.nix b/pkgs/by-name/on/onscripter-en/package.nix
> @@ -1,66 +1,88 @@
> [...]
>  
> -stdenv.mkDerivation (finalAttrs: {
> -  pname = "onscripter-en";
> -  version = "20110930";
> +let
> +  inherit (onscripter) stdenv;
> +in
> +onscripter.overrideAttrs (

We should [avoid introducing new uses of `overrideAttrs`](https://github.com/NixOS/nixpkgs/blob/df65e0ab4ab644b9a9606e8250f6f26957ff3919/pkgs/README.md#overrideattrs-and-overridepythonattrs). This would ideally be a flag in the `onscripter` package, but considering this is a version from 2011, has no maintainer, and the upstream source is apparently gone, perhaps it would be better to simply drop this package?

It seems like there are active forks, though:

* https://github.com/Galladite27/ONScripter-EN
* https://github.com/insani-org/onscripter-insani
