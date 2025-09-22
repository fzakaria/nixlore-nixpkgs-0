From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] haskell.packages.ghc902Binary.reflection: make krank ignore closed issues
Date: Mon, 22 Sep 2025 12:32:57 +0000
Message-ID: <445213.patch.a11b0c435e62@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/a11b0c435e62a194f88f96224eaf230c2e2385bb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround is for a GHC bug that has never gotten addressed in GHC 9.0.*.
---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index a204f4d41fb3..96f528c83b69 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -135,8 +135,9 @@ self: super: {
   ghc-lib = doDistribute self.ghc-lib_9_2_8_20230729;
 
   # Test suite sometimes segfaults with GHC 9.0.1 and 9.0.2
-  # https://github.com/ekmett/reflection/issues/51
-  # https://gitlab.haskell.org/ghc/ghc/-/issues/21141
+  # due to a GHC bug that has been fixed for GHC >= 9.2.2
+  # https://github.com/ekmett/reflection/issues/51    krank:ignore-line
+  # https://gitlab.haskell.org/ghc/ghc/-/issues/21141 krank:ignore-line
   reflection = dontCheck super.reflection;
 
   # Disable tests pending resolution of
