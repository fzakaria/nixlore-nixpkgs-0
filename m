From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knot-resolver-manager_6: simplify handling of paths, including in the NixOS service
Date: Wed, 17 Dec 2025 17:30:29 +0000
Message-ID: <471340.rc2627944094@nixpkgs.nixlore.dev>
In-Reply-To: <471340.rc2627325831@nixpkgs.nixlore.dev>
References: <471340@nixpkgs.nixlore.dev> <471340.rc2627325831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471340#discussion_r2627944094
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
> @@ -1,15 +1,15 @@
> [...]
>    knot-resolver_6,
>    python3Packages,
> -  extraFeatures ? false,
> +  extraFeatures ? false, # catch-all if defaults aren't enough
>  }:
>  let
> -  knot-resolver = knot-resolver_6.override { inherit extraFeatures; };
> +  kresd = knot-resolver_6.finalPackage; # TODO: does the finalPackage help us?

Either way, I don't care much about these internal names (just `let` scope).  I'm more concerned about names like `pkgs.knot-resolver_6`.
