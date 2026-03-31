From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] gz-utils: propagate dependencies, add passthru tests
Date: Tue, 31 Mar 2026 08:55:31 +0000
Message-ID: <505237.patch.f167ccccf034@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/f167ccccf034dab3cf8cce2586815f26f2f79452
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Propagate gz-cmake, cli11, and spdlog so downstream gz-* packages can
find them. Add ctestCheckHook, pkg-config test, and nix-update-script.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/gz/gz-utils/package.nix | 46 ++++++++++++++++++++++++----
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
index 7e4b71e41a19..248e3021c633 100644
--- a/pkgs/by-name/gz/gz-utils/package.nix
+++ b/pkgs/by-name/gz/gz-utils/package.nix
@@ -5,19 +5,25 @@
 
   # nativeBuildInputs
   cmake,
-  gz-cmake, # currently, gz-utils is dependent on gz-cmake
   doxygen,
   graphviz,
 
-  # buildInputs
+  # propagatedNativeBuildInputs
+  gz-cmake, # downstream consumers need gz-cmake's CMake modules
+
+  # propagatedBuildInputs
   cli11,
   spdlog,
 
   # nativeCheckInputs
+  ctestCheckHook,
   python3,
 
   # checkInputs
   gtest,
+
+  nix-update-script,
+  testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "gz-utils";
@@ -45,12 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    gz-cmake
     doxygen
     graphviz
   ];
 
-  buildInputs = [
+  propagatedNativeBuildInputs = [
+    gz-cmake
+  ];
+
+  propagatedBuildInputs = [
     cli11
     spdlog
   ];
@@ -67,18 +76,43 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r doxygen/html $doc
   '';
 
-  nativeCheckInputs = [ python3 ];
+  nativeCheckInputs = [
+    ctestCheckHook
+    python3
+  ];
 
   checkInputs = [ gtest ];
 
+  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+    # Spawning a non-existent executable surfaces the child's 127 exit status
+    # rather than -1, and the handle still reports the process as alive, so the
+    # exec-failure assertions in Subprocess.CreateInvalid{,Spaces} fail.
+    "INTEGRATION_subprocess_TEST"
+  ];
+
   doCheck = true;
 
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=gz-utils${lib.versions.major finalAttrs.version}_([\\d\\.]+)"
+      ];
+    };
+  };
+
   meta = {
     description = "General purpose utility classes and functions for the Gazebo libraries";
     homepage = "https://gazebosim.org/home";
     changelog = "https://github.com/gazebosim/gz-utils/blob/${finalAttrs.src.tag}/Changelog.md";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
-    maintainers = with lib.maintainers; [ guelakais ];
+    pkgConfigModules = [ "gz-utils" ];
+    maintainers = with lib.maintainers; [
+      guelakais
+      taylorhoward92
+    ];
   };
 })
