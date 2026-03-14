From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-3.12.13-doc
Date: Sat, 14 Mar 2026 06:19:25 +0000
Message-ID: <499166.c4059708847@nixpkgs.nixlore.dev>
In-Reply-To: <499166@nixpkgs.nixlore.dev>
References: <499166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499166#issuecomment-4059708847
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue on the latest commit 5d6b69b5ce9a26351f82d622544c5cabbbfe7653. Some thoughts:

1. Based on the error, doclib, which is used by sphinx to parse RST documents, is choking on an enumeration element. Think latex \begin{enumerate}.
2. I responded by going into the source of the documentation and removing all the periods. This worked to some extent, but the error persisted.

I suppose the question is: how has upstream not noticed this? Curiously, when I try to build python3.15-3.15.0a7-doc, python3.14-3.14.3-doc, and python3.13-3.13.3-doc, it works, but when I try to build python3.11-3.11.15-doc, it fails with the same error.

For reference, here is how I'm building this:
```
$ cd /home/usr/git/nixpkgs
$ git checkout master
$ git pull
$ nix repl -I nixpkgs=/home/usr/git/nixpkgs --keep-failed -vvvvvvv
Nix 2.31.2
Type :? for help.
nix-repl> :l <nixpkgs>
Added 26610 variables.
AAAAAASomeThingsFailToEvaluate, AMB-plugins, ArchiSteamFarm, AusweisApp2, CHOWTapeModel, ChowCentaur, ChowKick, ChowPhaser, CoinMP, CuboCore, DisnixWebService, EBTKS, EmptyEpsilon, FIL-plugins, Fabric, HentaiAtHome, LAStools, LASzip, LASzip2, LPCNet
... and 26590 more; view with :ll

nix-repl> :b pkgs.python315Packages.python.doc
<building happens here>
```
