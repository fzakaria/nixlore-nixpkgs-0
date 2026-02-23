From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] haskellPackages.{comonad-coaction,io-sim}: tests don't like QC 2.15
Date: Mon, 23 Feb 2026 22:20:54 +0000
Message-ID: <493468.patch.19477313d9f7@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/19477313d9f751f15b8fe341241670addf5d6f9a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slowly, but surely people are starting to use features introduced in
later QuickCheck versions (we are 3 behind now!).
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 04958748a42d..a4bd44c06872 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -403,6 +403,14 @@ with haskellLib;
   # https://github.com/raehik/binrep/issues/14
   binrep = warnAfterVersion "1.1.0" (doJailbreak super.binrep);
 
+  # Does not support QuickCheck == 2.15.*
+  # https://codeberg.org/noiioiu/comonad-coactions/issues/1
+  comonad-coactions = dontCheck super.comonad-coactions;
+
+  # Needs QuickCheck >= 2.16
+  # https://github.com/input-output-hk/io-sim/issues/248
+  io-sim = dontCheck super.io-sim;
+
   # 2024-06-23: Hourglass is archived and had its last commit 6 years ago.
   # Patch is needed to add support for time 1.10, which is only used in the tests
   # https://github.com/vincenthz/hs-hourglass/pull/56
