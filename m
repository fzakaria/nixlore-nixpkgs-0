From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] wechat: 4.0.6.25-29387 -> 4.1.0.19-29668 for darwin
Date: Wed, 20 Aug 2025 16:40:12 +0000
Message-ID: <435318.patch.c609bbb5e9c9@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/c609bbb5e9c9fe45e21f05aa2ae2736b025d8854
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wechat/darwin.nix  | 5 +++++
 pkgs/by-name/we/wechat/package.nix | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/wechat/darwin.nix b/pkgs/by-name/we/wechat/darwin.nix
index e82885d27d6f..3ecc69dba97a 100644
--- a/pkgs/by-name/we/wechat/darwin.nix
+++ b/pkgs/by-name/we/wechat/darwin.nix
@@ -17,6 +17,11 @@ stdenvNoCC.mkDerivation {
 
   # dmg is APFS formatted
   nativeBuildInputs = [ _7zz ];
+  # ERROR: Dangerous link path was ignored : WeChat.app/Contents/MacOS/WeChatAppEx.app/Contents/Frameworks/WeChatAppEx Framework.framework/Versions/C/Libraries/xfile/libxfile_skia.dylib : ../xeditor/libxeditor_app.dylib
+  unpackCmd = ''
+    7zz x -snld "$curSrc"
+  '';
+
   sourceRoot = ".";
 
   installPhase = ''
diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index d68959fcdf4a..1849187a4b0c 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -30,14 +30,14 @@ let
       # https://dldir1.qq.com/weixin/mac/mac-release.xml
       any-darwin =
         let
-          version = "4.0.6.25-29387";
+          version = "4.1.0.19-29668";
           version' = lib.replaceString "-" "_" version;
         in
         {
           inherit version;
           src = fetchurl {
             url = "https://dldir1v6.qq.com/weixin/Universal/Mac/xWeChatMac_universal_${version'}.dmg";
-            hash = "sha256-vdeUUJdbIxT8tX5Xo9QIzbWTwRjtSXwrNoImMwt5xkY=";
+            hash = "sha256-EAKfskB3zY4C05MVCoyxzW6wuRw8b2nXIynyEjx8Rvw=";
           };
         };
     in
