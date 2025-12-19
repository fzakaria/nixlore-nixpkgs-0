From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zotero-beta: wrapGapps
Date: Fri, 19 Dec 2025 09:21:31 +0000
Message-ID: <472322.patch.b328b9d18e04@nixpkgs.nixlore.dev>
In-Reply-To: <472322@nixpkgs.nixlore.dev>
References: <472322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472322/commits/b328b9d18e04d1fe13dd2553e83ba5ee3b537301
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Symlinks under bin are not wrapped by wrapGAppsHook3,
so we manually wrap them to ensure proper environment setup.
---
 pkgs/by-name/zo/zotero-beta/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 771b3a9665cd..a8b3399176d2 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -94,8 +94,6 @@ stdenv.mkDerivation rec {
     # Copy package contents to the output directory
     mkdir -p "$prefix/usr/lib/zotero-bin-${version}"
     cp -r * "$prefix/usr/lib/zotero-bin-${version}"
-    mkdir -p "$out/bin"
-    ln -s "$prefix/usr/lib/zotero-bin-${version}/zotero" "$out/bin/"
 
     # Replace bundled shared libraries with system-provided ones
     for path in ${firefox-esr}/lib/firefox ${nspr}/lib ${nss}/lib; do
@@ -121,21 +119,16 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    for executable in \
-      zotero-bin plugin-container updater vaapitest \
-      minidump-analyzer glxtest
-    do
-      if [ -e "$out/usr/lib/zotero-bin-${version}/$executable" ]; then
-        patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-          "$out/usr/lib/zotero-bin-${version}/$executable"
-      fi
-    done
     find . -executable -type f -exec \
-      patchelf --set-rpath "$libPath" \
-        "$out/usr/lib/zotero-bin-${version}/{}" \;
+      patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        "$out/usr/lib/zotero-bin-${version}/{}" \
+        --set-rpath "$libPath" \;
 
     patchelf --add-needed libGL.so.1 --add-needed libEGL.so.1 \
       "$out/usr/lib/zotero-bin-${version}/zotero-bin"
+
+    makeWrapper $out/usr/lib/zotero-bin-${version}/zotero $out/bin/zotero \
+      ''${gappsWrapperArgs[@]}
   '';
 
   meta = {
