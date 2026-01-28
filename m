From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Wed, 28 Jan 2026 17:53:25 +0000
Message-ID: <484748.rc2737821864@nixpkgs.nixlore.dev>
In-Reply-To: <484748.rc2737680775@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev> <484748.rc2737680775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r2737821864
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

So users can easily override it if they need to. For example:

```nix
ocamlPackages.ppx_marshal.overrideAttrs (oldAttrs: { passthru.deps.ppxlib = ocamlPackages.ppxlib; })
```
