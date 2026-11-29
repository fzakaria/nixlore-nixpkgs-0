From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcom: add update script
Date: Sun, 29 Nov 2026 00:11:07 +0000
Message-ID: <594800.patch.81c9d44e31f5@nixpkgs.nixlore.dev>
In-Reply-To: <594800@nixpkgs.nixlore.dev>
References: <594800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594800/commits/81c9d44e31f50b5b75979264ae4d9ecd0c092116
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
index 6b90c2cc3110..92fe61c8afb1 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -8,6 +8,7 @@
   lib,
   libsoup_3,
   makeBinaryWrapper,
+  nix-update-script,
   nodejs,
   npmHooks,
   openssl,
@@ -69,6 +70,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
