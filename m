From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bulk replace `http://` with `https://`
Date: Fri, 06 Mar 2026 12:47:55 +0000
Message-ID: <496560.c4011562790@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560#issuecomment-4011562790
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In parallel I'm also doing a check where I just `curl $(nix eval)` the URLs.
```bash
#! /usr/bin/env bash

set -e

trap exit SIGINT

curl=(
    curl
    --location
    --max-redirs 20
    --retry 3
    --retry-all-errors
    --continue-at -
    --disable-epsv
    --cookie-jar cookies
)

while read -r line; do
    attrPath=$(echo "$line" | jq -r '.attrPath | join(".")')
    position=$(echo "$line" | jq -r .extraValue.position)
    position=${position%:*}
    position=${position#/nix/store/*-source/}
    echo >&2
    echo "PROCESSING $attrPath in $position" >&2
    parent=$(dirname "$position")
    if ! nix eval .#${attrPath}.src.url | grep -q "https"; then
        continue
    fi
    if ! curl $(nix eval .#${attrPath}.src.url | sed 's/"//g') >/dev/null; then
        echo "${attrPath}"
    fi
done < only-http.txt
```
