From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] ghc: 9.8.4 -> 9.10.2
Date: Mon, 28 Jul 2025 23:02:00 +0000
Message-ID: <429212.patch.c4034b8c3cae@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/c4034b8c3cae6693969929709c9f6884d402c20f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 9.10.2 seems to be unaffected by the i686 issue, so we can use 9.10
almost everywhere, c.f. https://gitlab.haskell.org/ghc/ghc/-/issues/25904.

haskellPackages: stackage LTS 23.27 -> LTS 24.2

all-cabal-hashes: 2025-07-07T21:33:55Z -> 2025-07-28T06:22:26Z

Make sure to retain Cabal and Cabal-syntax == 3.14.* which is currently
used by cabal2nix-unstable.
---
 doc/languages-frameworks/haskell.section.md   |     2 +-
 doc/release-notes/rl-2511.section.md          |     2 +
 pkgs/data/misc/hackage/pin.json               |     8 +-
 .../configuration-hackage2nix/main.yaml       |     6 +-
 .../configuration-hackage2nix/stackage.yaml   |   954 +-
 .../haskell-modules/hackage-packages.nix      | 16177 ++++------------
 pkgs/top-level/all-packages.nix               |    27 +-
 pkgs/top-level/release-haskell.nix            |    10 +-
 8 files changed, 4694 insertions(+), 12492 deletions(-)

[nixlore: this patch is 616396 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
diff --git a/pkgs/data/misc/hackage/pin.json b/pkgs/data/misc/hackage/pin.json
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c4034b8c3cae6693969929709c9f6884d402c20f.patch
