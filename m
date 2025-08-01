From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renoise: use LuaLS from nixpkgs
Date: Fri, 01 Aug 2025 08:24:58 +0000
Message-ID: <430055.patch.b5ad2d44bdb2@nixpkgs.nixlore.dev>
In-Reply-To: <430055@nixpkgs.nixlore.dev>
References: <430055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430055/commits/b5ad2d44bdb254242b712517f1d4bb11b0781348
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renoise/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/re/renoise/package.nix b/pkgs/by-name/re/renoise/package.nix
index fa83e9696a35..c75b02d9f756 100644
--- a/pkgs/by-name/re/renoise/package.nix
+++ b/pkgs/by-name/re/renoise/package.nix
@@ -13,6 +13,7 @@
   libXtst,
   mpg123,
   pipewire,
+  lua-language-server,
   releasePath ? null,
 }:
 
@@ -91,6 +92,16 @@ stdenv.mkDerivation rec {
     cp Installer/renoise-48.png $out/share/icons/hicolor/48x48/apps/renoise.png
     cp Installer/renoise-64.png $out/share/icons/hicolor/64x64/apps/renoise.png
     cp Installer/renoise-128.png $out/share/icons/hicolor/128x128/apps/renoise.png
+
+    # Internal scripting editor
+    LuaLS="$out/3rdParty/LuaLS"
+
+    rm -r $LuaLS
+    mkdir -p $LuaLS/bin
+
+    ln -s ${lib.getExe lua-language-server} $LuaLS/bin/lua-language-server-linux_${
+      platforms.${stdenv.system}.archSuffix
+    }
   '';
 
   postFixup = ''
