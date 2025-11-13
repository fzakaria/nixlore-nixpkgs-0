From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Thu, 13 Nov 2025 07:38:50 +0000
Message-ID: <460892.rc2522043080@nixpkgs.nixlore.dev>
In-Reply-To: <460892.rc2520967191@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev> <460892.rc2520967191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#discussion_r2522043080
X-GitHub-Login: Mynacol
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

FWIW the upstream project more or less also [recommends](https://github.com/yt-dlp/yt-dlp/issues/15012) packaging yt-dlp-ejs as separate python package.

> If yt-dlp is packaged as a Python package in your repository, yt-dlp-ejs would ideally be packaged separately

But also (as already noted), yt-dlp and yt-dlp-ejs have to be updated at the same time

> Each version of yt-dlp will be pinned to a specific version of yt-dlp-ejs and yt-dlp will reject any other yt-dlp-ejs version. Refer to yt-dlp's [pyproject.toml](https://github.com/yt-dlp/yt-dlp/blob/2025.11.12/pyproject.toml#L59) for the pinned version
