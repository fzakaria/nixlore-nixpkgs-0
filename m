From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: fix build on darwin
Date: Sun, 09 Nov 2025 04:02:48 +0000
Message-ID: <458593.rc2507591446@nixpkgs.nixlore.dev>
In-Reply-To: <458593.rc2506376154@nixpkgs.nixlore.dev>
References: <458593@nixpkgs.nixlore.dev> <458593.rc2506376154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458593#discussion_r2507591446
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

Yeah, they are linking the executable, not the directory.
