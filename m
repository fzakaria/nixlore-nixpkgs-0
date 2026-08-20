From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neuralrack: fix cross compilation
Date: Thu, 20 Aug 2026 03:47:15 +0000
Message-ID: <554575.patch.9f33bdc7a446@nixpkgs.nixlore.dev>
In-Reply-To: <554575@nixpkgs.nixlore.dev>
References: <554575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554575/commits/9f33bdc7a44693c2cc19c091d6d06ea8efaf2818
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neuralrack/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neuralrack/package.nix b/pkgs/by-name/ne/neuralrack/package.nix
index e68ce5ccc0f9..356e08a429d7 100644
--- a/pkgs/by-name/ne/neuralrack/package.nix
+++ b/pkgs/by-name/ne/neuralrack/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   stdenv,
   xorgproto,
+  xxd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    xxd
   ];
 
   buildInputs = [
@@ -51,11 +53,19 @@ stdenv.mkDerivation (finalAttrs: {
     "VST3_INSTAL_DIR=$(out)/lib/vst3"
     "user=root"
     "STRIP=:"
+    "HAVE_XXD=1"
   ];
 
   postPatch = ''
     substituteInPlace NeuralRack/makefile \
-      --replace-fail "-flto=auto" ""
+      --replace-fail "-flto=auto" "" \
+      --replace-fail "pkg-config" '$(PKG_CONFIG)'
+
+    substituteInPlace libxputty/Build/Makefile \
+      --replace-fail "pkg-config" '$(PKG_CONFIG)'
+
+    substituteInPlace libxputty/Build/Makefile.base \
+      --replace-fail "pkg-config" '$(PKG_CONFIG)'
   '';
 
   meta = {
