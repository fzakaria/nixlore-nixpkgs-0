From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: 0.36.0 -> 0.37.0
Date: Tue, 29 Sep 2026 12:40:08 +0000
Message-ID: <568094.r5352709326@nixpkgs.nixlore.dev>
In-Reply-To: <568094@nixpkgs.nixlore.dev>
References: <568094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568094#pullrequestreview-5352709326
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I downloaded the built package :

```sh
nix-store -r /nix/store/m1hpcnzba07w91a4kvaki3jkqh9m5na1-cook-cli-0.37.0 \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-update-cache.nix-community.org/' \
  --option trusted-public-keys '
  nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
```

I generated static web site with the new `--feed` option

```sh
readonly RECIPES_PATH="./Recettes"
OUTPUT_BASE_PATH="$(realpath ./public)"
readonly OUTPUT_BASE_PATH
readonly OUTPUT_BASE_URL="https://recettes.pinage404.is-a.dev"
readonly LANG="fr-FR"

/nix/store/m1hpcnzba07w91a4kvaki3jkqh9m5na1-cook-cli-0.37.0/bin/cook build web \
    --base-path="$RECIPES_PATH" \
    --base-url="$OUTPUT_BASE_URL" \
    --lang="$LANG" \
    --sitemap="$OUTPUT_BASE_URL" \
    --feed \
    --repo-url="https://gitlab.com/pinage404/moku" \
    --compress \
    "$OUTPUT_BASE_PATH"
```

I see `atom.xml` and `rss.xml`

So LGTM

Good bot

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
