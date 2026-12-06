From: "Mark Wicks" <1709696+mawicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] odin: use package version instead of build date for ODIN_VERSION_RAW
Date: Sun, 06 Dec 2026 17:28:43 +0000
Message-ID: <598381.patch.633c886ae002@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/633c886ae002e3a6b568905cdd8002ca2ed2910f
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build_odin.sh derives ODIN_VERSION_RAW from the git commit date, falling
back to the current date when .git is missing (as with fetchFromGitHub).
Builds made after the release month therefore reported the wrong version
(e.g. dev-2026-12 for dev-2026-11a) and were not reproducible.

Also add versionCheckHook to catch regressions.
---
 pkgs/by-name/od/odin/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 4fe772cee451..32ed8b0d0d42 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -7,6 +7,7 @@
   cmake,
   nix-update-script,
   llvmPackages,
+  versionCheckHook,
   enableBox2d ? true,
 }:
 
@@ -51,6 +52,12 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/build_settings.cpp \
       --replace-fail "arm64-apple-macosx" "arm64-apple-darwin"
 
+    # build_odin.sh falls back to the build date for the version string when
+    # there's no .git directory. Use the package version instead.
+    substituteInPlace build_odin.sh \
+      --replace-fail 'GIT_DATE=$(date +"%Y-%m")' \
+                     'GIT_DATE=${lib.removePrefix "dev-" finalAttrs.version}'
+
     rm -r vendor/raylib/{linux,macos,wasm,windows}
 
     patchShebangs --build build_odin.sh
@@ -107,6 +114,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
   meta = {
     description = "Fast, concise, readable, pragmatic and open sourced programming language";
     downloadPage = "https://github.com/odin-lang/Odin";
