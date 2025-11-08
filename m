From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: fix build on darwin
Date: Sat, 08 Nov 2025 07:58:23 +0000
Message-ID: <458593.rc2506376154@nixpkgs.nixlore.dev>
In-Reply-To: <458593.patch.fe399413e1b2@nixpkgs.nixlore.dev>
References: <458593@nixpkgs.nixlore.dev> <458593.patch.fe399413e1b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458593#discussion_r2506376154
X-GitHub-Login: Aleksanaa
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

I'm not very sure if linking this path instead of the executable will cause any problems when merging paths?
