From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bulk replace `http://` with `https://`
Date: Thu, 05 Mar 2026 14:40:46 +0000
Message-ID: <496560.c4005546707@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560#issuecomment-4005546707
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to verify these commits using a second mechanism (replacing the sha256 hashes with blanks, and making sure it still downloads), just as a double-check of the `--rebuild` method.

Here's the script I'm using to verify (it's finding false positives, apparently the `--rebuild` method is not as reliable as I thought)
```bash
#! /usr/bin/env bash

set -e

trap exit SIGINT

while read -r line; do
    attrPath=$(echo "$line" | jq -r '.attrPath | join(".")')
    position=$(echo "$line" | jq -r .extraValue.position)
    position=${position%:*}
    position=${position#/nix/store/*-source/}
    echo >&2
    echo "PROCESSING $attrPath in $position" >&2
    parent=$(dirname "$position")
    if ! grep -qr "url = \"https" "$parent"; then
        continue
    fi
    for f in $(find "$parent" -type f); do
        sed -i 's/sha256 = ".*"/sha256 = ""/g' "$f"
        sed -i 's/hash = ".*"/hash = ""/g' "$f"
    done
    if ! git diff --exit-code >&2; then
        if ! nix build .#${attrPath}.src |& grep -q "mismatch"; then
            echo "${attrPath}"
        fi
        git stash > /dev/null
    fi
done < only-http.txt

```
