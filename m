From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Mon, 22 Sep 2025 12:05:15 +0000
Message-ID: <444745.rc2367985855@nixpkgs.nixlore.dev>
In-Reply-To: <444745.patch.a7ea0abc1b14@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev> <444745.patch.a7ea0abc1b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#discussion_r2367985855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobase/package.nix b/pkgs/by-name/au/autobase/package.nix
> @@ -27,7 +33,60 @@ buildNpmPackage (finalAttrs: {
> [...]
> +          exit 0
> +        fi
> +
> +        # File to replace stuff in
> +        fname="$(nix-instantiate --eval -E "with import ./. {}; (builtins.unsafeGetAttrPos \"version\" $UPDATE_NIX_ATTR_PATH).file" | cut -d'"' -f2)"
> +
> +        # Replace hash & lockfile
> +        sd --string-mode "$oldhash" "$newhash" "$fname"

Just use gnused, no need to force build a simple rust rewrite of it.
