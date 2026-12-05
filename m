From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tecnoballz: fix build on darwin
Date: Sat, 05 Dec 2026 10:47:39 +0000
Message-ID: <597884.patch.67b6f9ed0bed@nixpkgs.nixlore.dev>
In-Reply-To: <597884@nixpkgs.nixlore.dev>
References: <597884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597884/commits/67b6f9ed0bed100af88f5ad21947bbccf1fcafcd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/te/tecnoballz/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tecnoballz/package.nix b/pkgs/by-name/te/tecnoballz/package.nix
index 27f7422be651..c5cd35fdec1b 100644
--- a/pkgs/by-name/te/tecnoballz/package.nix
+++ b/pkgs/by-name/te/tecnoballz/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoconf,
   automake,
+  pkg-config,
   SDL,
   SDL_mixer,
   SDL_image,
@@ -26,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoconf
     automake
+    pkg-config
   ];
 
   buildInputs = [
@@ -36,6 +38,14 @@ stdenv.mkDerivation (finalAttrs: {
     tinyxml
   ];
 
+  # The data directory src/TecnoballZ clashes with the tecnoballz binary on
+  # case-insensitive file systems, so build it under another name
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/Makefile.am \
+      --replace-fail "games_PROGRAMS = tecnoballz" "games_PROGRAMS = tecnoballz-bin"
+    sed -i 's/^tecnoballz_/tecnoballz_bin_/' src/Makefile.am
+  '';
+
   preConfigure = ''
     ./bootstrap
   '';
@@ -48,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     "scoredir=$(TMPDIR)"
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mv $out/bin/tecnoballz-bin $out/bin/tecnoballz
+  '';
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
@@ -65,6 +79,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
