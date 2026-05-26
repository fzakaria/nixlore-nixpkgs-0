From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Tue, 26 May 2026 16:38:06 +0000
Message-ID: <523841.rc3305365996@nixpkgs.nixlore.dev>
In-Reply-To: <523841.rc3305324626@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev> <523841.rc3305324626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#discussion_r3305365996
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caprine/package.nix b/pkgs/by-name/ca/caprine/package.nix
> @@ -27,14 +27,15 @@ buildNpmPackage rec {
>    nativeBuildInputs = [ copyDesktopItems ];
>  
>    postBuild = ''
> -    cp -r ${electron.dist} electron-dist
> -    chmod -R u+w electron-dist
> +    electron_dist="$(mktemp -d)"
> +    cp -r ${electron.dist} "$electron_dist"

I find it weird that it even worked on linux... maybe it also searches one directory deep? IDK.
