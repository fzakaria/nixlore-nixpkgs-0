From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: add update script
Date: Wed, 28 Jan 2026 15:07:51 +0000
Message-ID: <474857.c3811831131@nixpkgs.nixlore.dev>
In-Reply-To: <474857@nixpkgs.nixlore.dev>
References: <474857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474857#issuecomment-3811831131
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cleaner solution might be to use the `common-updater-scripts` to edit the hashes and version. Using those wouldn't require an extra `hashes.nix`. Here is an example I made which does functionally the same, with fewer steps.

```sh
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p bash curl jq common-updater-scripts

set -xe

latestTag=$(curl ${GITHUB_TOKEN:+-u":$GITHUB_TOKEN"} https://api.github.com/repos/streetwriters/notesnook/releases/latest | jq -r ".tag_name")
latestVersion="$(expr "$latestTag" : 'v\(.*\)')"

for i in \
  "x86_64-linux linux_x86_64.AppImage" \
  "aarch64-linux linux_arm64.AppImage" \
  "x86_64-darwin mac_x64.dmg" \
  "aarch64-darwin mac_arm64.dmg"; do
  set -- $i
  hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "https://github.com/streetwriters/notesnook/releases/download/v$latestVersion/notesnook_$2")")
  update-source-version notesnook $latestVersion $hash --system=$1 --ignore-same-version
done
```
