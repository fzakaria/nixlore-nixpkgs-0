From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] godot3: add version test
Date: Tue, 08 Sep 2026 19:40:45 +0000
Message-ID: <561397.patch.f8d27a3abaa9@nixpkgs.nixlore.dev>
In-Reply-To: <561397@nixpkgs.nixlore.dev>
References: <561397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561397/commits/f8d27a3abaa989e6914071dce25332b9f3a05476
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d57054688da331996ffe83d5c56ffc229fa9786c)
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
