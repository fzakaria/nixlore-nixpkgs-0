From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Sat, 20 Sep 2025 20:49:30 +0000
Message-ID: <444745.rc2365812071@nixpkgs.nixlore.dev>
In-Reply-To: <444745.patch.09732a19551e@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev> <444745.patch.09732a19551e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#discussion_r2365812071
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperswarm/package.nix b/pkgs/by-name/hy/hyperswarm/package.nix
> @@ -24,7 +30,60 @@ buildNpmPackage (finalAttrs: {
> [...]
> +
> +        if [ "$oldversion" == "$newversion" ]; then
> +          echo "No new version."
> +          exit 0
> +        fi
> +
> +        # For NPM to behave nice
> +        HOME="$(mktemp -d)"

above
