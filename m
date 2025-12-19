From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zotero-beta: 7.0.0-beta.111+b4f6c050e -> 8.0-beta.20+1233fd5a7
Date: Fri, 19 Dec 2025 09:21:30 +0000
Message-ID: <472322.patch.ceb43f3e68da@nixpkgs.nixlore.dev>
In-Reply-To: <472322@nixpkgs.nixlore.dev>
References: <472322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472322/commits/ceb43f3e68da94a9777767ec9506339b8e687444
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero-beta/package.nix | 35 +++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 321c9521450b..771b3a9665cd 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -16,19 +16,28 @@
   libgbm,
   pango,
   pciutils,
+  firefox-esr,
+  nspr,
+  nss,
 }:
 
 stdenv.mkDerivation rec {
   pname = "zotero";
-  version = "7.0.0-beta.111+b4f6c050e";
+  version = "8.0-beta.20+1233fd5a7";
 
   src =
     let
-      escapedVersion = lib.replaceStrings [ "+" ] [ "%2B" ] version;
+      inherit (stdenv.hostPlatform) system linuxArch;
+      escapedVersion = lib.escapeURL version;
+      platformHash = {
+        x86_64-linux = "sha256-IV8pukYHlGOL4bInbdh1SqKjlItum4LY7SRE+v73Spk=";
+        aarch64-linux = "sha256-+V1XtmpI7ye37oba9nNTBOC+D9+V3ag1y+SYabXfxpQ=";
+      };
+      throwSystem = throw "Unsupported system: ${system}";
     in
     fetchurl {
-      url = "https://download.zotero.org/client/beta/${escapedVersion}/Zotero-${escapedVersion}_linux-x86_64.tar.bz2";
-      hash = "sha256-pZsmS4gKCT8UAjz9IJg5C7n4kk7bWT/7H5ONF20CzPM=";
+      url = "https://download.zotero.org/client/beta/${escapedVersion}/Zotero-${escapedVersion}_linux-${linuxArch}.tar.xz";
+      hash = platformHash.${system} or throwSystem;
     };
 
   dontPatchELF = true;
@@ -88,6 +97,16 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/bin"
     ln -s "$prefix/usr/lib/zotero-bin-${version}/zotero" "$out/bin/"
 
+    # Replace bundled shared libraries with system-provided ones
+    for path in ${firefox-esr}/lib/firefox ${nspr}/lib ${nss}/lib; do
+      for lib in "$path"/*.so; do
+        name="$(basename "$lib")"
+        if [ -f $lib ] && [ -f "$prefix/usr/lib/zotero-bin-${version}/$name" ]; then
+          ln -sf "$lib" "$prefix/usr/lib/zotero-bin-${version}/$name"
+        fi
+      done
+    done
+
     # Install desktop file and icons
     mkdir -p $out/share/applications
     cp ${desktopItem}/share/applications/* $out/share/applications/
@@ -114,6 +133,9 @@ stdenv.mkDerivation rec {
     find . -executable -type f -exec \
       patchelf --set-rpath "$libPath" \
         "$out/usr/lib/zotero-bin-${version}/{}" \;
+
+    patchelf --add-needed libGL.so.1 --add-needed libEGL.so.1 \
+      "$out/usr/lib/zotero-bin-${version}/zotero-bin"
   '';
 
   meta = {
@@ -122,7 +144,10 @@ stdenv.mkDerivation rec {
     mainProgram = "zotero";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.agpl3Only;
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     maintainers = with lib.maintainers; [
       atila
       justanotherariel
