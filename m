From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cudd: init at 0.1.3
Date: Mon, 02 Mar 2026 20:33:30 +0000
Message-ID: <494805.rc2874544989@nixpkgs.nixlore.dev>
In-Reply-To: <494805.patch.dd51f3e0fc59@nixpkgs.nixlore.dev>
References: <494805@nixpkgs.nixlore.dev> <494805.patch.dd51f3e0fc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494805#discussion_r2874544989
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudd/default.nix b/pkgs/development/ocaml-modules/cudd/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-RLImpj+5fPjZTds+r1q5rGn001QQo2GzOvJQWJlBR64=";
> +  };
> +
> +  cuddTarball = fetchurl {
> +    url = "https://github.com/ivmai/cudd/archive/refs/tags/cudd-3.0.0.tar.gz";
> +    hash = "sha256-X+FFBBxZRonm589M1iPV8rfDYmFwi+jJpyrtcs9nrM4=";
> +  };

Why is this an argument to `buildDunePackage`? It might be worth moving this up in a separate `let … in` block.
