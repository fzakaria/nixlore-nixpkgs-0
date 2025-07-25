From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic
Date: Fri, 25 Jul 2025 23:25:51 +0000
Message-ID: <426410.c3120666361@nixpkgs.nixlore.dev>
In-Reply-To: <426410@nixpkgs.nixlore.dev>
References: <426410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426410#issuecomment-3120666361
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this issue, and it looks like abd52dd8723a8b0293d25603769205cefeacab50 is the commit that made `pkgsStatic.nixVersions.nix_2_28` fail to produce a `man` output. That being said, if you try to build `pkgsStatic.nixVersions.nix_2_28` using that commit, then one of `pkgsStatic.nixVersions.nix_2_28`’s dependencies will fail to build. I was able to work around the fact that a dependency fails to build by using an overlay like so:
```nix
# This file is dedicated to the public domain using 🅭🄍1.0:
# <https://creativecommons.org/publicdomain/zero/1.0>.
let
  nixosUnstableCommit = "fc02ee70efb805d3b2865908a13ddd4474557ecf";
  nixosUnstableTarball = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${nixosUnstableCommit}.tar.gz";
    sha256 = "0ny3wzyzaz25s9wci5hmgj2ai3495jp6mx0q3wqgz66gd9br1q4b";
  };
  unstablePkgs = (import nixosUnstableTarball { }).pkgsStatic;
  overlay = self: super: {
    inherit (unstablePkgs) libblake3;
  };

  firstBadCommit = "abd52dd8723a8b0293d25603769205cefeacab50";
  mainNixpkgsTarball = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${firstBadCommit}.tar.gz";
    sha256 = "1bbkssqnl5rfirzy6wcvmaqv6ryl9wg457g6ax98kvck6dgybs2c";
  };
  mainPkgs =
    (import mainNixpkgsTarball {
      # Without this overlay, one of the dependencies of
      # mainPkgs.nixVersions.nix_2_28 would fail to build.
      overlays = [ overlay ];
    }).pkgsStatic;
in
mainPkgs.nixVersions.nix_2_28
```
