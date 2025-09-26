From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlmod: 0.0.9 -> 0.1.1
Date: Fri, 26 Sep 2025 21:16:30 +0000
Message-ID: <446286.rc2383511303@nixpkgs.nixlore.dev>
In-Reply-To: <446286.patch.b1c58f7f210c@nixpkgs.nixlore.dev>
References: <446286@nixpkgs.nixlore.dev> <446286.patch.b1c58f7f210c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446286#discussion_r2383511303
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlmod/default.nix b/pkgs/development/tools/ocaml/ocamlmod/default.nix
> @@ -1,56 +1,31 @@
> [...]
> -  # ounit is only available for OCaml >= 4.08
> -  doCheck = lib.versionAtLeast ocaml.version "4.08";
> -in
> +buildDunePackage (finalAttrs: {
> +  pname = "ocamlmod";
> +  version = "0.1.1";
>  
> -lib.throwIf (lib.versionAtLeast ocaml.version "5.0") "ocamlmod is not available for OCaml ≥ 5.0"

Can you please move this test to the `oasis` derivation?

Also please set `minimalOCamlVersion` (to at least `4.03`) here.
