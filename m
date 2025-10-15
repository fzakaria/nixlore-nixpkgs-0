From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/73] haskellPackages.streaming-commons: fix build on windows
Date: Wed, 15 Oct 2025 13:11:29 +0000
Message-ID: <452254.patch.34db4e48b710@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254/commits/34db4e48b710c5e388cce26801274f434d4a0204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-windows.nix            | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
index aeb73a95649c..bef866162481 100644
--- a/pkgs/development/haskell-modules/configuration-windows.nix
+++ b/pkgs/development/haskell-modules/configuration-windows.nix
@@ -1,7 +1,7 @@
 { pkgs, haskellLib }:
 
 let
-  inherit (pkgs) lib;
+  inherit (pkgs) fetchpatch lib;
 in
 
 with haskellLib;
@@ -13,4 +13,11 @@ with haskellLib;
       addBuildDepends [ self.temporary ] super.network
     else
       super.network;
+
+  # https://github.com/fpco/streaming-commons/pull/84
+  streaming-commons = appendPatch (fetchpatch {
+    name = "fix-headers-case.patch";
+    url = "https://github.com/fpco/streaming-commons/commit/6da611f63e9e862523ce6ee53262ddbc9681ae24.patch";
+    sha256 = "sha256-giEQqXZfoiAvtCFohdgOoYna2Tnu5aSYAOUH8YVldi0=";
+  }) super.streaming-commons;
 })
