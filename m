From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 16 Jan 2026 17:49:03 +0000
Message-ID: <479368.rc2699435724@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2688273805@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2688273805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2699435724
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

I suggest the following changes:
```suggestion
    passthru.src = src;
    passthru.updateScript = writeScript "update-hytale-launcher" ''
      #!/usr/bin/env nix-shell
      #!nix-shell --pure -i bash -p bash curl cacert jq nix common-updater-scripts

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

      function prefetch() {
        nix store prefetch-file --json --hash-type sha256 "$@" | jq --raw-output '[.hash, .storePath] | join(" ")'
      }

      function update() {
        local system="$1"
        shift
        read -r url expectedHash < <(parseJson "$@")
        read -r zipHash zipPath < <(prefetch --expected-hash "$expectedHash" "$url")
        read -r hash path < <(prefetch --unpack "file://${zipPath}")
        update-source-version --system="$system" --ignore-same-version hytale-launcher "$latestVersion" "$hash"
      }

      update "x86_64-linux" "linux" "amd64"
      update "aarch64-darwin" "darwin" "arm64"
    '';
```
**Features**

- This checks the hash of the `.zip` file by comparing it with the hash from the json and generates the hash of the unpacked `.zip` file, needed for `fetchzip`.
- This does not download the json twice, but only once to prevent 2 different zip files from being fetched.

**Implementation details**

This create 2 new entries in the nix store per system (so 4 in total). I am not sure if the unpacked entry will have the same path as the one created by `fetchzip` when building the package, since the URL is different (`file://` vs `https://`).

This uses `nix store prefetch-file` instead of `nix-prefetch`, because I ran into some issues with `nix-prefetch`, because running `nix-prefetch fetchzip --url file:///nix/store/cp0j5g91ax3zkgl61jmv651mf460zfvp-plrxgbd5gnv3g9h837wq61cv3alz1313-hytale-launcher-2026.01.16-2e2291a.zip` caused some errors and also some other errors occured with `--keep=NIX_PATH`, because `nix-prefetch` has issues with my `nixpkgs=flake:nixpkgs`.

**Edit:** I noticed that `nix store prefetch-file` makes this code way more readable than `nix-prefetch-url`.
