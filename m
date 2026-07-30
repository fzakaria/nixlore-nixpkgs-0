From: "Josh" <mr-bo-jangles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suwayomi-server: 2.1.1867 -> 2.3.2243
Date: Thu, 30 Jul 2026 19:13:28 +0000
Message-ID: <547497.patch.979f1722289a@nixpkgs.nixlore.dev>
In-Reply-To: <547497@nixpkgs.nixlore.dev>
References: <547497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547497/commits/979f1722289ae2ccf51ceec1888584cd157d7878
X-GitHub-Login: mr-bo-jangles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suwayomi-server/package.nix | 62 ++++++++++++++++++++-
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/suwayomi-server/package.nix b/pkgs/by-name/su/suwayomi-server/package.nix
index 777933a88149..738f80ee8f10 100644
--- a/pkgs/by-name/su/suwayomi-server/package.nix
+++ b/pkgs/by-name/su/suwayomi-server/package.nix
@@ -4,20 +4,77 @@
   fetchurl,
   makeWrapper,
   jdk21_headless,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  glib,
+  gtk3,
+  libdrm,
+  libgbm,
+  libxkbcommon,
+  nspr,
+  nss,
+  pango,
+  libx11,
+  libxscrnsaver,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libxcb,
+  libxshmfence,
+  libxtst,
   nixosTests,
 }:
 
 let
   jdk = jdk21_headless;
+
+  cefRuntimeLibs = lib.makeLibraryPath [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    glib
+    gtk3
+    libdrm
+    libgbm
+    libxkbcommon
+    nspr
+    nss
+    pango
+    libx11
+    libxscrnsaver
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxcb
+    libxshmfence
+    libxtst
+  ];
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "suwayomi-server";
-  version = "2.1.1867";
+  version = "2.3.2243";
 
   src = fetchurl {
     url = "https://github.com/Suwayomi/Suwayomi-Server/releases/download/v${finalAttrs.version}/Suwayomi-Server-v${finalAttrs.version}.jar";
-    hash = "sha256-UeMHwlgeThoAKZGrPjp3UDyLB0xCaVmHqYSnOC0Kxa8=";
+    hash = "sha256-ghFBsy4XDUoC08vf7Vd+2PB70iOD/19BMuu1rkDpjdU=";
   };
 
   nativeBuildInputs = [
@@ -30,6 +87,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preBuild
 
     makeWrapper ${jdk}/bin/java $out/bin/tachidesk-server \
+      --prefix LD_LIBRARY_PATH : ${cefRuntimeLibs} \
       --add-flags "-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -jar $src"
 
     runHook postBuild
