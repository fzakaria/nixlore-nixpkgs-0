From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cargo-tauri: add version test
Date: Sat, 23 Aug 2025 07:09:56 +0000
Message-ID: <436099.patch.5001cee75cf9@nixpkgs.nixlore.dev>
In-Reply-To: <436099@nixpkgs.nixlore.dev>
References: <436099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436099/commits/5001cee75cf9d24bf49ad953c6dd105058ebb075
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca436e95e26d97efd31bcf748767d291d1bdaf69)
---
 pkgs/by-name/ca/cargo-tauri/package.nix   | 2 ++
 pkgs/by-name/ca/cargo-tauri_1/package.nix | 5 ++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index bf466fd86d9c..befe5011f2dc 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   nix-update-script,
   pkg-config,
+  testers,
   xz,
   zstd,
 }:
@@ -51,6 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     tests = {
       hook = callPackage ./test-app.nix { cargo-tauri = finalAttrs.finalPackage; };
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
     };
 
     updateScript = nix-update-script {
diff --git a/pkgs/by-name/ca/cargo-tauri_1/package.nix b/pkgs/by-name/ca/cargo-tauri_1/package.nix
index 03ba763bb62d..9c82a73ca686 100644
--- a/pkgs/by-name/ca/cargo-tauri_1/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri_1/package.nix
@@ -47,7 +47,10 @@ cargo-tauri.overrideAttrs (
       webkitgtk_4_0
     ];
 
-    passthru = { inherit (oldAttrs.passthru) hook; };
+    passthru = {
+      inherit (oldAttrs.passthru) hook;
+      tests = { inherit (oldAttrs.passthru.tests) version; };
+    };
 
     meta = {
       inherit (oldAttrs.meta)
