From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wstunnel: fix build with system aws-lc
Date: Sun, 08 Nov 2026 02:38:02 +0000
Message-ID: <584800.patch.f3d1926f0966@nixpkgs.nixlore.dev>
In-Reply-To: <584800@nixpkgs.nixlore.dev>
References: <584800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584800/commits/f3d1926f09668343c8ebc64fee59c5164f2fd207
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wstunnel/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
index 4202747c1fb3..1052f8fe8d10 100644
--- a/pkgs/by-name/ws/wstunnel/package.nix
+++ b/pkgs/by-name/ws/wstunnel/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
   rustPlatform,
   nixosTests,
+  pkg-config,
   nix-update-script,
   versionCheckHook,
 }:
@@ -22,7 +24,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--package wstunnel-cli" ];
 
-  nativeBuildInputs = [ versionCheckHook ];
+  nativeBuildInputs = [
+    pkg-config
+    versionCheckHook
+  ];
+  buildInputs = [ aws-lc ];
   doInstallCheck = true;
 
   checkFlags = [
