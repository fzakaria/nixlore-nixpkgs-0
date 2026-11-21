From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcom: add update script
Date: Sat, 21 Nov 2026 08:11:31 +0000
Message-ID: <591203.patch.785e69787380@nixpkgs.nixlore.dev>
In-Reply-To: <591203@nixpkgs.nixlore.dev>
References: <591203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591203/commits/785e697873806885e61f5c844f2802fbb8fbe76b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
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
