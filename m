From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yrba: init at 2.4.0
Date: Sat, 09 May 2026 10:37:20 +0000
Message-ID: <518130.c4412319341@nixpkgs.nixlore.dev>
In-Reply-To: <518130@nixpkgs.nixlore.dev>
References: <518130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518130#issuecomment-4412319341
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With that a question then. Is it possible to have secondary package repositories in nixOS? Similar to having multiple apt or yum/dnf repositories on your system, like installing rpmfusion on Fedora for access to additional packages?
> Because I know of two others who would like to set this up on their nixOS servers and me as well, so I wouldn't mind just maintaining a small repository that contains only this application for now.

the magic of Nix is they don't have to have a repository, they can use the same recipe you submitted by calling it with `pkgs.callPackage`. you can store the package recipe in your project's repo (but use `src = ./.;` to point the recipe to itself instead of refetching it over again).

my personal system config has examples of hosting packages: with [local](https://codeberg.org/acidbong/nixos/src/branch/master/pkgs/pyblocks) and [remote](https://codeberg.org/acidbong/nixos/src/branch/master/pkgs/hacksaw) source
