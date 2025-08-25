From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-chinese-addons: disable WebEngine support on qt5 to unbreak
Date: Mon, 25 Aug 2025 21:17:00 +0000
Message-ID: <436892.patch.3e092e7686d0@nixpkgs.nixlore.dev>
In-Reply-To: <436892@nixpkgs.nixlore.dev>
References: <436892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436892/commits/3e092e7686d0f7654bdbf5f59c9c58a75d198e7d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
index 0229b679a69d..f6fd4bff1923 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
@@ -17,6 +17,7 @@
   fmt,
   qtbase,
   luaSupport ? true,
+  withWebEngine ? lib.versions.major qtbase.version == "6", # vulnerable on qt5
 }:
 
 let
@@ -62,13 +63,15 @@ stdenv.mkDerivation rec {
     libime
     curl
     opencc
-    qtwebengine
+    qtbase
     fmt
   ]
+  ++ lib.optional withWebEngine qtwebengine
   ++ lib.optional luaSupport fcitx5-lua;
 
   cmakeFlags = [
     (lib.cmakeBool "USE_QT6" (lib.versions.major qtbase.version == "6"))
+    (lib.cmakeBool "ENABLE_BROWSER" withWebEngine)
   ];
 
   dontWrapQtApps = true;
