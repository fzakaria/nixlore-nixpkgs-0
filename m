From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks-{web,desktop}: synchronize updating gomuks-desktop with gomuks-web
Date: Wed, 12 Aug 2026 22:33:02 +0000
Message-ID: <547270.rc3770834928@nixpkgs.nixlore.dev>
In-Reply-To: <547270.patch.964489f4bdb7@nixpkgs.nixlore.dev>
References: <547270@nixpkgs.nixlore.dev> <547270.patch.964489f4bdb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547270#discussion_r3770834928
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
> @@ -76,14 +82,51 @@ buildGoModule (finalAttrs: {
> [...]
> +      };
> +      text = ''
> +        set -euo pipefail
> +
> +        new_src="$(nix-build --attr "pkgs.$PNAME.src" --no-out-link)/desktop"
> +        new_electron_major="$(jq -r '.devDependencies.electron' "$new_src/package.json" | cut -d. -f1)"
> +
> +        sed -i -E "s/electron_[0-9]+/electron_$new_electron_major/g" "$PKG_DIR/../gomuks-desktop/package.nix"

nit: `/g` is probably unnecessary
