From: "Redlonghead" <git@beardit.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pakku: fix update script
Date: Tue, 28 Oct 2025 12:21:47 +0000
Message-ID: <456436.patch.d4f36ae54bba@nixpkgs.nixlore.dev>
In-Reply-To: <456436@nixpkgs.nixlore.dev>
References: <456436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456436/commits/d4f36ae54bba7acb267815e8b9e66368cb744686
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8106c50594681ca62cfe7e0e11c5be433f95f9b4)
---
 pkgs/by-name/pa/pakku/package.nix | 8 +-------
 pkgs/by-name/pa/pakku/update.sh   | 5 +++++
 2 files changed, 6 insertions(+), 7 deletions(-)
 create mode 100755 pkgs/by-name/pa/pakku/update.sh

diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
index aabd286227cd..aca01a279a31 100644
--- a/pkgs/by-name/pa/pakku/package.nix
+++ b/pkgs/by-name/pa/pakku/package.nix
@@ -6,7 +6,6 @@
   makeWrapper,
   fetchFromGitHub,
   versionCheckHook,
-  nix-update-script,
   installShellFiles,
   stripJavaArchivesHook,
 }:
@@ -64,12 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--subpackage"
-      "mitmCache"
-    ];
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Multiplatform modpack manager for Minecraft: Java Edition";
diff --git a/pkgs/by-name/pa/pakku/update.sh b/pkgs/by-name/pa/pakku/update.sh
new file mode 100755
index 000000000000..14e2b06f2479
--- /dev/null
+++ b/pkgs/by-name/pa/pakku/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update
+
+nix-update pakku
+$(nix-build -A pakku.mitmCache.updateScript)
