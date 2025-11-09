From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: fix build on darwin
Date: Sun, 09 Nov 2025 04:11:22 +0000
Message-ID: <458593.rc2507593567@nixpkgs.nixlore.dev>
In-Reply-To: <458593.rc2506376154@nixpkgs.nixlore.dev>
References: <458593@nixpkgs.nixlore.dev> <458593.rc2506376154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458593#discussion_r2507593567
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

Ah, I see -- so if there were multiple executables in that directory it could be a problem. Is that the concern?

Happy to make that change.
