From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: install webui to webui.zip instead of webui.tar.gz
Date: Sun, 26 Jul 2026 01:37:52 +0000
Message-ID: <545282.rc3651453863@nixpkgs.nixlore.dev>
In-Reply-To: <545282.rc3647494335@nixpkgs.nixlore.dev>
References: <545282@nixpkgs.nixlore.dev> <545282.rc3647494335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545282#discussion_r3651453863
X-GitHub-Login: debtquity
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

seems it’s an unfortunate requirement that `zip` compresses relative to current working directory with no feasible way around it. The `-j` flag would get rid of relative path but also flatten the assets directory.
