From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 16 Jan 2026 19:45:30 +0000
Message-ID: <479368.rc2699761587@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2688273805@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2688273805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2699761587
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

My version does not work, because of `stripRoot = false;`.
I managed to get this version to work:
```nix
set -euo pipefail

launcherJson=$(curl -s https://launcher.hytale.com/version/release/launcher.json)
latestVersion=$(echo "$launcherJson" | jq --raw-output '.version')
currentVersion=$(NIXPKGS_ALLOW_UNFREE=1 nix eval --impure --raw -f . hytale-launcher.version)

if [[ $latestVersion == "$currentVersion" ]]; then
  echo "package is up-to-date"
  exit 0
fi

function parseJson() {
  local os="$1"
  local arch="$2"
  echo $launcherJson | jq --arg os "$os" --arg arch "$arch" --raw-output '[.download_url[$os][$arch].url, .download_url[$os][$arch].sha256] | join(" ")'
}

function update() {
  local system="$1"
  shift
  read -r url expectedHash < <(parseJson "$@")
  local postFetch="
    # note that fetchzip uses outputHashMode=\"recursive\" whereas fetchurl uses outputHashMode=\"flat\"
    # check that the hash code of the original zip file (\$renamed) has the same hash as the \`launcher.json\`
    (set -euo pipefail; sha256sum -c <(echo \"${expectedHash}  \$renamed\"))
  "
  hash=$(nix-prefetch fetchzip --url $url --no-stripRoot --postFetch "$postFetch")
  update-source-version --system="$system" --ignore-same-version hytale-launcher "$latestVersion" "$hash"
}

update "x86_64-linux" "linux" "amd64"
update "aarch64-darwin" "darwin" "arm64"

```
