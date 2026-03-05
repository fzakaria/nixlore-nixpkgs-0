From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bulk replace `http://` with `https://`
Date: Thu, 05 Mar 2026 13:38:25 +0000
Message-ID: <496560.c4005121730@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560#issuecomment-4005121730
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the script I'm using to regenerate the patch:
```bash
#! /usr/bin/env bash

set -e

trap exit SIGINT

while read -r line; do
    attrPath=$(echo "$line" | jq -r '.attrPath | join(".")')
    echo
    position=$(echo "$line" | jq -r .extraValue.position)
    position=${position%:*}
    position=${position#/nix/store/*-source/}
    echo "PROCESSING $attrPath in $position"
    parent=$(dirname "$position")
    if ! nix build .#${attrPath}.src; then
        continue
    fi
    for f in $(find "$parent" -type f); do
        sed -i 's/url = "http:/url = "https:/g' "$f"
    done
    if ! git diff --exit-code; then
        if nix build .#${attrPath}.src --rebuild; then
            git add "$parent"
            git commit -s -m "$attrPath: use https for sources"
        else
            git stash
        fi
    fi
done < only-http.txt
```
