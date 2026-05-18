From: "Callie Cameron" <callie@calliecameron.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomb: build extras/kdf-keys
Date: Mon, 18 May 2026 17:37:02 +0000
Message-ID: <521647.patch.658454bfe836@nixpkgs.nixlore.dev>
In-Reply-To: <521647@nixpkgs.nixlore.dev>
References: <521647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521647/commits/658454bfe8360c9dd3d33d413960011bb4dae270
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dyne/Tomb/blob/master/INSTALL.md#extraskdf-keys
---
 pkgs/by-name/to/tomb/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tomb/package.nix b/pkgs/by-name/to/tomb/package.nix
index d495097d34a4..e2aba627c691 100644
--- a/pkgs/by-name/to/tomb/package.nix
+++ b/pkgs/by-name/to/tomb/package.nix
@@ -12,11 +12,12 @@
   gnupg,
   lib,
   libargon2,
+  libgcrypt,
   lsof,
   makeBinaryWrapper,
   nix-update-script,
   pinentry-curses,
-  stdenvNoCC,
+  stdenv,
   util-linuxMinimal,
   versionCheckHook,
   zsh,
@@ -41,7 +42,7 @@ let
   ];
 
 in
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tomb";
   version = "2.13";
 
@@ -55,6 +56,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   buildInputs = [
+    libgcrypt
     pinentry-curses
     zsh
   ];
@@ -68,11 +70,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sed -i 's/VERSION=".*"/VERSION="${finalAttrs.version}"/' tomb
   '';
 
+  buildPhase = ''
+    runHook preBuild
+
+    make -C extras/kdf-keys
+
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
 
     install -D -m755 -t $out/bin tomb
     install -D -m644 -t $out/share/man/man1/ doc/tomb.1
+    make -C extras/kdf-keys DESTDIR=$out PREFIX= install
 
     wrapProgram $out/bin/tomb \
       --prefix PATH : $out/bin:${lib.makeBinPath runtimeDependencies}
