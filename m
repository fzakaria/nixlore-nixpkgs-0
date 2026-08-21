From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] faac: modernize
Date: Fri, 21 Aug 2026 15:19:50 +0000
Message-ID: <555094.patch.46965746438f@nixpkgs.nixlore.dev>
In-Reply-To: <555094@nixpkgs.nixlore.dev>
References: <555094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555094/commits/46965746438f371ffa658300cd223607f0dbce91
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable structureAttrs/strictDeps/separateDebugInfo and use mesonBool.
---
 pkgs/by-name/fa/faac/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/faac/package.nix b/pkgs/by-name/fa/faac/package.nix
index 5089c491f0a4..3258ad5d56b6 100644
--- a/pkgs/by-name/fa/faac/package.nix
+++ b/pkgs/by-name/fa/faac/package.nix
@@ -18,17 +18,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+t8NNPaNlGXeDylEeBupOe5fbI1BD7JKDzdCRxRu52c=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [
     meson
     ninja
   ];
 
   mesonFlags = [
-    "-Db_lto=false" # plugin needed to handle lto object
+    (lib.mesonBool "b_lto" false) # plugin needed to handle lto object
   ];
 
-  enableParallelBuilding = true;
-
   passthru = {
     updateScript = nix-update-script { };
   };
