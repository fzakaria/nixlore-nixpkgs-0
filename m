From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-hifi: 6.0.1 -> 6.1.0, add updateScript
Date: Wed, 11 Feb 2026 14:41:51 +0000
Message-ID: <486137.rc2793677357@nixpkgs.nixlore.dev>
In-Reply-To: <486137.patch.d3353b075142@nixpkgs.nixlore.dev>
References: <486137@nixpkgs.nixlore.dev> <486137.patch.d3353b075142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486137#discussion_r2793677357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
> @@ -187,8 +191,32 @@ buildNpmPackage (self: {
> [...]
> +        ]
> +      }:$PATH"
> +
> +      nix-update 'tidal-hifi'
> +
> +      TIDAL_VERSION="$(nix-instantiate --eval --raw -A 'tidal-hifi.version')"
> +      YAML="$(curl --silent "https://raw.githubusercontent.com/Mastermindzh/tidal-hifi/refs/tags/$TIDAL_VERSION/build/electron-builder.base.yml")"
> +      NEW_VERSION="$(yq -r '.electronVersion' <<< "$YAML")"

```suggestion
      NEW_VERSION="$(curl --silent "https://raw.githubusercontent.com/Mastermindzh/tidal-hifi/refs/tags/$TIDAL_VERSION/build/electron-builder.base.yml" | yq -r '.electronVersion')"
```
nit
