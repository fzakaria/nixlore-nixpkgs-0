From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renovate: 43.214.1 -> 44.13.1
Date: Wed, 05 Aug 2026 13:54:43 +0000
Message-ID: <549005.rc3721150663@nixpkgs.nixlore.dev>
In-Reply-To: <549005.rc3710443444@nixpkgs.nixlore.dev>
References: <549005@nixpkgs.nixlore.dev> <549005.rc3710443444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549005#discussion_r3721150663
X-GitHub-Login: bartoostveen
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

With pnpm 11 `pnpm prune` seems to just work, it removes 519 devDependencies. I think I have a clean solution now.
