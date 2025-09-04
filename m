From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] treewide: remove stringy licenses
Date: Thu, 04 Sep 2025 06:10:06 +0000
Message-ID: <439982.rc2320935842@nixpkgs.nixlore.dev>
In-Reply-To: <439982.patch.4875c867f3e2@nixpkgs.nixlore.dev>
References: <439982@nixpkgs.nixlore.dev> <439982.patch.4875c867f3e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439982#discussion_r2320935842
X-GitHub-Login: ulrikstrid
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

Is `gpl3Only` correct? I'm not well versed in the licenses but the linking exception seems important
