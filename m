From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 12 Jan 2026 22:40:22 +0000
Message-ID: <479368.rc2684142930@nixpkgs.nixlore.dev>
In-Reply-To: <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.patch.c2232b19a969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2684142930
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    mkdir -p "$out/Applications" "$out/bin"
> +    cp -r hytale-launcher.app "$out/Applications/"
> +    makeWrapper "$out/Applications/hytale-launcher.app/Contents/MacOS/hytale-launcher" "$out/bin/hytale-launcher"
> +  ''
> +  + ''
> +    runHook postInstall
> +  '';
> +

By adding an update script it's easier for us to update, either by running `nix-update -u hytale-launcher` or [using nixpkgs tooling](https://github.com/NixOS/nixpkgs/blob/383121c4d816a9e95bdac3beaba1eb46989293dc/pkgs/README.md#how-are-update-scripts-executed) and it also allows [automatic updates](https://github.com/NixOS/nixpkgs/blob/383121c4d816a9e95bdac3beaba1eb46989293dc/pkgs/README.md#automatic-package-updates).

This also requires other changes in my next comments.
If you want to test it, change the version to something else (doesn't have to be valid), change the hashes (replace a character after `sha256-` for example) then run the update script. 
```suggestion
  passthru.updateScript =
    writeScript "update-hytale-launcer" # sh
      ''
        #!/usr/bin/env nix-shell
        #!nix-shell --pure -i bash -p bash curl cacert jq nix common-updater-scripts
        set -euo pipefail
        set -x

        launcherJson=$(curl https://launcher.hytale.com/version/release/launcher.json)
        launcherJq() {
          echo "$launcherJson" | jq --raw-output "$1"
        }

        latestVersion="$(launcherJq '.version')"
        currentVersion="$(NIXPKGS_ALLOW_UNFREE=1 nix eval --impure --raw -f . ${finalAttrs.pname}.version)"
        if [[ "$latestVersion" == "$currentVersion" ]]; then
            echo "package is up-to-date"
            exit 0
        fi

        update() {
          system="$1"
          url="$2"

          prefetched="$(nix-prefetch-url "$url")"
          hash="$(nix-hash --type sha256 --to-sri "$prefetched")"

          update-source-version --system="$system" --ignore-same-version ${finalAttrs.pname} "$latestVersion" "$hash"
        }

        update "x86_64-linux" "$(launcherJq ".download_url.linux.amd64.url")"
        update "aarch64-darwin" "$(launcherJq ".download_url.darwin.arm64.url")"
      '';
      
```
