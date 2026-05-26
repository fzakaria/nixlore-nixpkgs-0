From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Tue, 26 May 2026 17:05:03 +0000
Message-ID: <523841.rc3305517943@nixpkgs.nixlore.dev>
In-Reply-To: <523841.rc3305370097@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev> <523841.rc3305370097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#discussion_r3305517943
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -67,17 +66,12 @@ buildNpmPackage (finalAttrs: {
>  
>      cp -r ${electron.dist} electron-dist

Those packages don't need this new workaround, they just had a leftover workaround.
You can see that the commit messages are different.

At this point I only use the mktemp solution for packages that actually need it.
