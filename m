From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] polyml: cleanup and mark cross broken
Date: Thu, 04 Jun 2026 14:42:03 +0000
Message-ID: <527992.patch.2480ca84edb4@nixpkgs.nixlore.dev>
In-Reply-To: <527992@nixpkgs.nixlore.dev>
References: <527992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527992/commits/2480ca84edb49362c87c27d7e70caeef89967b73
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation requires running one of the make build targets, so cross
compilation isn't possible
Also remove old design patterns in favour of newer ones.

(cherry picked from commit 6e36170c0f4d6875795bc52d3d5e7e30c9711646)
---
 pkgs/by-name/po/polyml/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/po/polyml/package.nix b/pkgs/by-name/po/polyml/package.nix
index be8ff324271f..2e0b750e8c1a 100644
--- a/pkgs/by-name/po/polyml/package.nix
+++ b/pkgs/by-name/po/polyml/package.nix
@@ -7,14 +7,17 @@
   libffi,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "polyml";
   version = "5.9.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "polyml";
     repo = "polyml";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-dHP5XNoLcFIqASfZVWu3MtY3B3H66skEl8ohlwTGyyM=";
   };
 
@@ -44,12 +47,6 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  checkPhase = ''
-    runHook preCheck
-    make check
-    runHook postCheck
-  '';
-
   meta = {
     description = "Standard ML compiler and interpreter";
     longDescription = ''
@@ -58,8 +55,11 @@ stdenv.mkDerivation rec {
     homepage = "https://www.polyml.org/";
     license = lib.licenses.lgpl21;
     platforms = with lib.platforms; (linux ++ darwin);
+    # Broken as make target `polyimport.o` requires running code
+    # compiled by the cross-compiler
+    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
     maintainers = with lib.maintainers; [
       kovirobi
     ];
   };
-}
+})
