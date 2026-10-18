From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lz4: add versionCheckHook
Date: Sun, 18 Oct 2026 16:50:51 +0000
Message-ID: <575660.patch.f46b09526882@nixpkgs.nixlore.dev>
In-Reply-To: <575660@nixpkgs.nixlore.dev>
References: <575660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575660/commits/f46b095268828e746f31854fd2597bf32df448f2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lz4/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/lz/lz4/package.nix b/pkgs/by-name/lz/lz4/package.nix
index 6daf53ef04de..cd80e9302417 100644
--- a/pkgs/by-name/lz/lz4/package.nix
+++ b/pkgs/by-name/lz/lz4/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  versionCheckHook,
   testers,
 }:
 
@@ -21,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   strictDeps = true;
 
   outputs = [
@@ -36,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Tests take a very long time, and use Make, which rebuilds
   # the code which we build with CMake instead of re-using it.
   doCheck = false;
+  doInstallCheck = true;
 
   passthru.tests = {
     version = testers.testVersion {
