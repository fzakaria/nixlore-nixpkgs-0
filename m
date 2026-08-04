From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renovate: 43.214.1 -> 44.13.1
Date: Tue, 04 Aug 2026 07:47:56 +0000
Message-ID: <549005.rc3710443444@nixpkgs.nixlore.dev>
In-Reply-To: <549005.patch.b389616989c0@nixpkgs.nixlore.dev>
References: <549005@nixpkgs.nixlore.dev> <549005.patch.b389616989c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549005#discussion_r3710443444
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
> @@ -61,10 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # relax nodejs version
>      yq '.engines.node = "${nodejs.version}"' -i package.json
> -
> -    pnpm build
> -    find -name 'node_modules' -type d -exec rm -rf {} \; || true
> -    pnpm install --offline --prod --ignore-scripts

This is required to not bloat up the output with a bunch of development tools.
We either need to still do this or find a way to make `pnpm prune` work.
I think we could also replace the building of re2 below with `pnpm rebuild`

I just gave it a try but couldn't figure out how to make it work, since it seems like renovate now needs the built re2 at compile time, which wasn't the case before, so maybe we need to build it twice.
