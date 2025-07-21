From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedv: 2.0.0 -> 2.0.1
Date: Mon, 21 Jul 2025 03:40:44 +0000
Message-ID: <427049.patch.9cc821a682a7@nixpkgs.nixlore.dev>
In-Reply-To: <427049@nixpkgs.nixlore.dev>
References: <427049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427049/commits/9cc821a682a77a01e6b5dcd500e0135e22c6226b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freedv/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index bdff43aaef2f..57ba6b6b930e 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "freedv";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "drowe67";
     repo = "freedv-gui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3vwFB+3LloumEAGlSJZc2+/I8uI6KLP/KuDGeDOj87k=";
+    hash = "sha256-+hVh5GgSz8MWib10dVV6gx9EvocvLAJm2Eid/4y//2E=";
   };
 
   patches = [
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "GIT_REPOSITORY https://github.com/drowe67/radae.git" "URL $(realpath radae)" \
         --replace-fail "GIT_TAG main" ""
       patchShebangs test/test_*.sh
+      substituteInPlace cmake/CheckGit.cmake \
+        --replace-fail "git describe --abbrev=4 --always HEAD" "echo v${finalAttrs.version}"
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace CMakeLists.txt \
@@ -74,7 +76,13 @@ stdenv.mkDerivation (finalAttrs: {
       python3
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      macdylibbundler
+      (macdylibbundler.overrideAttrs {
+        # incompatible with darwin.sigtool in Nixpkgs
+        postPatch = ''
+          substituteInPlace src/Utils.cpp \
+            --replace-fail "--deep --preserve-metadata=entitlements,requirements,flags,runtime" ""
+        '';
+      })
       makeWrapper
       darwin.autoSignDarwinBinariesHook
       darwin.sigtool
