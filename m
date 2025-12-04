From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 16:09:13 +0000
Message-ID: <467858.rc2589687766@nixpkgs.nixlore.dev>
In-Reply-To: <467858.patch.99a8fbc878a8@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev> <467858.patch.99a8fbc878a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#discussion_r2589687766
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix b/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "frama-c-lannotate";
> +  version = "0.2.4";
> +
> +  src = fetchurl {
> +    url = "https://git.frama-c.com/pub/ltest/lannotate/-/archive/${finalAttrs.version}/lannotate-${finalAttrs.version}.tar.bz2";

You should probably use `fetchzip` or its wrapper `fetchFromGitLab` here.
