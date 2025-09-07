From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 15:38:31 +0000
Message-ID: <440794.c3263857672@nixpkgs.nixlore.dev>
In-Reply-To: <440794@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#issuecomment-3263857672
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for stealing your branch 😆

`hackage2nix` needs figuring out. I don’t mind if you just run it on the two commits that touch that stuff and force‐push to my branch, though. (Good excuse to avoid ending up accidentally ending up a maintainer for an ecosystem I don’t really use any more…)

I’ve dropped the `ghc924Binary` stuff for now. I was wondering if it might make sense to just use the 9.4.8 source build to bootstrap those versions, though. GHC 9.4.8 is a fixture for now, and if the cross‐compiled bindists thing is done, we’ll presumably be creating our own `ghc948Binary`s, and we’ll want a path from 9.4.8 to all other compiler versions.

I’m not sure if we’d want to package the official 9.4.8 bindists and use those for platforms where we don’t do that, but in general I envision that the bootstrap chain would look like `if lib.meta.availableOn stdenv.buildPlatform bb.packages.ghcXXXBinary then bb.packages.ghcXXXBinary else bb.packages.ghcXXX` for all compilers past 9.4.8 itself. Right now, we can treat `lib.meta.availableOn stdenv.buildPlatform bb.packages.ghc948Binary` as just always `false`, because there is no such binary package yet, and we don’t have to worry about the length of the bootstrap chain much because these compilers aren’t used for much in Nixpkgs anyway.

We can have that discussion on a separate PR to drop the bindist, but does that make sense to you?
