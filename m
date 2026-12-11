From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] saga: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:38:43 +0000
Message-ID: <600706.patch.b3098799c1e1@nixpkgs.nixlore.dev>
In-Reply-To: <600706@nixpkgs.nixlore.dev>
References: <600706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600706/commits/b3098799c1e16bd7e3c96e0bd2055d13dff8925b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 194b8f76138a..f10ebd3b5362 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
     dos2unix src/saga_core/saga_gui/res/org.saga_gis.saga_gui.desktop
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     dos2unix
@@ -102,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "OpenMP_SUPPORT" (!stdenv.hostPlatform.isDarwin))
+    (lib.cmakeFeature "wxWidgets_CONFIG_EXECUTABLE" "${lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"}")
   ];
 
   meta = {
