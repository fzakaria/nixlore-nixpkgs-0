From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] audiobookshelf: clean up and modernization
Date: Mon, 19 Oct 2026 20:07:10 +0000
Message-ID: <575784.rc4318309535@nixpkgs.nixlore.dev>
In-Reply-To: <575784.patch.42f780861cc4@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev> <575784.patch.42f780861cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784#discussion_r4318309535
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
> @@ -40,48 +26,80 @@ buildNpmPackage (finalAttrs: {
> [...]
> +    packageOut="$out/lib/node_modules/$(jq --raw-output '.name' package.json)"
>  
> -    echo '${wrapper}' > $out/bin/audiobookshelf
> -    echo "  exec ${finalAttrs.nodejs}/bin/node $out/opt/index.js" >> $out/bin/audiobookshelf
> +    mkdir -p $packageOut/{client,dist-server}
> +    cp -r dist-server/{index.js,package.json,server} $packageOut/dist-server/
> +    cp -r node_modules package.json $packageOut/
> +    cp -r ${finalAttrs.passthru.client} $packageOut/client/dist

Minor Shellcheck Cleanup

```suggestion
    mkdir -p "$packageOut"/{client,dist-server}
    cp -r dist-server/{index.js,package.json,server} "$packageOut"/dist-server/
    cp -r node_modules package.json "$packageOut"/
    cp -r ${finalAttrs.passthru.client} "$packageOut"/client/dist
```
