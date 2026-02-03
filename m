From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gopro-tool: move overrides to package.nix, modernize
Date: Tue, 03 Feb 2026 02:00:07 +0000
Message-ID: <485675.rc2756804100@nixpkgs.nixlore.dev>
In-Reply-To: <485675.patch.662fd4baf42f@nixpkgs.nixlore.dev>
References: <485675@nixpkgs.nixlore.dev> <485675.patch.662fd4baf42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485675#discussion_r2756804100
X-GitHub-Login: MattSturgeon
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

I think this should be added to the overridable callPackage args, like in your other PRs
