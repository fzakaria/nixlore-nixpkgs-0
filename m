From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librealsense: modernize
Date: Sun, 04 Oct 2026 07:10:42 +0000
Message-ID: <570082.patch.975f94092c32@nixpkgs.nixlore.dev>
In-Reply-To: <570082@nixpkgs.nixlore.dev>
References: <570082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570082/commits/975f94092c32ff75257466b52d91f1a08882f24c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/librealsense/package.nix | 26 +++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/librealsense/package.nix b/pkgs/by-name/li/librealsense/package.nix
index 801a0eed6991..33d62a7e5008 100644
--- a/pkgs/by-name/li/librealsense/package.nix
+++ b/pkgs/by-name/li/librealsense/package.nix
@@ -20,6 +20,7 @@
   libGLU,
   curl,
   v4l-utils,
+  testers,
   cudaSupport ? config.cudaSupport,
   cudaPackages ? { },
   enablePython ? false,
@@ -106,16 +107,17 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DBUILD_EXAMPLES=${lib.boolToString enableExamples}"
-    "-DBUILD_GRAPHICAL_EXAMPLES=${lib.boolToString enableGUI}"
-    "-DBUILD_GLSL_EXTENSIONS=${lib.boolToString enableGUI}"
-    "-DCHECK_FOR_UPDATES=OFF" # activated by BUILD_GRAPHICAL_EXAMPLES, will make it download and compile libcurl
+    (lib.cmakeBool "BUILD_EXAMPLES" enableExamples)
+    (lib.cmakeBool "BUILD_GRAPHICAL_EXAMPLES" enableGUI)
+    (lib.cmakeBool "BUILD_GLSL_EXTENSIONS" enableGUI)
+    # activated by BUILD_GRAPHICAL_EXAMPLES, will make it download and compile libcurl
+    (lib.cmakeBool "CHECK_FOR_UPDATES" false)
   ]
   ++ lib.optionals enablePython [
-    "-DBUILD_PYTHON_BINDINGS:bool=true"
-    "-DXXNIX_PYTHON_SITEPACKAGES=${placeholder "out"}/${pythonPackages.python.sitePackages}"
+    (lib.cmakeBool "BUILD_PYTHON_BINDINGS" true)
+    (lib.cmakeFeature "XXNIX_PYTHON_SITEPACKAGES" "${placeholder "out"}/${pythonPackages.python.sitePackages}")
   ]
-  ++ lib.optional cudaSupport "-DBUILD_WITH_CUDA:bool=true";
+  ++ lib.optionals cudaSupport [ (lib.cmakeBool "BUILD_WITH_CUDA" true) ];
 
   # ensure python package contains its __init__.py. for some reason the install
   # script does not do this, and it's questionable if intel knows it should be
@@ -187,14 +189,24 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     cp ../wrappers/python/pyrealsense2/__init__.py $out/${pythonPackages.python.sitePackages}/pyrealsense2
   '';
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+    cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "realsense2" ];
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "Cross-platform library for Intel® RealSense™ depth cameras (D400 series and the SR300)";
     homepage = "https://github.com/realsenseai/librealsense";
+    changelog = "https://github.com/realsenseai/librealsense/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       brian-dawn
       pbsds
     ];
+    pkgConfigModules = [ "realsense2" ];
     platforms = lib.platforms.unix;
     mainProgram = if enableGUI then "realsense-viewer" else "rs-enumerate-devices";
   };
