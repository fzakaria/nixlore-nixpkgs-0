From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resonarium: 0.0.11 -> 0.1.0
Date: Sat, 15 Aug 2026 22:32:46 +0000
Message-ID: <553139.patch.03b6b0194c21@nixpkgs.nixlore.dev>
In-Reply-To: <553139@nixpkgs.nixlore.dev>
References: <553139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553139/commits/03b6b0194c21c0143a20d613142a599ef5b63b5d
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resonarium/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/re/resonarium/package.nix b/pkgs/by-name/re/resonarium/package.nix
index 26f52c5ef11e..051c7136a3e5 100644
--- a/pkgs/by-name/re/resonarium/package.nix
+++ b/pkgs/by-name/re/resonarium/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "resonarium";
-  version = "0.0.11";
+  version = "0.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "resonarium";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-/ezkq1er/OteoLrqXe60/QmC5BOqoRcoGvtr93wBioE=";
+    hash = "sha256-QR1EUCv7Mg52AEtfZikhnprUpPnTc/YPEssFnimfaPA=";
   };
 
   strictDeps = true;
@@ -69,15 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # Upstream forgot to bump the in-source version for v0.0.11; sync it
-    # to the git tag so the About screen and plugin metadata agree.
-    substituteInPlace CMakeLists.txt \
-    --replace-fail "set(PLUGIN_VERSION 0.0.10)" \
-                    "set(PLUGIN_VERSION ${finalAttrs.version})"
-    substituteInPlace plugin/Source/PluginProcessor.cpp \
-    --replace-fail '"0.0.10 (INST) ALPHA"' '"${finalAttrs.version} (INST) ALPHA"' \
-    --replace-fail '"0.0.10 (FX) ALPHA"'   '"${finalAttrs.version} (FX) ALPHA"'
-
     # melatonin_perfetto's CMakeLists fetches CPM.cmake and the Perfetto SDK
     # from the network at configure time, which the Nix sandbox blocks. The
     # PERFETTO compile-time switch is OFF here, so melatonin_perfetto.h
