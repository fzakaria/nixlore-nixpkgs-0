From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 21:03:03 +0000
Message-ID: <479368.rc2692041222@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2688273805@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2688273805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2692041222
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +        prefetched="$(nix-prefetch-url --unpack "$url")"
> +        hash="$(nix-hash --type sha256 --to-sri "$prefetched")"
> +        update-source-version --system="$system" --ignore-same-version hytale-launcher "$latestVersion" "$hash"
> +      }
> +
> +      update "x86_64-linux" "$(launcherJq ".download_url.linux.amd64.url")"
> +      update "aarch64-darwin" "$(launcherJq ".download_url.darwin.arm64.url")"
> +    '';

It would be nice if the `sha256` within the json from `launcher.json` would be checked with the hash of the download as well:
```bash
#!/usr/bin/env nix-shell
#!nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/2c3e5ec5df46d3aeee2a1da0bfedd74e21f4bf3a.tar.gz --pure -i bash -p bash curl cacert jq nix

set -euo pipefail

read -r version url hash < <(curl -s https://launcher.hytale.com/version/release/launcher.json | jq -r '[.version, .download_url.linux.amd64.url, .download_url.linux.amd64.sha256] | join(" ")')
echo "      version: ${version}"
echo "expected hash: $(nix hash convert --from base16 --hash-algo sha256 --to sri "${hash}")"
echo "  actual hash: $(nix store prefetch-file --json "${url}" | jq -r ".hash")"

```
As of `2026-01-14T21:01:33Z` this outputs the following for me:
```
      version: 2026.01.14-cabac20
expected hash: sha256-a0v+YD9wdVW6eRbq44G4u14FnSAy93Rbmc75s1RFkrM=
  actual hash: sha256-a0v+YD9wdVW6eRbq44G4u14FnSAy93Rbmc75s1RFkrM=
```
