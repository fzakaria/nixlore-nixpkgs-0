From: "Masato" <tael43@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ardour: fix darwin eval and formatting
Date: Sun, 22 Mar 2026 07:33:13 +0000
Message-ID: <502132.patch.2cbc4ef28bb9@nixpkgs.nixlore.dev>
In-Reply-To: <502132@nixpkgs.nixlore.dev>
References: <502132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502132/commits/2cbc4ef28bb9919b94e757c6e041aad908bbe6bd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ardour/ardour-lv2-stack.nix   |  7 +-
 pkgs/by-name/ar/ardour/package.nix            | 93 +++++++++----------
 .../ar/ardour/vamp-plugin-sdk-darwin.nix      |  3 +-
 3 files changed, 54 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/ar/ardour/ardour-lv2-stack.nix b/pkgs/by-name/ar/ardour/ardour-lv2-stack.nix
index cf504de05ba0..8c693769b032 100644
--- a/pkgs/by-name/ar/ardour/ardour-lv2-stack.nix
+++ b/pkgs/by-name/ar/ardour/ardour-lv2-stack.nix
@@ -19,7 +19,12 @@ let
       meta ? { },
     }:
     stdenv.mkDerivation {
-      inherit pname version buildInputs meta;
+      inherit
+        pname
+        version
+        buildInputs
+        meta
+        ;
 
       src = fetchurl {
         inherit url hash;
diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 4d662505bf10..5275183dde69 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -10,10 +10,10 @@
   aubio,
   boost,
   cairomm,
+  cctools,
   cppunit,
   curl,
   curlMinimal,
-  darwin,
   dbus,
   doxygen,
   ffmpeg,
@@ -105,27 +105,27 @@ let
   commonPatches = [
     ./as-flags.patch
     ./default-plugin-search-paths.patch
-  ] ++ lib.optional isDarwin ./arm64-fix.patch;
-
-  commonPostPatch =
-    ''
-      printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "${version}"; const char* date = ""; }\n' > libs/ardour/revision.cc
-    ''
-    + lib.optionalString (!isDarwin) ''
-      sed 's|/usr/include/libintl.h|${glibc.dev}/include/libintl.h|' -i wscript
-    ''
-    + ''
-      patchShebangs ./tools/
-      substituteInPlace libs/ardour/video_tools_paths.cc \
-        --replace-fail 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
-        --replace-fail 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
-    ''
-    + lib.optionalString isDarwin ''
-      substituteInPlace wscript \
-        --replace "rev, rev_date = fetch_tarball_revision_date()" "rev, rev_date = '${version}', 'unknown'" \
-        --replace "rev, rev_date = fetch_git_revision_date()" "rev, rev_date = '${version}', 'unknown'"
-      chmod +x waf
-    '';
+  ]
+  ++ lib.optional isDarwin ./arm64-fix.patch;
+
+  commonPostPatch = ''
+    printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "${version}"; const char* date = ""; }\n' > libs/ardour/revision.cc
+  ''
+  + lib.optionalString (!isDarwin) ''
+    sed 's|/usr/include/libintl.h|${glibc.dev}/include/libintl.h|' -i wscript
+  ''
+  + ''
+    patchShebangs ./tools/
+    substituteInPlace libs/ardour/video_tools_paths.cc \
+      --replace-fail 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
+      --replace-fail 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
+  ''
+  + lib.optionalString isDarwin ''
+    substituteInPlace wscript \
+      --replace "rev, rev_date = fetch_tarball_revision_date()" "rev, rev_date = '${version}', 'unknown'" \
+      --replace "rev, rev_date = fetch_git_revision_date()" "rev, rev_date = '${version}', 'unknown'"
+    chmod +x waf
+  '';
 
   commonMeta = {
     description = "Multi-track hard disk recording software";
@@ -252,30 +252,29 @@ let
       LINKFLAGS = "-lpthread";
     };
 
-    postInstall =
-      ''
-        install -vDm 644 "build/gtk2_ardour/ardour.xml" \
-          -t "$out/share/mime/packages"
-        install -vDm 644 "build/gtk2_ardour/ardour${majorVersion}.desktop" \
-          -t "$out/share/applications"
-        for size in 16 22 32 48 256 512; do
-          install -vDm 644 "gtk2_ardour/resources/Ardour-icon_''${size}px.png" \
-            "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour${majorVersion}.png"
-        done
-        install -vDm 644 "ardour.1"* -t "$out/share/man/man1"
-
-        mkdir -p "$out/share/ardour${majorVersion}/media"
-        cp -rp ${bundledContent}/. "$out/share/ardour${majorVersion}/media"
-      ''
-      + lib.optionalString videoSupport ''
-        wrapProgram "$out/bin/ardour${majorVersion}" \
-          --prefix PATH : "${
-            lib.makeBinPath [
-              harvid
-              xjadeo
-            ]
-          }"
-      '';
+    postInstall = ''
+      install -vDm 644 "build/gtk2_ardour/ardour.xml" \
+        -t "$out/share/mime/packages"
+      install -vDm 644 "build/gtk2_ardour/ardour${majorVersion}.desktop" \
+        -t "$out/share/applications"
+      for size in 16 22 32 48 256 512; do
+        install -vDm 644 "gtk2_ardour/resources/Ardour-icon_''${size}px.png" \
+          "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour${majorVersion}.png"
+      done
+      install -vDm 644 "ardour.1"* -t "$out/share/man/man1"
+
+      mkdir -p "$out/share/ardour${majorVersion}/media"
+      cp -rp ${bundledContent}/. "$out/share/ardour${majorVersion}/media"
+    ''
+    + lib.optionalString videoSupport ''
+      wrapProgram "$out/bin/ardour${majorVersion}" \
+        --prefix PATH : "${
+          lib.makeBinPath [
+            harvid
+            xjadeo
+          ]
+        }"
+    '';
 
     meta = commonMeta;
   };
@@ -395,7 +394,7 @@ let
     dontPatchShebangs = true;
 
     nativeBuildInputs = [
-      darwin.cctools
+      cctools
       file
       makeWrapper
       python3
diff --git a/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix b/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix
index 150af0d8bf0a..8415fd037771 100644
--- a/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix
+++ b/pkgs/by-name/ar/ardour/vamp-plugin-sdk-darwin.nix
@@ -32,7 +32,8 @@ stdenv.mkDerivation rec {
     "PLUGIN_EXT=.dylib"
     "VAMP_HOSTSDK_DYNAMIC_EXTENSION=.dylib"
     "VAMP_SDK_DYNAMIC_EXTENSION=.dylib"
-  ] ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "-o test";
+  ]
+  ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "-o test";
 
   postInstall = ''
     for dylib in "$out"/lib/*.so; do
