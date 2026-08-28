From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] godot3: add version test
Date: Fri, 28 Aug 2026 16:00:56 +0000
Message-ID: <557441.patch.d57054688da3@nixpkgs.nixlore.dev>
In-Reply-To: <557441@nixpkgs.nixlore.dev>
References: <557441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557441/commits/d57054688da331996ffe83d5c56ffc229fa9786c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/3/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index 7928cb6ee011..aa72be732963 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -22,6 +22,7 @@
   openssl,
   pkg-config,
   scons,
+  testers,
   udev,
   yasm,
   zlib,
@@ -171,11 +172,17 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "(3\\..*)-stable"
-    ];
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "(3\\..*)-stable"
+      ];
+    };
   };
 
   meta = {
