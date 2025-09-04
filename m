From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Thu, 04 Sep 2025 07:16:59 +0000
Message-ID: <439982.rc2321088917@nixpkgs.nixlore.dev>
In-Reply-To: <439982.rc2320935842@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.rc2320935842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2321088917
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocaml_make/package.nix b/pkgs/by-name/oc/ocaml_make/package.nix
> @@ -29,7 +29,11 @@ stdenv.mkDerivation {
>    meta = {
>      homepage = "http://www.ocaml.info/home/ocaml_sources.html";
>      description = "Generic OCaml Makefile for GNU Make";
> -    license = "LGPL";
> +    license = with lib.licenses; [
> +      lgpl21Only
> +      ocamlLgplLinkingException
> +      gpl3Only

The lgpl21 and linking exception are for the library part and the gpl3 is for the application parts, so these licenses are for diffrent parts of the package.

https://github.com/mmottl/ocaml-makefile/blob/main/LICENSE.md
