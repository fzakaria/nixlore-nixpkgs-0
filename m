From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Thu, 13 Nov 2025 11:56:42 +0000
Message-ID: <460892.rc2523183700@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2520967191@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2520967191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2523183700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -1,32 +1,90 @@
> [...]
> +  javascriptSupport ? true,
>    rtmpSupport ? true,
>    withAlias ? false, # Provides bin/youtube-dl for backcompat
>    nix-update-script,
>  }:
>  
> +let
> +  yt-dlp-ejs = python3Packages.buildPythonApplication rec {

> FWIW the upstream project more or less also [recommends](https://github.com/yt-dlp/yt-dlp/issues/15012) packaging yt-dlp-ejs as separate python package.

It is a separate python package already in a let in because it is built in a separate derivation.
They just hint you to not combine the build of both into one package. I don't know why anyone would want to do that but oh well.
