From: "glasgow-haskell-omelette" <glasgow-haskell-omelette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 04:45:40 +0000
Message-ID: <440963.c3268853051@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3268853051
X-GitHub-Login: glasgow-haskell-omelette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may be using the a later revision than rc7, I think, because rc7 does not build without this exact version. You can see the dependency referenced [here](https://forgejo.ellis.link/continuwuation/continuwuity/src/commit/00c7e220bbefaca35b44d64ec0af4d3d146a0fbd/Cargo.lock#L4130).

we are using the main branch, yeah. apologies

> Whenever I have tried to build it with jemalloc and run it without preloading jemalloc, it segfaults. The logs are here: https://paste.go7box.xyz/jPy770TSOii.log. If you can point me towards the right thing to do, then I am all ears. :)

same experience. this one meant removing jemalloc from the build entirely, and *only* preloading, as at best this double-jemalloc situation doesn't do anything, and at worst can cause conflicts between the two jemallocs if the preloaded one doesn't apply cleanly and leaves pieces of the built-in one behind
