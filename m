From: "GrootProgrammer" <ryan.groot+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Uppaal: add verifyta as output
Date: Thu, 15 Jan 2026 12:03:08 +0000
Message-ID: <480353.patch.5f2f31afaba2@nixpkgs.nixlore.dev>
In-Reply-To: <480353@nixpkgs.nixlore.dev>
References: <480353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480353/commits/5f2f31afaba2634c87d435f406d85f57b6bb6621
X-GitHub-Login: GrootProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/uppaal/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/up/uppaal/package.nix b/pkgs/by-name/up/uppaal/package.nix
index a2ef8f764987..5ec3c49197f2 100644
--- a/pkgs/by-name/up/uppaal/package.nix
+++ b/pkgs/by-name/up/uppaal/package.nix
@@ -9,6 +9,11 @@
   wrapGAppsHook3,
   shared-mime-info,
   gdk-pixbuf,
+  autoPatchelfHook,
+  stdenv,
+  libxml2,
+  zlib,
+  openssl,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -38,12 +43,17 @@ stdenvNoCC.mkDerivation rec {
     makeWrapper
     wrapGAppsHook3
     copyDesktopItems
+    autoPatchelfHook
   ];
 
   buildInputs = [
     jdk17
     gdk-pixbuf
     shared-mime-info
+    stdenv.cc.cc.lib
+    openssl
+    libxml2
+    zlib
   ];
 
   dontBuild = true;
@@ -59,6 +69,15 @@ stdenvNoCC.mkDerivation rec {
 
     cp -r * $out/lib/uppaal
 
+    rm -f $out/lib/uppaal/bin/lib/libc.so*
+    rm -f $out/lib/uppaal/bin/lib/libm.so*
+    rm -f $out/lib/uppaal/bin/lib/libgcc_s.so*
+    rm -f $out/lib/uppaal/bin/lib/libstdc++.so*
+    rm -f $out/lib/uppaal/bin/lib/ld-linux.so*
+
+    rm -f $out/lib/uppaal/bin/libcrypto.so*
+    rm -f $out/lib/uppaal/bin/libssl.so*
+
     chmod +x $out/lib/uppaal/uppaal
 
     makeWrapper $out/lib/uppaal/uppaal $out/bin/uppaal \
@@ -66,6 +85,11 @@ stdenvNoCC.mkDerivation rec {
       --set PATH $out/lib/uppaal:$PATH \
       --prefix _JAVA_OPTIONS " " "-Dawt.useSystemAAFontSettings=gasp"
 
+    chmod +x $out/lib/uppaal/bin/verifyta
+
+    makeWrapper $out/lib/uppaal/bin/verifyta $out/bin/verifyta \
+      --set PATH $out/lib/uppaal:$PATH
+
     runHook postInstall
   '';
 
