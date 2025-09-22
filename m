From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: use correct output on Darwin
Date: Mon, 22 Sep 2025 12:52:08 +0000
Message-ID: <445097.c3318819930@nixpkgs.nixlore.dev>
In-Reply-To: <445097@nixpkgs.nixlore.dev>
References: <445097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445097#issuecomment-3318819930
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cabal2nix/cabal2nix-unstable diverge a bit since only the latter is intended to be used as a tool from haskellPackages. For cabal2nix, we have the wrapper derivation pkgs.cabal2nix.

However, the difference is actually not so big anymore since we removed the wrapper from cabal2nix-unstable in 7dfed14799c10b7694b7fb0b372b29a6b4576357. We could probably also just slap `enableSeparateBinOutput` onto `cabal2nix` since library consumers can do without the binaries…
