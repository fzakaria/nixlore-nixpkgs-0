From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shc: modernize
Date: Sun, 04 Oct 2026 04:15:11 +0000
Message-ID: <570053.patch.e988168bdc15@nixpkgs.nixlore.dev>
In-Reply-To: <570053@nixpkgs.nixlore.dev>
References: <570053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570053/commits/e988168bdc1569d3ccafdbdcb2148e0f9e860f33
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sh/shc/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sh/shc/package.nix b/pkgs/by-name/sh/shc/package.nix
index fb4149e86cda..8f3785c6eee4 100644
--- a/pkgs/by-name/sh/shc/package.nix
+++ b/pkgs/by-name/sh/shc/package.nix
@@ -2,25 +2,32 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "shc";
   version = "4.0.3";
-  rev = version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    inherit rev;
     owner = "neurobin";
     repo = "shc";
-    sha256 = "0bfn404plsssa14q89k9l3s5lxq3df0sny5lis4j2w75qrkqx694";
+    tag = finalAttrs.version;
+    hash = "sha256-JJmOZ8blcCGJjrR4q4FrA3da9KBpJoRJUFpregkg1i0=";
   };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/neurobin/shc";
+    changelog = "https://github.com/neurobin/shc/releases/tag/${finalAttrs.src.tag}";
     description = "Shell Script Compiler";
     mainProgram = "shc";
     platforms = lib.platforms.all;
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
   };
-}
+})
