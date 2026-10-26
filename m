From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Mon, 26 Oct 2026 15:17:18 +0000
Message-ID: <495715.rc4378975584@nixpkgs.nixlore.dev>
In-Reply-To: <495715.patch.8e3dce14145c@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.patch.8e3dce14145c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r4378975584
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ub/ubuntu-classic/package.nix b/pkgs/by-name/ub/ubuntu-classic/package.nix
> @@ -15,12 +16,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    runHook preInstall
> +  nativeBuildInputs = [ installFonts ];
>  
> -    install -m444 -Dt $out/share/fonts/truetype/ubuntu *.ttf
> -
> -    runHook postInstall
> +  preInstall = ''
> +    rm -r sources

This too needs to be explained.
