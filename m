From: "lebensterben" <lebensterben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxgw-wenkai-screen: add mono version
Date: Thu, 18 Sep 2025 03:36:29 +0000
Message-ID: <443663.rc2357426381@nixpkgs.nixlore.dev>
In-Reply-To: <443663.rc2356948837@nixpkgs.nixlore.dev>
References: <443663@nixpkgs.nixlore.dev> <443663.rc2356948837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443663#discussion_r2357426381
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix b/pkgs/by-name/lx/lxgw-wenkai-screen/package.nix
> @@ -8,16 +8,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +  ];
>  
>    dontUnpack = true;
>  
>    installPhase = ''
>      runHook preInstall
> -    install -Dm644 "$src" "$out/share/fonts/truetype/LXGWWenKaiScreen.ttf"
> +    for ttf in $srcs; do

> Then we are at a higher risk of missing some newly added fonts in updates.

This is exactly why I prefer to hard code font names. I don't like changes from upstream causing unsupervised/unscrutinized change on NixOS's side.
