From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Mon, 25 May 2026 11:50:21 +0000
Message-ID: <523841.rc3297967573@nixpkgs.nixlore.dev>
In-Reply-To: <523841.rc3295848944@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev> <523841.rc3295848944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#discussion_r3297967573
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -67,17 +66,12 @@ buildNpmPackage (finalAttrs: {
>  
>      cp -r ${electron.dist} electron-dist
>      chmod -R u+w electron-dist

It's intentional: I didn't want to change the packages to use the 3-line solution, when the electron-dist was not accidentally being included. Later, in a bigger treewide, I'll probably change it everywhere. I just wanted to know for how many packages this was actually an issue, and fix them for now.
