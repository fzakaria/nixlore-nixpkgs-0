From: "Sebastian Kowalak" <contact+nix@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zotero: fix darwin code signing
Date: Mon, 02 Nov 2026 09:47:41 +0000
Message-ID: <582165.patch.63b3f664cfd6@nixpkgs.nixlore.dev>
In-Reply-To: <582165@nixpkgs.nixlore.dev>
References: <582165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582165/commits/63b3f664cfd67d061bb5d655d8810a760aff6e74
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the darwin sandbox /usr/bin/codesign is blocked, replace with
darwin.sigtool. Sign individual Mach-O files instead of the complete app
bundle (which sigtool does not support).

Upstream uses --force --sign - on the bundled Firefox helpers, creating
an "ad-hoc" signature without an identity. Preserve that step so the
Firefox helpers can still load the Zotero libraries.
---
 pkgs/by-name/zo/zotero/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 9cfa875b7daf..edd06c185b4c 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -259,6 +259,10 @@ buildNpmPackage (finalAttrs: {
     ; do
       sed -i -E "s|it(\([\"']$test.*[\"'])|it.skip\1|" test/tests/*.js
     done
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace app/build.sh \
+      --replace-fail 'xargs -0 /usr/bin/codesign --force --sign -' 'xargs -0 -I {} true'
   '';
 
   buildPhase =
@@ -301,6 +305,17 @@ buildNpmPackage (finalAttrs: {
       ./app/build.sh -d "$build_dir" -c release -s \
         ${if stdenv.hostPlatform.isDarwin then "-p m" else "-p l -a ${zoteroArch stdenv.hostPlatform}"}
 
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      while IFS= read -r -d $'\0' helper; do
+        while IFS= read -r -d $'\0' binary; do
+          if isMachO "$binary"; then
+            ${lib.getExe' darwin.sigtool "codesign"} --force --sign - "$binary"
+          fi
+        done < <(find "$helper" -type f -print0)
+      done < <(find app/staging/Zotero.app/Contents/MacOS -maxdepth 1 -name '*.app' ! -name updater.app -print0)
+    ''
+    + ''
       runHook postBuild
     '';
 
