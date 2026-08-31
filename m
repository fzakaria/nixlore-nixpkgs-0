From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptvnator: 0.22.0 -> 0.23.0
Date: Mon, 31 Aug 2026 10:59:11 +0000
Message-ID: <558200.rc3893833041@nixpkgs.nixlore.dev>
In-Reply-To: <558200.rc3893037368@nixpkgs.nixlore.dev>
References: <558200@nixpkgs.nixlore.dev> <558200.rc3893037368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558200#discussion_r3893833041
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -97,17 +89,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -            {"from": "dist/apps/remote-control-web", "to": "remote-control-web", "filter": ["**/*"]},
> -            {"from": "dist/apps/electron-backend", "to": "electron-backend", "filter": ["**/*"]},
> -            {"from": "dist/apps/web", "to": "web", "filter": ["**/*"]},
> -            "!**/*.map"
> -          ]' \
> +        | .afterPack = null
> +        | (["**/*", "!**/*.map"] as $packFilter
> +           | .files = (["package.json"] + (["remote-control-web", "electron-backend", "web"] | map({from: "dist/apps/\(.)", to: ., filter: $packFilter}))))' \

Yeah, true. But I left it as is since it works, and still not too complicated enough. 

Maybe if it keeps getting more complex in the next release, I will add a patch ?
But if you feel adding a patch right now might be better, I am open to that too
