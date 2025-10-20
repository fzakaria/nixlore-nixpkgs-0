From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stringzilla: fix build on `aarch64-linux`
Date: Mon, 20 Oct 2025 16:56:01 +0000
Message-ID: <453903.rc2445588092@nixpkgs.nixlore.dev>
In-Reply-To: <453903.patch.de60b9827c49@nixpkgs.nixlore.dev>
References: <453903@nixpkgs.nixlore.dev> <453903.patch.de60b9827c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453903#discussion_r2445588092
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stringzilla/default.nix b/pkgs/development/python-modules/stringzilla/default.nix
> @@ -21,6 +22,15 @@ buildPythonPackage rec {
>      hash = "sha256-0CIekVxChvH912vFnBF2FR1YyIpxi3SD7KhBlh7yFGA=";
>    };
>  
> +  patches = [
> +    # Fix Linux ARM build: define _POSIX_C_SOURCE before all includes
> +    # Remove once it's part of a release

Your patch doesn't look right to me. Shouldn't `_POSIX_C_SOURCE` still be undefined later?
How about we use `env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE"` for now?
