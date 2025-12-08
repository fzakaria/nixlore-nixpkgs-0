From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Mon, 08 Dec 2025 15:47:36 +0000
Message-ID: <467858.rc2599134188@nixpkgs.nixlore.dev>
In-Reply-To: <467858.patch.5b57a7da1237@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev> <467858.patch.5b57a7da1237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#discussion_r2599134188
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/frama-c/default.nix b/pkgs/development/ocaml-modules/frama-c/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  yaml,
> +  yojson,
> +  zarith,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "ocaml${ocaml.version}-frama-c";
> +  inherit (framac) version meta;

You need to override `framac` and call it with the current `ocamlPackages`. Otherwise, you’ll get errors such as:

> Error: /nix/store/bfcmdhhba2di6qlh5fswg501dq7g3gyb-ocaml5.2.1-frama-c-31.0/lib/ocaml/5.2.1/site-lib/frama-c/kernel/frama_c_kernel.cmi
       is not a compiled interface for this version of OCaml.
It seems to be for a newer version of OCaml.
