From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] haskell.packages.ghc914.enummapset: fix tests with containers 0.8
Date: Sun, 17 May 2026 14:03:50 +0000
Message-ID: <521260.patch.179eff555391@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/179eff55539127602731817c997aad69a69b5d75
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-9.14.x.nix       | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 87f893cfef7e..59f99ca79c3e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -164,6 +164,16 @@ with haskellLib;
   # Test suite issues
   #
 
+  # Tests import containers internals which changed in containers-0.8
+  # https://github.com/Mikolaj/enummapset/issues/28
+  enummapset = appendPatches [
+    (pkgs.fetchpatch {
+      name = "enummapset-containers-0.8.patch";
+      url = "https://github.com/Mikolaj/enummapset/commit/601e862fbf93cf03ed297016920fa0c0110a5e4c.patch";
+      hash = "sha256-pxLW78lDB8ieoh0ZnR50NrZNUyTDkMaqzyy3V5PhlBo=";
+    })
+  ] super.enummapset;
+
   # Fails to compile with GHC 9.14 https://github.com/snoyberg/mono-traversable/pull/261
   mono-traversable = dontCheck super.mono-traversable;
   # doctests broke with GHC 9.14, something to do with error messages
