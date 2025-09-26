From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlmod: 0.0.9 -> 0.1.1
Date: Fri, 26 Sep 2025 20:19:38 +0000
Message-ID: <446286.rc2383411684@nixpkgs.nixlore.dev>
In-Reply-To: <446286.rc2383268622@nixpkgs.nixlore.dev>
References: <446286@nixpkgs.nixlore.dev> <446286.rc2383268622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446286#discussion_r2383411684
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

i mean in the current buildDunePackage  implementation, minimalOCamlVersion is removed

instead of removing it, we // minimalOCamlVersion into passthru so that the above example usage can be valid (in a new PR ofc, also need to change how the errors are thrown in a less forceful way)
