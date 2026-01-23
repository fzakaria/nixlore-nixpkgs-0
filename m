From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove references to the xorg namespace in `pkgs/`
Date: Fri, 23 Jan 2026 16:34:14 +0000
Message-ID: <482814.rc2721972386@nixpkgs.nixlore.dev>
In-Reply-To: <482814.patch.233631a84f93@nixpkgs.nixlore.dev>
References: <482814@nixpkgs.nixlore.dev> <482814.patch.233631a84f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482814#discussion_r2721972386
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
> @@ -60,15 +60,16 @@ stdenv.mkDerivation rec {
> [...]
>  
>    configureFlags = [
>      "--with-ltdl-lib=${libtool.lib}/lib"
>      "--with-ltdl-include=${libtool}/include"
>    ]
> -  ++ optional (xorg == null) "--without-x";
> +  # TODO: this should probably be !withXorg instead of false, however it causes 17k rebuilds
> +  ++ optional false "--without-x";

this shit was the cause of the massive amount of rebuilds
