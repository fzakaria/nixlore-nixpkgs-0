From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stringzilla: fix build on `aarch64-linux`
Date: Mon, 20 Oct 2025 17:09:46 +0000
Message-ID: <453903.rc2445619732@nixpkgs.nixlore.dev>
In-Reply-To: <453903.rc2445588092@nixpkgs.nixlore.dev>
References: <453903@nixpkgs.nixlore.dev> <453903.rc2445588092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453903#discussion_r2445619732
X-GitHub-Login: aciceri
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

No because `stringzilla.h` (included after `Python.h`) needs `_POSIX_C_SOURCE` to be defined so that its `#include <setjmp.h>` and `#include
  <signal.h>` expose the POSIX functions.

This is not exactly my area of ​​expertise and I got some help from an LLM but the change makes sense to me.

> How about we use env.NIX_CFLAGS_COMPILE = "-D_POSIX_C_SOURCE" for now?

However yes, this is probably cleaner since I've no idea idea if the upstream maintainer will like my solution. Just pushed it.
