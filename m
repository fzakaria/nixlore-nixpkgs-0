From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] heroic{,-unwrapped}: 2.18.1 -> 2.19.1, adopt
Date: Mon, 26 Jan 2026 20:26:22 +0000
Message-ID: <484137.rc2729131646@nixpkgs.nixlore.dev>
In-Reply-To: <484137.patch.8bd429fe3f42@nixpkgs.nixlore.dev>
References: <484137@nixpkgs.nixlore.dev> <484137.patch.8bd429fe3f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484137#discussion_r2729131646
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -78,9 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      pnpm --offline electron-vite build
>      pnpm --offline electron-builder \
> -      --linux \
>        --dir \
> -      -c.asarUnpack="**/*.node" \

This line was messing up quite a lot of things: upstream already specifies `asarUnpack` and this overrode it entirely, instead of appending to the list of things to unpack.
Currently, there is no .node file to be unpacked, but in the future if we ever need to unpack them again, we'll need to append instead of override.
