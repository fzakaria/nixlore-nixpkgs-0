From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity: 1.11.3 -> 1.11.5
Date: Sun, 23 Nov 2025 15:38:41 +0000
Message-ID: <464198.c3568087968@nixpkgs.nixlore.dev>
In-Reply-To: <464198@nixpkgs.nixlore.dev>
References: <464198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464198#issuecomment-3568087968
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I am still not convinced to reason why javascript would be better than shellscript here.

Here's my simple approach for this api endpoint:
```sh
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl jq
# shellcheck shell=bash

set -euo pipefail

API="https://antigravity-auto-updater-974169037036.us-central1.run.app/api/update"

for pair in \
  x86_64-linux:linux-x64 \
  aarch64-linux:linux-arm64 \
  x86_64-darwin:darwin \
  aarch64-darwin:darwin-arm64
do
  IFS=: read -r sys target <<< "$pair"
  echo "Fetching $sys..." >&2
  curl -fsSL "$API/$target/stable/latest" | jq --arg s "$sys" '. + {nix: $s}'
done | \
  jq -s '
    {
      version: (.[0].url | scan("stable/([0-9.]+)")[0]),
      vscodeVersion: .[0].productVersion,
      sources: (map({
        key: .nix,
        value: { url, sha256: .sha256hash }
      }) | from_entries)
    }
  ' > "$(dirname "${BASH_SOURCE[0]}")/sources.json"

echo "Update complete" >&2
```
