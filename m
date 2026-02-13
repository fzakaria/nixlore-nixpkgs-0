From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc: bypass cc-wrapper for assembler
Date: Fri, 13 Feb 2026 16:26:46 +0000
Message-ID: <490055.c3898096424@nixpkgs.nixlore.dev>
In-Reply-To: <490055@nixpkgs.nixlore.dev>
References: <490055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490055#issuecomment-3898096424
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It adds up. This patch saves 2 second of build time for every 100 haskell modules we compile. Or 20 seconds on 1000 haskell modules.

In IHP we have 356 haskell modules. So we save about 7.12 sec when building IHP. Cutting 7 secs with a 10 line change is a good deal to me :)

As the nix `as` is always used by ghc, it also affects development of haskell programs in `nix develop`
