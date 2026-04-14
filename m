From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud33Packages.apps.recognize: init at 11.0.1
Date: Tue, 14 Apr 2026 13:22:04 +0000
Message-ID: <507337.r4106214894@nixpkgs.nixlore.dev>
In-Reply-To: <507337@nixpkgs.nixlore.dev>
References: <507337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507337#pullrequestreview-4106214894
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, did not test it tho.

Btw, I have a script to make this block, but I don't know how to get the autoupdate bot to do it (and I also did not spend time looking it up)
```sh
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p nixfmt
if [ $# -eq "0" ]; then
    (
        echo "{"
        for ncVersion in {32,33}; do
            version=$(curl --silent "https://apps.nextcloud.com/api/v1/platform/${ncVersion}.0.0/apps.json" | jq -r '.[] | select(.id == "recognize") | .releases | map(select(.isNightly == false))[0].version')
            cat <<HERE
"${ncVersion}" = {
$($0 $version)
};
HERE
        done
        echo "}"
    ) | nixfmt
else
    version="${1?Give version!}"

    appHash=$(nix-prefetch-url --type sha256 "https://github.com/nextcloud/recognize/releases/download/v${version}/recognize-${version}.tar.gz" | xargs nix hash convert --hash-algo sha256 --to sri)
    modelHash=$(nix-prefetch-url --type sha256 "https://github.com/nextcloud/recognize/archive/refs/tags/v${version}.tar.gz" | xargs nix hash convert --hash-algo sha256 --to sri)

    cat <<HERE
version = "${version}";
appHash = "${appHash}";
modelHash = "${modelHash}";
HERE
fi
```

Reviewed-by: beardhatcode <beardhatcode@users.noreply.github.com>
