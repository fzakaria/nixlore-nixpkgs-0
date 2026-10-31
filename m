From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: fix system lib vendor build failures
Date: Sat, 31 Oct 2026 15:40:32 +0000
Message-ID: <581442.patch.bc55a93ea34a@nixpkgs.nixlore.dev>
In-Reply-To: <581442@nixpkgs.nixlore.dev>
References: <581442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581442/commits/bc55a93ea34a1b0d58bd344fa2be833edd3074f7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ea/easytier/package.nix | 11 +++++++++++
 pkgs/by-name/le/leangz/package.nix   |  6 ++++++
 pkgs/by-name/re/redmine/package.nix  |  4 ++++
 3 files changed, 21 insertions(+)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 1f5d67f164df..4f5a0d49039a 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -5,6 +5,10 @@
   fetchpatch2,
   rustPlatform,
   protobuf,
+  pkg-config,
+  aws-lc,
+  zstd,
+  sqlite,
   nixosTests,
   nix-update-script,
   installShellFiles,
@@ -48,6 +52,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
     installShellFiles
     mold
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    zstd
+    sqlite
   ];
 
   buildNoDefaultFeatures = stdenv.hostPlatform.isMips;
diff --git a/pkgs/by-name/le/leangz/package.nix b/pkgs/by-name/le/leangz/package.nix
index 9d278567070f..6d2c60f5497d 100644
--- a/pkgs/by-name/le/leangz/package.nix
+++ b/pkgs/by-name/le/leangz/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+  pkg-config,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leangz";
@@ -20,6 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
diff --git a/pkgs/by-name/re/redmine/package.nix b/pkgs/by-name/re/redmine/package.nix
index 4f8ba60776de..a0d02e9355ff 100644
--- a/pkgs/by-name/re/redmine/package.nix
+++ b/pkgs/by-name/re/redmine/package.nix
@@ -13,6 +13,8 @@
   cargo,
   rustPlatform,
   buildRubyGem,
+  pkg-config,
+  oniguruma,
 }:
 
 let
@@ -48,9 +50,11 @@ let
         nativeBuildInputs = [
           cargo
           rustc
+          pkg-config
           rustPlatform.cargoSetupHook
           rustPlatform.bindgenHook
         ];
+        buildInputs = [ oniguruma ];
         disallowedReferences = [
           rustc.unwrapped
         ];
