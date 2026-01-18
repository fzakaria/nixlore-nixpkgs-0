From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 18 Jan 2026 03:37:34 +0000
Message-ID: <479368.rc2702067863@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2702067863
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +        update "x86_64-linux" \
> +          "$(launcherJq '.download_url.linux.amd64.sha256')" \
> +          "$(launcherJq '.download_url.linux.amd64.url')"
> +
> +        update "aarch64-darwin" \
> +          "$(launcherJq '.download_url.darwin.arm64.sha256')" \
> +          "$(launcherJq '.download_url.darwin.arm64.url')"

```suggestion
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
            update-source-version --system="$system" --source-key="unwrapped.src" --ignore-same-version hytale-launcher "$latestVersion" "$hash"
        }

        update "x86_64-linux" "linux" "amd64"
        update "aarch64-darwin" "darwin" "arm64"
```
I have this new suggestion now.

I have tested its correctness by doing the following steps:

1. Apply suggested code changes.
2. Run `git revert 54a1c23c8397975b4600fd04cd8a7e89635ef726 --no-commit` to change the version back to `2026.01.15-cbc56c3` and also reset the hashes.
3. Run `NIX_PATH="nixpkgs=$(pwd)" nix-shell maintainers/scripts/update.nix --argstr package hytale-launcher` and pressed enter for the prompt `Press Enter key to continue...`
4. Run `cat pkgs/by-name/hy/hytale-launcher/package.nix | grep -E "(version|hash)\\s="`.

Then I could see, that the version and hashes are back to the newest version and correct.

The most important changes are:

- To use `--source-key="unwrapped.src"` for update-source-version to find the old hash value to being able to replace it. And since `hytale-launcher` now exposes the unwrapped package it can be referenced like that.
- To use `nix-prefetch` with the `--no-stripRoot` option.

@gepbird Note that I have to run it with `NIX_PATH="nixpkgs=$(pwd)"`, because the `NIX_PATH` on my machine is `nixpkgs=flake:nixpkgs` and `nix-prefetch` does not work with flake paths.
The reason for it being `flake:nixpkgs` on my machine is because I am using a flake and it sets this: https://github.com/NixOS/nixpkgs/blob/72ac591e737060deab2b86d6952babd1f896d7c5/nixos/modules/misc/nixpkgs-flake.nix#L106
