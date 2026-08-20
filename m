From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratatouille-lv2: fix crosscompile
Date: Thu, 20 Aug 2026 03:58:04 +0000
Message-ID: <554583.patch.a2496e7b0ea2@nixpkgs.nixlore.dev>
In-Reply-To: <554583@nixpkgs.nixlore.dev>
References: <554583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554583/commits/a2496e7b0ea2e2081b3d2639e1f7d8263bb1a7a8
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratatouille-lv2/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ratatouille-lv2/package.nix b/pkgs/by-name/ra/ratatouille-lv2/package.nix
index 22c9bc0fa762..047873441ded 100644
--- a/pkgs/by-name/ra/ratatouille-lv2/package.nix
+++ b/pkgs/by-name/ra/ratatouille-lv2/package.nix
@@ -8,7 +8,9 @@
   lv2,
   pkg-config,
   stdenv,
+  which,
   xorgproto,
+  xxd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+    which
+    xxd
   ];
 
   buildInputs = [
@@ -47,11 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
     "VST2_INSTAL_DIR=$(out)/lib/vst"
     "user=root"
     "STRIP=:"
+    "PKGCONFIG=$(PKG_CONFIG)"
   ];
 
   postPatch = ''
     substituteInPlace Ratatouille/makefile \
-      --replace-fail "-flto=auto" ""
+      --replace-fail "-flto=auto" "" \
+      --replace-fail "pkg-config" '$(PKGCONFIG)'
   '';
 
   meta = {
