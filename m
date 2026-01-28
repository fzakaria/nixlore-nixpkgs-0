From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uucp: modernize
Date: Wed, 28 Jan 2026 05:03:53 +0000
Message-ID: <484536.rc2734870006@nixpkgs.nixlore.dev>
In-Reply-To: <484536.patch.8b44a42746c7@nixpkgs.nixlore.dev>
References: <484536@nixpkgs.nixlore.dev> <484536.patch.8b44a42746c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484536#discussion_r2734870006
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uucp/default.nix b/pkgs/development/ocaml-modules/uucp/default.nix
> @@ -13,64 +13,57 @@
> [...]
> -  throw "${pname} needs at least OCaml ${minimalOCamlVersion}"
> -else
> -
> -  stdenv.mkDerivation {
> -
> -    name = "ocaml${ocaml.version}-${pname}-${version}";
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "uucp";

This `pname` is wrong (must include OCaml version).
