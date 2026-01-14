From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] lgogdownloader-gui: migrate to qt6
Date: Wed, 14 Jan 2026 23:21:18 +0000
Message-ID: <480196.patch.a6da95906d59@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/a6da95906d59ec88f8349111133f27fe986e7028
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lg/lgogdownloader/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lg/lgogdownloader/package.nix b/pkgs/by-name/lg/lgogdownloader/package.nix
index ee4303e2a6a0..4d5e9212bf81 100644
--- a/pkgs/by-name/lg/lgogdownloader/package.nix
+++ b/pkgs/by-name/lg/lgogdownloader/package.nix
@@ -13,7 +13,7 @@
   tinyxml-2,
   help2man,
   html-tidy,
-  libsForQt5,
+  qt6,
   testers,
 
   enableGui ? false,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     help2man
     html-tidy
   ]
-  ++ lib.optional enableGui libsForQt5.wrapQtAppsHook;
+  ++ lib.optional enableGui qt6.wrapQtAppsHook;
 
   buildInputs = [
     boost
@@ -48,8 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     tinyxml-2
   ]
   ++ lib.optionals enableGui [
-    libsForQt5.qtbase
-    libsForQt5.qtwebengine
+    qt6.qtbase
+    qt6.qtwebengine
   ];
 
   cmakeFlags = lib.optional enableGui "-DUSE_QT_GUI=ON";
