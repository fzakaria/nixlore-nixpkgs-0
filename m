From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syntax: unbreak on Linux
Date: Fri, 14 Nov 2025 04:52:35 +0000
Message-ID: <461232.rc2525735970@nixpkgs.nixlore.dev>
In-Reply-To: <461232.patch.00c76aafb398@nixpkgs.nixlore.dev>
References: <461232@nixpkgs.nixlore.dev> <461232.patch.00c76aafb398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461232#discussion_r2525735970
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syntax/package.nix b/pkgs/by-name/sy/syntax/package.nix
> @@ -18,6 +18,10 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-jZwbRGGg4tek6Jr+V7/SceJlsbIv7jFWQ+qa+fnChTw=";
>  
> +  postInstall = ''
> +    find $out/lib/node_modules -xtype l -delete

I will set `dontCheckForBrokenSymlinks` here instead of removing broken symlinks

https://github.com/NixOS/nixpkgs/pull/461250#discussion_r2525658329
