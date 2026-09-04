From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryninja-free: 5.2.8722 -> 6.0.10601
Date: Fri, 04 Sep 2026 13:27:29 +0000
Message-ID: <559886.patch.bb67458d285e@nixpkgs.nixlore.dev>
In-Reply-To: <559886@nixpkgs.nixlore.dev>
References: <559886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559886/commits/bb67458d285e29dbdb29c17ba002cf52400fe60e
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binaryninja-free/package.nix | 33 +++++++++++++++-----
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index 9e1d352a9828..a1cedae0593e 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -1,11 +1,13 @@
 {
   autoPatchelfHook,
   copyDesktopItems,
+  curl,
   dbus,
   fetchurl,
   fontconfig,
   freetype,
   lib,
+  libdrm,
   libGLU,
   libxkbcommon,
   makeDesktopItem,
@@ -16,16 +18,28 @@
   libxcb-keysyms,
   libxcb-render-util,
   libxcb-wm,
-  libxml2,
 }:
+let
+  version = "6.0.10601";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://github.com/Vector35/binaryninja-api/releases/download/stable/${version}/binaryninja_free_linux.zip";
+      hash = "sha256-PoucWGGr5umwTIa1+cStLchs7ep5ty17Cu4f3PfOkdY=";
+    };
+    aarch64-linux = {
+      url = "https://github.com/Vector35/binaryninja-api/releases/download/stable/${version}/binaryninja_free_linux-arm.zip";
+      hash = "sha256-G3gSWFa+Rh9zJMoA9QyH8XiIXsEK0YVXgHDtmR6X11o=";
+    };
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "binaryninja-free";
-  version = "5.2.8722";
+  inherit version;
 
-  src = fetchurl {
-    url = "https://github.com/Vector35/binaryninja-api/releases/download/stable/${finalAttrs.version}/binaryninja_free_linux.zip";
-    hash = "sha256-YlBr/Cdjev7LWY/VsKgv/i3zHj4YR49RX69zmhhie7U=";
-  };
+  src = fetchurl (
+    sources.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
+  );
 
   icon = fetchurl {
     url = "https://raw.githubusercontent.com/Vector35/binaryninja-api/448f40be71dffa86a6581c3696627ccc1bdf74f2/docs/img/logo.png";
@@ -54,9 +68,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    curl
     dbus
     fontconfig
     freetype
+    libdrm
     libGLU
     libxkbcommon
     stdenv.cc.cc.lib
@@ -96,6 +112,9 @@ stdenv.mkDerivation (finalAttrs: {
       scoder12
       timschumi
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 })
