From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlmod: 0.0.9 -> 0.1.1
Date: Thu, 02 Oct 2025 19:51:11 +0000
Message-ID: <446286.rc2399909018@nixpkgs.nixlore.dev>
In-Reply-To: <446286.rc2399359453@nixpkgs.nixlore.dev>
References: <446286@nixpkgs.nixlore.dev> <446286.rc2399359453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446286#discussion_r2399909018
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlmod/default.nix b/pkgs/development/tools/ocaml/ocamlmod/default.nix
> @@ -1,56 +1,31 @@
> [...]
> +    hash = "sha256-qMG+y/iS+L4qtKiJX01pTTAdQuGLoIA+so1fqY9bm8o=";
> +  };
>  
> -  stdenv.mkDerivation
> -  {
> -    pname = "ocamlmod";
> -    version = "0.0.9";
> +  doCheck = lib.versionAtLeast ocaml.version "4.03";

Argh, sorry for the wrong suggestion. Disabling tests for OCaml < 4.08 made sense. This is the condition that was there initially.
