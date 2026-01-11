From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 11 Jan 2026 13:56:00 +0000
Message-ID: <474456.rc2679564190@nixpkgs.nixlore.dev>
In-Reply-To: <474456.patch.1d96fe4f4108@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev> <474456.patch.1d96fe4f4108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2679564190
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopro-tool/package.nix b/pkgs/by-name/go/gopro-tool/package.nix
> @@ -5,9 +5,16 @@
> [...]
>    ffmpeg,
>    vlc,
> +  x264,
>    jq,
>  }:
>  
> +let
> +  vlc' = vlc.overrideAttrs (old: {

Outside of the scope of this PR, but we shouldn't really use `overrideAttrs` inside nixpkgs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs.
