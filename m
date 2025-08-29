From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: fix tests
Date: Fri, 29 Aug 2025 13:57:21 +0000
Message-ID: <438272.patch.323f05f7d519@nixpkgs.nixlore.dev>
In-Reply-To: <438272@nixpkgs.nixlore.dev>
References: <438272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438272/commits/323f05f7d519ae9c29d9e35e6796ffc0a46339a5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age-plugin-tpm/package.nix | 9 ++++++---
 pkgs/by-name/ai/airsonic/package.nix       | 6 ++++--
 pkgs/by-name/dw/dwl/package.nix            | 2 +-
 3 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index 244fdc44913a..cfa7ada60a95 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -7,6 +7,7 @@
   swtpm,
   openssl,
   age,
+  stdenv,
 }:
 
 buildGoModule rec {
@@ -38,9 +39,11 @@ buildGoModule rec {
     "-w"
   ];
 
-  passthru.tests = {
-    encrypt = callPackage ./tests/encrypt.nix { };
-    decrypt = nixosTests.age-plugin-tpm-decrypt;
+  stdenv = {
+    tests = {
+      encrypt = callPackage ./tests/encrypt.nix { };
+      decrypt = nixosTests.age-plugin-tpm-decrypt;
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/ai/airsonic/package.nix b/pkgs/by-name/ai/airsonic/package.nix
index 7aba07dca92a..6877b9ae23dd 100644
--- a/pkgs/by-name/ai/airsonic/package.nix
+++ b/pkgs/by-name/ai/airsonic/package.nix
@@ -19,8 +19,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp "$src" "$out/webapps/airsonic.war"
   '';
 
-  passthru.tests = {
-    airsonic-starts = nixosTests.airsonic;
+  stdenv = {
+    tests = {
+      airsonic-starts = nixosTests.airsonic;
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
index f5e52b90cbf2..f42603d3e2bf 100644
--- a/pkgs/by-name/dw/dwl/package.nix
+++ b/pkgs/by-name/dw/dwl/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   # required for whitespaces in makeFlags
   __structuredAttrs = true;
 
-  passthru = {
+  stdenv = {
     tests = {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
