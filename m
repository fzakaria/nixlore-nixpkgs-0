From: "0xSA7" <salehdiaaahmed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coulomb: fix wrapper injection, missing GUI icons, and add co-maintainer
Date: Mon, 01 Jun 2026 08:37:21 +0000
Message-ID: <526664.patch.b858e5f918bd@nixpkgs.nixlore.dev>
In-Reply-To: <526664@nixpkgs.nixlore.dev>
References: <526664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526664/commits/b858e5f918bd0a5cc4767e1a31ec7065ad3950b5
X-GitHub-Login: 0xSA7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coulomb/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/coulomb/package.nix b/pkgs/by-name/co/coulomb/package.nix
index 62ebb35f1ce8..66705cdd84e2 100644
--- a/pkgs/by-name/co/coulomb/package.nix
+++ b/pkgs/by-name/co/coulomb/package.nix
@@ -16,6 +16,8 @@
   gdk-pixbuf,
   atk,
   cairo,
+  adwaita-icon-theme,
+  librsvg,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     atk
     cairo
+    adwaita-icon-theme
+    librsvg
   ];
 
   mitmCache = gradle.fetchDeps {
@@ -75,14 +79,15 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r app/build/resources/main/icons/vector/* $out/share/icons/
     cp app/build/resources/main/icons/vector/light/coulomb.svg $out/share/icons/hicolor/scalable/apps/io.github.hamza_algohary.Coulomb.svg
 
-    makeWrapper ${jdk21_headless}/bin/java $out/bin/coulomb \
-      --add-flags "-Djava.library.path=${lib.makeLibraryPath finalAttrs.buildInputs}" \
-      --add-flags "-jar $out/share/coulomb/app-all.jar" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
-      ''${gappsWrapperArgs[@]}
-
     runHook postInstall
   '';
+  postFixup = ''
+    makeWrapper ${jdk21_headless}/bin/java $out/bin/coulomb \
+    --add-flags "-Djava.library.path=${lib.makeLibraryPath finalAttrs.buildInputs}" \
+    --add-flags "-jar $out/share/coulomb/app-all.jar" \
+    --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
+    ''${gappsWrapperArgs[@]}
+  '';
 
   passthru.updateScript = nix-update-script { };
 
@@ -90,7 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple and beautiful circuit simulator app";
     homepage = "https://github.com/hamza-algohary/Coulomb";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ thtrf ];
+    maintainers = with lib.maintainers; [
+      thtrf
+      _0xSA7
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "coulomb";
   };
