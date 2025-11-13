From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Thu, 13 Nov 2025 04:54:09 +0000
Message-ID: <460892.rc2521455660@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2520967191@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2520967191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2521455660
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

At least it would make sense to use `callPackage` with a separate file.
Also,
```suggestion
  yt-dlp-ejs = python3Packages.buildPythonPackage rec {
```
