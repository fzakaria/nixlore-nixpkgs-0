From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Thu, 13 Nov 2025 03:59:19 +0000
Message-ID: <460892.rc2521261520@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2520967191@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2520967191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2521261520
X-GitHub-Login: pyrox0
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

Why should it be? Shouldn't this be considered an implementation detail of yt-dlp? I would understand if it was intended to be used by other packages but since this is clearly internal-only, I wouldn't want this to be in the package set. Maybe others disagree but I don't think internal details need to be part of a public API(like the python3Packages set)
