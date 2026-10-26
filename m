From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openttd-ttf: clean up build, add passthru.tests
Date: Mon, 26 Oct 2026 15:30:18 +0000
Message-ID: <579274.patch.9c7db6e0f026@nixpkgs.nixlore.dev>
In-Reply-To: <579274@nixpkgs.nixlore.dev>
References: <579274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579274/commits/9c7db6e0f026034df0cf6e9b885ad11cb29530f3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the readme, build.sh is legacy
---
 pkgs/by-name/op/openttd-ttf/package.nix | 29 ++++++++++++++++---------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/openttd-ttf/package.nix b/pkgs/by-name/op/openttd-ttf/package.nix
index e8d445e88d46..dc0dfb581177 100644
--- a/pkgs/by-name/op/openttd-ttf/package.nix
+++ b/pkgs/by-name/op/openttd-ttf/package.nix
@@ -3,7 +3,9 @@
   stdenvNoCC,
   fetchFromGitHub,
   python3,
+  openttd,
   installFonts,
+  doCheck ? false,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -20,34 +22,41 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     installFonts
     (python3.withPackages (
-      pp: with pp; [
+      pp:
+      with pp;
+      [
         fontforge
         pillow
         setuptools
       ]
+      ++ lib.optionals (finalAttrs.finalPackage.doCheck) [
+        fonttools
+      ]
     ))
   ];
 
-  postPatch = ''
-    chmod a+x build.sh
-    # Test requires openttd source and an additional python module, doesn't seem worth it
-    substituteInPlace build.sh \
-      --replace-fail "python3 checkOpenTTDStrings.py ../openttd/src/lang" ""
-    patchShebangs --build build.sh
-  '';
-
   buildPhase = ''
     runHook preBuild
-    ./build.sh
+    # The font files already exist, force a rebuild
+    make --always-make
     runHook postBuild
   '';
 
+  inherit doCheck;
+  checkPhase = lib.optionalString (finalAttrs.finalPackage.doCheck) ''
+    runHook preCheck
+    python3 checkOpenTTDStrings.py ${openttd.src}/src/lang
+    runHook postCheck
+  '';
+
   installPhase = ''
     runHook preInstall
 
     runHook postInstall
   '';
 
+  passthru.tests.withCheck = finalAttrs.finalPackage.overrideAttrs { doCheck = true; };
+
   meta = {
     homepage = "https://github.com/OpenTTD/OpenTTD-TTF";
     changelog = "https://github.com/OpenTTD/OpenTTD-TTF/releases/tag/${finalAttrs.version}";
