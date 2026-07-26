From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: install webui to webui.zip instead of webui.tar.gz
Date: Sun, 26 Jul 2026 08:16:15 +0000
Message-ID: <545282.rc3652077692@nixpkgs.nixlore.dev>
In-Reply-To: <545282.rc3651405470@nixpkgs.nixlore.dev>
References: <545282@nixpkgs.nixlore.dev> <545282.rc3651405470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545282#discussion_r3652077692
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/webui.nix b/pkgs/by-name/st/stalwart_0_16/webui.nix
> @@ -42,7 +42,9 @@ buildNpmPackage (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>      mkdir -p $out
> -    tar -czvf $out/webui.tar.gz dist
> +    cd dist
> +    zip -r $out/webui.zip *
> +    cd ..

Why are you even debating this? It is just cd in and cd back, specific way it is done literally doesn't matter, no need to overthink it... You know how ridiculous it looks?
That is to say, this doesn't need any change.
