From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: wrap using wrapFirefox
Date: Sat, 14 Mar 2026 20:19:16 +0000
Message-ID: <494646.rc2935779453@nixpkgs.nixlore.dev>
In-Reply-To: <494646.patch.f945716d6f03@nixpkgs.nixlore.dev>
References: <494646@nixpkgs.nixlore.dev> <494646.patch.f945716d6f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494646#discussion_r2935779453
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
> @@ -113,17 +79,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
>      wrapProgram $out/bin/firefoxpwa \
> -      --prefix FFPWA_SYSDATA : "$out/share/firefoxpwa" \
> -      --prefix LD_LIBRARY_PATH : "$libs" \
> -      --suffix-each GTK_PATH : "$gtk_modules"
> +      --prefix FFPWA_SYSDATA : "$out/share/firefoxpwa"
>  
>      wrapProgram $out/bin/firefoxpwa-connector \

I'm not sure if the firefoxpwa-connector needs additional wrapping, since I'm only using ffpwa declaratively with home-manager.
wrapFirefox only wraps the main binary (firefoxpwa)
