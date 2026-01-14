From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/37] supercollider: remove qt5 webengine support
Date: Wed, 14 Jan 2026 23:21:28 +0000
Message-ID: <480196.patch.1e224dab1e3b@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/1e224dab1e3b587c952e4139ce3592a7400b2a60
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/supercollider/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index d963a31ea02f..24a047691af6 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -16,7 +16,6 @@
   libxt,
   qtbase,
   qttools,
-  qtwebengine,
   readline,
   qtwebsockets,
   qtwayland,
@@ -27,7 +26,6 @@
   supercolliderPlugins,
   writeText,
   runCommand,
-  withWebengine ? false, # vulnerable, so disabled by default
 }:
 
 stdenv.mkDerivation rec {
@@ -82,7 +80,6 @@ stdenv.mkDerivation rec {
     qtwayland
     readline
   ]
-  ++ lib.optional withWebengine qtwebengine
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
 
   hardeningDisable = [ "stackprotector" ];
@@ -90,7 +87,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DSC_WII=OFF"
     "-DSC_EL=${if useSCEL then "ON" else "OFF"}"
-    (lib.cmakeBool "SC_USE_QTWEBENGINE" withWebengine)
+    (lib.cmakeBool "SC_USE_QTWEBENGINE" false)
   ];
 
   passthru = {
