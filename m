From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ocamlPackages.odoc: split into multiple outputs
Date: Wed, 02 Sep 2026 05:53:49 +0000
Message-ID: <559002.rc3911145447@nixpkgs.nixlore.dev>
In-Reply-To: <559002.rc3911070442@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev> <559002.rc3911070442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002#discussion_r3911145447
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wyrd/default.nix b/pkgs/tools/misc/wyrd/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>      ocamlPackages.findlib
>      ocamlPackages.ocaml
> -    ocamlPackages.odoc
> +    (lib.getBin ocamlPackages.odoc)

https://nixos.org/manual/nixpkgs/stable/#function-library-lib.attrsets.getBin

> Get a package’s bin output. If the output does not exist, fallback to .out and then to the default.

At the commit that makes this change, there is no `bin` output yet, so this will refer to the single output of the `odoc` derivation. At the next commit, this will change to the `bin` output.
