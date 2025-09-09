From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 04:40:14 +0000
Message-ID: <440963.c3268845596@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3268845596
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> does it not work with nixpkgs' 10.5? we build and run continuwuity with rocksdb 10.5.1 (as indicated by both our used nixpkgs commit and the dependencies according to `nix-tree`). here is an excerpt from our build derivation (beware, crate2nix):

You may be using the a later revision than rc7, I think, because rc7 does not build without this exact version. You can see the dependency referenced [here](https://forgejo.ellis.link/continuwuation/continuwuity/src/commit/00c7e220bbefaca35b44d64ec0af4d3d146a0fbd/Cargo.lock#L4130).

> 
> > And you have the option to not use jemalloc in the module! You can override the package in the module to be `matrix.continuwuity.override { enableJemalloc = true; }` and it should beuild without jemalloc.
> 
> this one re-read your new version and is slightly confused by this. you seem to be enabling the jemalloc features in both rocksdb and continuwuity when that is set, but you are also preloading jemalloc
> 
> in this one's experience, building with jemalloc _and_ preloading jemalloc also causes a segfault, although not immediately, but rather once the db is actually used. additionally, it doesn't seem useful? since you are building with jemalloc and immediately replacing it with the preloaded one.

Whenever I have tried to build it with jemalloc and run it without preloading jemalloc, it segfaults. The logs are here: https://paste.go7box.xyz/jPy770TSOii.log. If you can point me towards the right thing to do, then I am all ears. :)
