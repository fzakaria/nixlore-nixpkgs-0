From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Thu, 29 Jan 2026 14:10:32 +0000
Message-ID: <484748.rc2741851481@nixpkgs.nixlore.dev>
In-Reply-To: <484748.rc2737680775@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev> <484748.rc2737680775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r2741851481
X-GitHub-Login: eljamm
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

We could do that, but I feel like keeping all overrides inside the package itself would be better going forward. This overriding pattern emerged following the migration of packages to `pkgs/by-name`, which aims to reduce the calls in `all-packages.nix`. As the `by-name` structure gains more adoption by different package sets, using callsites such as `ocaml-packages.nix` would probably be undesirable.
