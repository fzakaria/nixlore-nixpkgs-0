From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Sun, 21 Sep 2025 12:01:46 +0000
Message-ID: <444745.rc2366199360@nixpkgs.nixlore.dev>
In-Reply-To: <444745.rc2365811865@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev> <444745.rc2365811865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#discussion_r2366199360
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
> @@ -37,9 +41,35 @@ buildGoModule (finalAttrs: {
> [...]
> +        if [ "$newhash" == "" ]; then
> +          echo "No new vendorHash."
> +          exit 0
> +        fi
> +
> +        fname="$(nix-instantiate --eval -E "with import ./. {}; (builtins.unsafeGetAttrPos \"version\" $UPDATE_NIX_ATTR_PATH).file" | cut -d'"' -f2)"
> +
> +        ${sd.meta.mainProgram} --string-mode "$oldhash" "$newhash" "$fname"

Just dropped the "smart" meta lookup and hardcoded `sd`, more consistent with the rest of the script(s).
