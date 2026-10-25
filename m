From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pitchfork: add versionCheckHook, updateScript
Date: Sun, 25 Oct 2026 08:55:45 +0000
Message-ID: <578689.patch.8d787b07178c@nixpkgs.nixlore.dev>
In-Reply-To: <578689@nixpkgs.nixlore.dev>
References: <578689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578689/commits/8d787b07178cae91bbc073a904429430f0a7daeb
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/pi/pitchfork/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
index ad96f7ac2486..5debdc9717c8 100644
--- a/pkgs/by-name/pi/pitchfork/package.nix
+++ b/pkgs/by-name/pi/pitchfork/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   fetchPnpmDeps,
+  nix-update-script,
   nodejs,
   pnpm_10,
   pnpmConfigHook,
@@ -9,6 +10,7 @@
   rustPlatform,
   sqlite,
   stdenv,
+  versionCheckHook,
 }:
 
 let
@@ -86,6 +88,11 @@ rustPlatform.buildRustPackage (
 
     doCheck = false;
 
+    doInstallCheck = true;
+    nativeInstallCheckInputs = [ versionCheckHook ];
+
+    passthru.updateScript = nix-update-script { };
+
     meta = {
       homepage = "https://pitchfork.jdx.dev";
       description = "Daemons with DX";
