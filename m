From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlmod: 0.0.9 -> 0.1.1
Date: Fri, 26 Sep 2025 19:48:19 +0000
Message-ID: <446286.rc2383349553@nixpkgs.nixlore.dev>
In-Reply-To: <446286.rc2383268622@nixpkgs.nixlore.dev>
References: <446286@nixpkgs.nixlore.dev> <446286.rc2383268622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446286#discussion_r2383349553
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlmod/default.nix b/pkgs/development/tools/ocaml/ocamlmod/default.nix
> @@ -1,56 +1,30 @@
> [...]
> -  ocamlbuild,
> -  ounit,
> +  ounit2,
>  }:
>  
> -let
> -  # ounit is only available for OCaml >= 4.08
> -  doCheck = lib.versionAtLeast ocaml.version "4.08";

you're right here, should've kept this one...

 while i'm at it, i think it'd be helpful to keep `minimalOCamlVersion` in passthru instead of removing it so that version constraints introduced by libraries can be inherited:

`inherit (ounit2) minimalOCamlVersion;`

or

`doCheck = lib.versionAtLeast ounit2.minimalOCamlVersion;`

what do you think?
