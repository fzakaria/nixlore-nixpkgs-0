From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ocamlPackages.odoc: split into multiple outputs
Date: Wed, 02 Sep 2026 05:39:46 +0000
Message-ID: <559002.rc3911070442@nixpkgs.nixlore.dev>
In-Reply-To: <559002.patch.0d3824d86590@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev> <559002.patch.0d3824d86590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002#discussion_r3911070442
X-GitHub-Login: ulrikstrid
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

Correct me if I'm wrong, but isn't `getBin` used to get the path of the bin? And what we want here is `ocamlPackages.odoc.bin`?
