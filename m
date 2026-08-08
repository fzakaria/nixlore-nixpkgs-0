From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 21:58:15 +0000
Message-ID: <550592.rc3741755129@nixpkgs.nixlore.dev>
In-Reply-To: <550592.rc3741749297@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.rc3741749297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3741755129
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/karchive/default.nix b/pkgs/kde/frameworks/karchive/default.nix
> @@ -11,5 +14,12 @@ mkKdeDerivation {
>      qttools
>      pkg-config
>    ];
> -  extraBuildInputs = [ xz ];
> +  extraBuildInputs = [
> +    xz
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

Its a required dependency at least on darwin. Not entirely sure why linux never required it
