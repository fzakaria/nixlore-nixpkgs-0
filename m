From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 16 Jan 2026 20:42:49 +0000
Message-ID: <479368.c3761747538@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3761747538
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@swagtop @karol-broda I was looking for a way to improve the update script, such that the URL *is only fetched once* by `curl`.
The issues I mostly had was that the hash of the unpacked zip is different depending on `stripRoot` and also that `nix-prefetch` is run in a sandbox and `file:///` did not work for that, but I found a workaround, by setting the store path as source.
After some attempts I think I found a readable solution that also works with `stripRoot=false;`:
```bash
#!/usr/bin/env nix-shell
#!nix-shell --pure --keep NIX_PATH -i bash -p bash curl cacert jq nix nix-prefetch common-updater-scripts man less

set -euo pipefail

launcherJson=$(curl -s https://launcher.hytale.com/version/release/launcher.json)

function launcherJq() {
  echo "$launcherJson" | jq --raw-output "$@"
}

latestVersion=$(launcherJq '.version')
currentVersion=$(NIXPKGS_ALLOW_UNFREE=1 nix eval --impure --raw -f . hytale-launcher.version)

if [[ $latestVersion == "$currentVersion" ]]; then
  echo "package is up-to-date"
  exit 0
fi

function selectUrlAndHash() {
  local os="$1"
  local arch="$2"
  launcherJq --arg os "$os" --arg arch "$arch" '[.download_url[$os][$arch].url, .download_url[$os][$arch].sha256] | join(" ")'
}

function prefetch() {
  nix store prefetch-file --json --hash-type sha256 "$@" | jq --raw-output '[.hash, .storePath] | join(" ")'
}

function fetchzipFile() {
  local file="$1"
  shift
  # keep a reference to the store path to keep it in the sandbox
  derivationArgs="{ src = builtins.storePath $(echo -n "$file" | jq -Rsa '.'); }"
  nix-prefetch --quiet fetchzip --url "file://$file" --derivationArgs --expr "$derivationArgs" "$@"
}

function update() {
  local system="$1"
  shift
  read -r url expectedHash < <(selectUrlAndHash "$@")
  read -r zipHash zipPath < <(prefetch --expected-hash "$expectedHash" "$url")
  hash=$(fetchzipFile "$zipPath" --no-stripRoot)
  update-source-version --system="$system" --ignore-same-version hytale-launcher "$latestVersion" "$hash"
}

update "x86_64-linux" "linux" "amd64"
update "aarch64-darwin" "darwin" "arm64"
```
What do you think?
