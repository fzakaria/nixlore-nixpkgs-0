From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bencoding: init at 0.2.6, python3Packages.kapowarr: init at 1.2.0-unstable-2026-01-04, nixos/kapowarr: init service
Date: Thu, 08 Jan 2026 17:52:04 +0000
Message-ID: <476994.c3724998211@nixpkgs.nixlore.dev>
In-Reply-To: <476994@nixpkgs.nixlore.dev>
References: <476994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476994#issuecomment-3724998211
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 regarding the `nixpkgs/pkgs/by-name/ka/kapowarr/package.nix` package:

edit: I got a pyproject.toml patch that puts all the files in place in the .whl. I still have to move some other files around in the postInstall phase though.

updated files: 
* https://github.com/JollyDevelopment/nixpkgs/blob/jollydev/kapowarr-init-pkg-and-service-1p2p0-testing/pkgs/by-name/ka/kapowarr/package.nix
* https://github.com/JollyDevelopment/nixpkgs/blob/jollydev/kapowarr-init-pkg-and-service-1p2p0-testing/pkgs/by-name/ka/kapowarr/patch.patch

-----original comment below, but out of date----------

I can get something like this to work: https://github.com/JollyDevelopment/nixpkgs/tree/jollydev/kapowarr-init-pkg-and-service-1p2p0-testing/pkgs/by-name/ka/kapowarr

Since the upstream pyproject.toml seems to mostly be used for dev testing, and its not a package that gets uploaded to pypy as a .whl the .toml doesn't seem to  have whatever in the .whl that `pypaBuildPhase` is looking for?

If I omit the installPhase where I move the files into $out I end up with:
```
$ ll result/lib/python3.13/site-packages/kapowarr-1.2.0.dist-info/
total 20
dr-xr-xr-x 2 root root 4096 Dec 31  1969 licenses
-r--r--r-- 1 root root 2284 Dec 31  1969 METADATA
-r--r--r-- 1 root root  400 Dec 31  1969 RECORD
-r--r--r-- 1 root root    1 Dec 31  1969 top_level.txt
-r--r--r-- 1 root root   97 Dec 31  1969 WHEEL
```
But no /bin/kapowarr.py or backend/frontend folder.

Is it ok to keep the installPhase part, or do I need to try to figure out what to patch into the .toml to move the Kapowarr.py and the folders into the .whl?
