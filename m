From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcom: add update script
Date: Thu, 26 Nov 2026 18:25:18 +0000
Message-ID: <593752.patch.567978c7e9bd@nixpkgs.nixlore.dev>
In-Reply-To: <593752@nixpkgs.nixlore.dev>
References: <593752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593752/commits/567978c7e9bddc3d9fa51d1bd323703c2708367c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 785e697873806885e61f5c844f2802fbb8fbe76b)
---
 pkgs/by-name/al/alcom/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index d7630883f82b..ec866771b1f8 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -7,6 +7,7 @@
   lib,
   libsoup_3,
   makeBinaryWrapper,
+  nix-update-script,
   nodejs,
   npmHooks,
   openssl,
@@ -67,6 +68,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
   npmRoot = subdir;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^gui-v([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "Experimental GUI application to manage VRChat Unity Projects";
     homepage = "https://github.com/vrc-get/vrc-get";
