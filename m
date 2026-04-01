From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-systemd: 1.1.0 -> 1.1.2
Date: Wed, 01 Apr 2026 00:34:05 +0000
Message-ID: <505502.patch.9cf8111d2e3d@nixpkgs.nixlore.dev>
In-Reply-To: <505502@nixpkgs.nixlore.dev>
References: <505502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505502/commits/9cf8111d2e3d267796d522fdc95980cf166c428c
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-systemd/package.nix | 37 ++++++++++++------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-systemd/package.nix b/pkgs/by-name/ro/rofi-systemd/package.nix
index b0761a48eef3..60e0d17aa70a 100644
--- a/pkgs/by-name/ro/rofi-systemd/package.nix
+++ b/pkgs/by-name/ro/rofi-systemd/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   rofi,
   systemd,
@@ -11,15 +11,15 @@
   jq,
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rofi-systemd";
-  version = "1.1.0";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
-    owner = "IvanMalison";
-    repo = "rofi-systemd";
-    tag = "v${version}";
-    sha256 = "1zwbw119mblp5b6dj4h92fi0y2ymimlgh4bawi5ks2051hpq6c1a";
+    owner = "colonelpanic8";
+    repo = finalAttrs.pname;
+    tag = "v${finalAttrs.version}";
+    sha256 = "13dccm6wgw0gc6jgxaimcnk0rrvpml2x2khzgkjfpr2yvm2wcbj7";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -27,8 +27,11 @@ stdenv.mkDerivation rec {
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp -a rofi-systemd $out/bin/rofi-systemd
+    runHook preInstall
+
+    install -Dm755 rofi-systemd $out/bin/rofi-systemd
+
+    runHook postInstall
   '';
 
   wrapperPath = lib.makeBinPath [
@@ -40,18 +43,16 @@ stdenv.mkDerivation rec {
     util-linux
   ];
 
-  fixupPhase = ''
-    patchShebangs $out/bin
-
-    wrapProgram $out/bin/rofi-systemd --prefix PATH : "${wrapperPath}"
+  postFixup = ''
+    wrapProgram $out/bin/rofi-systemd --prefix PATH : "${finalAttrs.wrapperPath}"
   '';
 
   meta = {
     description = "Control your systemd units using rofi";
-    homepage = "https://github.com/IvanMalison/rofi-systemd";
-    maintainers = with lib.maintainers; [ imalison ];
+    homepage = "https://github.com/colonelpanic8/rofi-systemd";
+    maintainers = [ lib.maintainers.imalison ];
     license = lib.licenses.gpl3;
-    platforms = with lib.platforms; linux;
-    mainProgram = "rofi-systemd";
+    platforms = lib.platforms.linux;
+    mainProgram = finalAttrs.pname;
   };
-}
+})
