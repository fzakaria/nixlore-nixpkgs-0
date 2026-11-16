From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opensupaplex: modernize
Date: Mon, 16 Nov 2026 18:02:03 +0000
Message-ID: <589112.patch.b153c4ec95a9@nixpkgs.nixlore.dev>
In-Reply-To: <589112@nixpkgs.nixlore.dev>
References: <589112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589112/commits/b153c4ec95a99990ee3f4923055d8e43e8661c68
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensupaplex/package.nix | 66 +++++++++++++++++-------
 1 file changed, 47 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/op/opensupaplex/package.nix b/pkgs/by-name/op/opensupaplex/package.nix
index 6cfea941a70d..d52d077ac5e6 100644
--- a/pkgs/by-name/op/opensupaplex/package.nix
+++ b/pkgs/by-name/op/opensupaplex/package.nix
@@ -2,17 +2,23 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  testers,
-  opensupaplex,
   SDL2,
   SDL2_mixer,
   desktopToDarwinBundle,
+  nix-update-script,
+  ruby,
+  runCommand,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opensupaplex";
   version = "7.2.2";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "sergiou87";
     repo = "open-supaplex";
@@ -21,7 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
+    # LC_UUID is non-deterministic on Darwin
     ./reproducible-build.patch
+    # nixpkgs SDL2_mixer has no framework layout
     ./darwin.patch
   ];
 
@@ -34,22 +42,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ SDL2_mixer ];
 
-  enableParallelBuilding = true;
+  makeFlags = [
+    "-C"
+    "linux"
+  ];
 
   env.NIX_CFLAGS_COMPILE = toString [
     "-DFILE_DATA_PATH=${placeholder "out"}/lib/opensupaplex"
     "-DFILE_FHS_XDG_DIRS"
   ];
 
-  preBuild = ''
-    # Makefile is located in this directory
-    pushd linux
-  '';
-
-  postBuild = ''
-    popd
-  '';
-
   installPhase = ''
     runHook preInstall
 
@@ -63,21 +65,47 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = opensupaplex;
-    command = "opensupaplex --help";
-    version = "v${finalAttrs.version}";
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
+  enableParallelBuilding = true;
   # Strip only the main binary, not the data files which would corrupt them.
   stripExclude = [ "lib/opensupaplex/*" ];
 
+  versionCheckProgramArg = "--help";
+
+  passthru = {
+    tests.demos =
+      runCommand "opensupaplex-demos"
+        {
+          env = {
+            SDL_AUDIODRIVER = "dummy";
+            SDL_VIDEODRIVER = "dummy";
+          };
+          nativeBuildInputs = [
+            ruby
+            writableTmpDirAsHomeHook
+          ];
+        }
+        ''
+          cd ${finalAttrs.src}/tests
+          ruby run-tests.rb ${lib.getExe finalAttrs.finalPackage}
+          touch $out
+        '';
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Decompilation of Supaplex in C and SDL";
     homepage = "https://github.com/sergiou87/open-supaplex";
     changelog = "https://github.com/sergiou87/open-supaplex/blob/master/changelog/v${finalAttrs.version}.txt";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Only
+        mit
+      ];
+    maintainers = with lib.maintainers; [ keenanweaver ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "opensupaplex";
   };
