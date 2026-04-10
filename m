From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 23:12:15 +0000
Message-ID: <508532.rc3067102242@nixpkgs.nixlore.dev>
In-Reply-To: <508532.rc3064923663@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev> <508532.rc3064923663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#discussion_r3067102242
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -28,32 +29,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          PKG_FILE = toString ./package.nix;
> +        };
> +        text = ''
> +          new_src="$(nix-build --attr "pkgs.$PNAME.src" --no-out-link)"
> +          new_electron_major="$(jq '.devDependencies.electron' "$new_src/package.json" | grep --perl-regexp --only-matching '\d+' | head -n 1)"
> +          new_pnpm_major="$(jq '.packageManager' "$new_src/package.json" | grep --perl-regexp --only-matching '\d+' | head -n 1)"
> +          sed -i -E "s/electron_[0-9]+/electron_$new_electron_major/g" "$PKG_FILE"
> +          sed -i -E "s/pnpm_[0-9_]+/pnpm_$new_pnpm_major/g" "$PKG_FILE"

Right. I think "fixing" the pattern here is actually making it worse because switching to `pnpm_10` will, apparently, break the package at runtime, as per [this discussion](https://github.com/NixOS/nixpkgs/pull/488068).

Instead of fixing the pattern, I think we should comment it out and leave a comment to re-enable the updater for `pnpm` once it's safe to bump it past `pnpm_10_29_2`.
