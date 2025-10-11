From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gfold: set updateScript
Date: Sat, 11 Oct 2025 17:14:36 +0000
Message-ID: <451062.patch.845e2862d59d@nixpkgs.nixlore.dev>
In-Reply-To: <451062@nixpkgs.nixlore.dev>
References: <451062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451062/commits/845e2862d59dea7e8f222ea16fc3441621ad2fe6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfold/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gf/gfold/package.nix b/pkgs/by-name/gf/gfold/package.nix
index d3dec2fd824e..638214c3443b 100644
--- a/pkgs/by-name/gf/gfold/package.nix
+++ b/pkgs/by-name/gf/gfold/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   testers,
   mold,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,10 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ mold ];
 
-  passthru.tests.version = testers.testVersion {
-    package = gfold;
-    command = "gfold --version";
-    inherit (finalAttrs) version;
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests.version = testers.testVersion {
+      package = gfold;
+      command = "gfold --version";
+      inherit (finalAttrs) version;
+    };
   };
 
   meta = {
