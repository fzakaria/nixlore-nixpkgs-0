From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] michabo: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:22 +0000
Message-ID: <573090.patch.196415e7a6bb@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/196415e7a6bb3c3e3d6d9932b24b1e363590bc40
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/michabo/package.nix | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/mi/michabo/package.nix b/pkgs/by-name/mi/michabo/package.nix
index 4e9875d1d78f..86adccd51a81 100644
--- a/pkgs/by-name/mi/michabo/package.nix
+++ b/pkgs/by-name/mi/michabo/package.nix
@@ -4,17 +4,10 @@
   makeDesktopItem,
   fetchFromGitLab,
   libsForQt5,
+  copyDesktopItems,
 }:
 
-let
-  desktopItem = makeDesktopItem {
-    name = "Michabo";
-    desktopName = "Michabo";
-    exec = "Michabo";
-  };
-
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "michabo";
   version = "0.1";
 
@@ -22,28 +15,33 @@ stdenv.mkDerivation rec {
     domain = "git.pleroma.social";
     owner = "kaniini";
     repo = "michabo";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "0pl4ymdb36r0kwlclfjjp6b1qml3fm9ql7ag5inprny5y8vcjpzn";
   };
 
   nativeBuildInputs = [
     libsForQt5.qmake
     libsForQt5.wrapQtAppsHook
+    copyDesktopItems
   ];
   buildInputs = [
     libsForQt5.qtbase
     libsForQt5.qtwebsockets
   ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Michabo";
+      desktopName = "Michabo";
+      exec = "Michabo";
+    })
+  ];
+
   qmakeFlags = [
     "michabo.pro"
     "DESTDIR=${placeholder "out"}/bin"
   ];
 
-  postInstall = ''
-    ln -s ${desktopItem}/share $out/share
-  '';
-
   meta = {
     description = "Native desktop app for Pleroma and Mastodon servers";
     mainProgram = "Michabo";
@@ -52,4 +50,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
   };
-}
+})
