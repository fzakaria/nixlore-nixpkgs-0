From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Thu, 29 Jan 2026 12:44:17 +0000
Message-ID: <484748.rc2741465356@nixpkgs.nixlore.dev>
In-Reply-To: <484748.rc2737680775@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev> <484748.rc2737680775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r2741465356
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_marshal/default.nix b/pkgs/development/ocaml-modules/ppx_marshal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  buildInputs = [
> +    gendarme
> +    gendarme-csv
> +    gendarme-ezjsonm
> +    gendarme-toml
> +    gendarme-yaml
> +    gendarme-yojson
> +    finalAttrs.passthru.deps.ppxlib

i think it'd be better to do the override at call site (ocaml-packages.nix)

so if users really do want to override they can just override the drv argument

this way we can also get rid of `finalAttrs.passthru.deps.ppxlib` in `gendarme-*` packages
