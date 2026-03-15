From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wire-desktop: build from source
Date: Sun, 15 Mar 2026 15:36:49 +0000
Message-ID: <499529.c4063242955@nixpkgs.nixlore.dev>
In-Reply-To: <499529@nixpkgs.nixlore.dev>
References: <499529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499529#issuecomment-4063242955
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also to add, I imagine the automatic updates will be broken with these changes.
We are unexperienced in writing scripts so I don't know if this is best way to do it, but here is a potentially working (tested, works currently) script I made with the help of LLMs.

    script.sh
#!/usr/bin/env nix-shell
    #!nix-shell -i bash -p bash curl jq

    set -euo pipefail
    fname="$(dirname "$0")/package.nix"

    releases=$(curl -sSfL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/wireapp/wire-desktop/releases")

    linux_tag=$(echo "$releases" | jq -r '[.[] | select(.tag_name | startswith("linux/"))] | .[0].tag_name')
    macos_tag=$(echo "$releases" | jq -r '[.[] | select(.tag_name | startswith("macos/"))] | .[0].tag_name')

    if [[ "$linux_tag" == "null" || -z "$linux_tag" ]]; then
        echo "Error: Could not find a linux/ tag in recent releases."
        exit 1
    fi
    if [[ "$macos_tag" == "null" || -z "$macos_tag" ]]; then
        echo "Error: Could not find a macos/ tag in recent releases."
        exit 1
    fi

    linux_version=${linux_tag#linux/}
    macos_version=${macos_tag#macos/}

    linux_needs_update=true
    if grep -q "version = \"$linux_version\"" "$fname"; then
        echo "Current Linux version $linux_version is the latest available"
        linux_needs_update=false
    fi

    macos_needs_update=true
    if grep -q "version = \"$macos_version\"" "$fname"; then
        echo "Current macOS version $macos_version is the latest available"
        macos_needs_update=false
    fi

    if [[ "$linux_needs_update" == false && "$macos_needs_update" == false ]]; then
        exit 0
    fi

    prefetch_github_hash() {
        local tag=$1
        local url="https://github.com/wireapp/wire-desktop/archive/refs/tags/${tag}.tar.gz"
        local store_path
        store_path=$(nix-prefetch-url --unpack "$url")
        nix-hash --type sha256 --to-sri "$store_path"
    }

    if [[ "$linux_needs_update" == true ]]; then
        linux_hash=$(prefetch_github_hash "$linux_tag")
        sed -i -e "/x86_64-linux = rec {/,/};/ { s|version = \".*\";|version = \"$linux_version\";|; s|hash = \".*\";|hash = \"$linux_hash\";|; }" "$fname"
    fi

    if [[ "$macos_needs_update" == true ]]; then
        macos_hash=$(prefetch_github_hash "$macos_tag")
        sed -i -e "/x86_64-darwin = rec {/,/};/ { s|version = \".*\";|version = \"$macos_version\";|; s|hash = \".*\";|hash = \"$macos_hash\";|; }" "$fname"
    fi
