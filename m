From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] supertuxkart: fix darwin build
Date: Sat, 16 May 2026 12:51:28 +0000
Message-ID: <520901.patch.684644e7fd03@nixpkgs.nixlore.dev>
In-Reply-To: <520901@nixpkgs.nixlore.dev>
References: <520901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520901/commits/684644e7fd037abdbbc7d0f85a689c1ea62ed6a7
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supertuxkart/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
index 39b16f158231..1f1f5b75d474 100644
--- a/pkgs/by-name/su/supertuxkart/package.nix
+++ b/pkgs/by-name/su/supertuxkart/package.nix
@@ -110,10 +110,10 @@ stdenv.mkDerivation (finalAttrs: {
       freetype
       libjpeg
       libpng
-      libx11
       harfbuzz
       wiiuse
     ]
+    ++ lib.optional stdenv.hostPlatform.isLinux libx11
     ++ lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) libopenglrecorder
     ++ lib.optional stdenv.hostPlatform.isLinux openal
     ++ lib.optional stdenv.hostPlatform.isDarwin libsamplerate
@@ -137,11 +137,16 @@ stdenv.mkDerivation (finalAttrs: {
     "-include stdexcept"
   ];
 
-  # Extract binary from built app bundle
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/bin
-    mv $out/{supertuxkart.app/Contents/MacOS,bin}/supertuxkart
-    rm -rf $out/supertuxkart.app
+    app=$out/Applications/SuperTuxKart.app
+
+    mkdir -p "$out"/{bin,Applications}
+    mv "$out/supertuxkart.app" "$app"
+
+    cp "$app/Contents/MacOS/supertuxkart" \
+      "$out/bin/supertuxkart"
+    ln -sfn "$out/share/supertuxkart/data" \
+      "$app/Contents/Resources/data"
   '';
 
   # Obtain the assets directly from the fetched store path, to avoid duplicating assets across multiple engine builds
@@ -149,6 +154,11 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/supertuxkart \
       --set-default SUPERTUXKART_ASSETS_DIR "${assets}" \
       --set-default SUPERTUXKART_DATADIR "$out/share/supertuxkart"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # patch the copy inside the app bundle so launching via Finder works.
+    cp $out/bin/supertuxkart \
+      $out/Applications/SuperTuxKart.app/Contents/MacOS/supertuxkart
   '';
 
   meta = {
@@ -166,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
       philocalyst
       SchweGELBin
     ];
-    platforms = with lib.platforms; unix;
+    platforms = lib.platforms.all;
     changelog = "https://github.com/supertuxkart/stk-code/blob/${finalAttrs.version}/CHANGELOG.md";
   };
 })
