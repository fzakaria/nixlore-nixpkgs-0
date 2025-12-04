From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gz-cmake: 4.2.0 -> 5.0.0
Date: Thu, 04 Dec 2025 08:50:49 +0000
Message-ID: <467775.patch.37f4d3356794@nixpkgs.nixlore.dev>
In-Reply-To: <467775@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775/commits/37f4d335679494a69f48282d86d9d07992d07143
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-cmake/package.nix | 29 +++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
index c5995dae8250..34d9fefd9806 100644
--- a/pkgs/by-name/gz/gz-cmake/package.nix
+++ b/pkgs/by-name/gz/gz-cmake/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  cppcheck,
   doxygen,
   graphviz,
   pkg-config,
@@ -10,7 +11,7 @@
   nix-update-script,
 }:
 let
-  version = "4.2.0";
+  version = "5.0.0";
   versionPrefix = "gz-cmake${lib.versions.major version}";
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -21,33 +22,42 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gazebosim";
     repo = "gz-cmake";
     tag = "${versionPrefix}_${finalAttrs.version}";
-    hash = "sha256-+bMOcGWfcwPhxR9CBp4iH02CZC4oplCjsTDpPDsDnSs=";
+    hash = "sha256-XF7oglj9Xr6F8a+6uowrY5a040yl4FZlFfW/Y0BJwOs=";
   };
 
   postPatch = ''
     patchShebangs examples/test_c_child_requires_c_no_deps.bash
-    substituteInPlace examples/CMakeLists.txt --replace-fail \
-      "$""{CMAKE_INSTALL_LIBDIR}" "${if stdenv.hostPlatform.isDarwin then "lib" else "lib64"}"
+    substituteInPlace examples/CMakeLists.txt \
+    --replace-fail "$""{CMAKE_INSTALL_LIBDIR}" "${
+      if stdenv.hostPlatform.isDarwin then "lib" else "lib64"
+    }"
   '';
 
   nativeBuildInputs = [
     cmake
+    cppcheck
     doxygen
     graphviz
     pkg-config
+    python3
   ];
 
+  doBuildExamples = false;
+
   cmakeFlags = [
     (lib.cmakeBool "BUILDSYSTEM_TESTING" finalAttrs.doCheck)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+    (lib.cmakeBool "BUILD_EXAMPLES" finalAttrs.doBuildExamples)
   ];
 
-  nativeCheckInputs = [ python3 ];
-
   doCheck = true;
 
-  # Extract the version by matching the tag's prefix.
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
+  passthru = {
+    # bulk updater selects wrong tag
+    skipBulkUpdates = true;
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=gz-cmake(.*)" ];
+    };
   };
 
   meta = {
@@ -57,5 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ guelakais ];
+    badPlatforms = lib.platforms.darwin; # hard replicable building error
   };
 })
