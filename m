From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: fix build on darwin
Date: Sun, 09 Nov 2025 00:53:14 +0000
Message-ID: <458593.rc2507391719@nixpkgs.nixlore.dev>
In-Reply-To: <458593.rc2506376154@nixpkgs.nixlore.dev>
References: <458593@nixpkgs.nixlore.dev> <458593.rc2506376154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458593#discussion_r2507391719
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
> @@ -47,6 +47,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications
> +    cp -r Zeal.app $out/Applications
> +    ln -s $out/Applications/Zeal.app/Contents/MacOS $out/bin

Thanks for your review!

I'm not sure I follow -- what do you mean by merging paths? Are you referring to the conflicts where something errors out because two package are referencing / providing the same path?

I tried to follow the example from other packages:
- https://github.com/NixOS/nixpkgs/blob/52f25dd8c856c63f48ab18471da1b290ba69ccdb/pkgs/by-name/ca/caido/package.nix#L117
- https://github.com/NixOS/nixpkgs/blob/52f25dd8c856c63f48ab18471da1b290ba69ccdb/pkgs/by-name/fl/flameshot/package.nix#L85
