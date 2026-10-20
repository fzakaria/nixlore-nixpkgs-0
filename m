From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] audiobookshelf: clean up and modernization
Date: Tue, 20 Oct 2026 05:49:02 +0000
Message-ID: <575784.rc4321859722@nixpkgs.nixlore.dev>
In-Reply-To: <575784.rc4318309535@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev> <575784.rc4318309535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784#discussion_r4321859722
X-GitHub-Login: connor-grady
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

Good catch! Fixed that and also quoted `$out` in the client too.
