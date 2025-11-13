From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Thu, 13 Nov 2025 02:35:53 +0000
Message-ID: <460892.rc2520967191@nixpkgs.nixlore.dev>
In-Reply-To: <460892.patch.9937d9102c46@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.patch.9937d9102c46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2520967191
X-GitHub-Login: dotlambda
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

Why not use a separate package for this, i.e., `python3Packages.yt-dlp-ejs`?
I know we want to update yt-dlp-ejs every time we update yt-dlp but using `let` doesn't make that any easier.
