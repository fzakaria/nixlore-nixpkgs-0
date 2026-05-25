From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Mon, 25 May 2026 02:54:38 +0000
Message-ID: <523841.rc3295848944@nixpkgs.nixlore.dev>
In-Reply-To: <523841.patch.b038c3cd5bac@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev> <523841.patch.b038c3cd5bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#discussion_r3295848944
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -67,17 +66,12 @@ buildNpmPackage (finalAttrs: {
>  
>      cp -r ${electron.dist} electron-dist
>      chmod -R u+w electron-dist

Other packages set `electron_dist="$(mktemp -d)"` in this PR, but ShogiHome does not. Is this intentional?

```suggestion

   electron_dist="$(mktemp -d)"
   cp -r ${electron.dist} electron-dist
   chmod -R u+w electron-dist
```
