From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkcd-font: use installFonts hook
Date: Sun, 05 Apr 2026 21:06:42 +0000
Message-ID: <505701.rc3037356534@nixpkgs.nixlore.dev>
In-Reply-To: <505701.rc3037347955@nixpkgs.nixlore.dev>
References: <505701@nixpkgs.nixlore.dev> <505701.rc3037347955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505701#discussion_r3037356534
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xk/xkcd-font/package.nix b/pkgs/by-name/xk/xkcd-font/package.nix
> @@ -15,20 +16,20 @@ stdenvNoCC.mkDerivation {
>      hash = "sha256-1DgSx2L+OpXuPVSXbbl/hcZUyBK9ikPyGWuk6wNzlwc=";
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> +  preInstall = "rm xkcd/build/xkcd.otf";

@antonmosich 
> Previously the output would only contain `xkcd.otf` and `xkcd-script.ttf`, but after this there's an additional `xkcd-Regular.otf`. I can't tell whether that's intended.

@SkohTV 
> Looking at https://github.com/ipython/xkcd-font/issues/31 and https://github.com/KnotUntied/scoop-fonts/issues/1, `xkcd-Regular.otf` seems to be the correct one (and not `xkcd.otf` as it was before)
I removed `xkcd.otf` through `preInstall` then

From the aforementioned issues, it seems that we can't have both `xkcd.otf` and `xkcd-Regular.otf` usable at the same time, `xkcd-Regular.otf` is the one to keep
I don't want `xkcd.otf` to override `xkcd-Regular.otf`, so I delete it
