From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: 0.37.0 -> 0.38.1
Date: Sun, 11 Oct 2026 10:40:02 +0000
Message-ID: <572356.r5482983552@nixpkgs.nixlore.dev>
In-Reply-To: <572356@nixpkgs.nixlore.dev>
References: <572356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572356#pullrequestreview-5482983552
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It tried to build with previous version (`0.37.0`) with Italian language :
```sh
cook build web \
    --base-path="$RECIPES_PATH" \
    --base-url="$OUTPUT_BASE_URL" \
    --lang="it-IT" \
    "$OUTPUT_BASE_PATH"
```
It fails as expected :
```txt
error: invalid value 'it-IT' for '--lang <LANG>': unsupported language 'it-IT'. Supported: en-US, de-DE, nl-NL, fr-FR, es-ES, eu-ES, sv-SE

For more information, try '--help'.
```
I downloaded the new version :
```sh
nix-store -r /nix/store/nd4x3g6l9xq3xfj3cwcnx0dmwhidz36r-cook-cli-0.38.1 \
   --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-update-cache.nix-community.org/' \
   --option trusted-public-keys '
nixpkgs-update-cache.nix-community.org-1:U8d6wiQecHUPJFSqHN9GSSmNkmdiFW7GW7WNAnHW0SM=
cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
'
```
I build with new version with Italian language :
```sh
/nix/store/nd4x3g6l9xq3xfj3cwcnx0dmwhidz36r-cook-cli-0.38.1/bin/cook build web \
    --base-path="$RECIPES_PATH" \
    --base-url="$OUTPUT_BASE_URL" \
    --lang="it-IT" \
    "$OUTPUT_BASE_PATH"
```
It worked as expected

LGTM

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: pinage404 <pinage404@users.noreply.github.com>
