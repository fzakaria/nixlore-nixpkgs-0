From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Tue, 26 May 2026 16:39:12 +0000
Message-ID: <523841.rc3305371643@nixpkgs.nixlore.dev>
In-Reply-To: <523841.patch.6aee68d36492@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev> <523841.patch.6aee68d36492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#discussion_r3305371643
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
> @@ -48,13 +47,6 @@ buildNpmPackage rec {
>  
>      cp -r ${electron_41.dist} electron-dist

```suggestion

    electron_dist="$(mktemp -d)"
    cp -r ${electron.dist}/. "$electron_dist"
```

seems like this still needs the change
