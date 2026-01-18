From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 18 Jan 2026 02:33:23 +0000
Message-ID: <479368.c3764751560@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3764751560
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update script is still broken by the way:

The update script generates the wrong hash, because

https://github.com/karol-broda/nixpkgs/blob/54a1c23c8397975b4600fd04cd8a7e89635ef726/pkgs/by-name/hy/hytale-launcher/package.nix#L168
```bash
unpackedBase32="$(nix-prefetch-url --unpack "$url" 2>/dev/null)"
```

is used together with:

https://github.com/karol-broda/nixpkgs/blob/54a1c23c8397975b4600fd04cd8a7e89635ef726/pkgs/by-name/hy/hytale-launcher/package.nix#L59
```nix
stripRoot = false;
```

This results into 2 different hashes.

The script in the comment https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3761747538 is using `hash=$(fetchzipFile "$zipPath" --no-stripRoot)`
which should result into
`nix-prefetch --quiet fetchzip --url "file://$zipPath" --derivationArgs --expr "$derivationArgs" --no-stripRoot`

With `nix-prefetch` the option `--no-stripRoot` can be passed which is equivalent to using `stripRoot = false;` in `fetchzip`.
This is then resulting into the same hash.
The `derivationArgs="{ src = builtins.storePath $(echo -n "$file" | jq -Rsa '.'); }"` are just needed allow the already fetched file in the nix store to be accessed by `nix-prefetch`.

So to fix this issue either `stripRoot = false;` must not be set while building, or the update script is using the same setting when calculating the new hash!
