From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openmvg: cleanup
Date: Mon, 06 Oct 2025 12:19:59 +0000
Message-ID: <449115.patch.741ed8e4149a@nixpkgs.nixlore.dev>
In-Reply-To: <449115@nixpkgs.nixlore.dev>
References: <449115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449115/commits/741ed8e4149a7296c4627b96dd9341437d56ba65
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmvg/package.nix | 30 +++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/openmvg/package.nix b/pkgs/by-name/op/openmvg/package.nix
index c4cf862a4730..a412cfaafa25 100644
--- a/pkgs/by-name/op/openmvg/package.nix
+++ b/pkgs/by-name/op/openmvg/package.nix
@@ -22,14 +22,14 @@
   enableDocs ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "2.1";
   pname = "openmvg";
 
   src = fetchFromGitHub {
     owner = "openmvg";
     repo = "openmvg";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-vG+tW9Gl/DAUL8DeY+rJVDJH/oMPH3XyZMUgzjtwFv0=";
   };
 
@@ -60,15 +60,17 @@ stdenv.mkDerivation rec {
 
   # flann is missing because the lz4 dependency isn't propagated: https://github.com/openMVG/openMVG/issues/1265
   cmakeFlags = [
-    "-DOpenMVG_BUILD_EXAMPLES=${if enableExamples then "ON" else "OFF"}"
-    "-DOpenMVG_BUILD_DOC=${if enableDocs then "ON" else "OFF"}"
-    "-DTARGET_ARCHITECTURE=generic"
-    "-DCLP_INCLUDE_DIR_HINTS=${lib.getDev clp}/include"
-    "-DCOINUTILS_INCLUDE_DIR_HINTS=${lib.getDev coin-utils}/include"
-    "-DLEMON_INCLUDE_DIR_HINTS=${lib.getDev lemon-graph}/include"
-    "-DOSI_INCLUDE_DIR_HINTS=${lib.getDev osi}/include"
+    (lib.cmakeBool "OpenMVG_BUILD_EXAMPLES" enableExamples)
+    (lib.cmakeBool "OpenMVG_BUILD_DOC" enableDocs)
+    (lib.cmakeFeature "TARGET_ARCHITECTURE" "generic")
+    (lib.cmakeFeature "CLP_INCLUDE_DIR_HINTS" "${lib.getDev clp}/include")
+    (lib.cmakeFeature "COINUTILS_INCLUDE_DIR_HINTS" "${lib.getDev coin-utils}/include")
+    (lib.cmakeFeature "LEMON_INCLUDE_DIR_HINTS" "${lib.getDev lemon-graph}/include")
+    (lib.cmakeFeature "OSI_INCLUDE_DIR_HINTS" "${lib.getDev osi}/include")
   ]
-  ++ lib.optional enableShared "-DOpenMVG_BUILD_SHARED=ON";
+  ++ lib.optionals enableShared [
+    (lib.cmakeBool "OpenMVG_BUILD_SHARED" true)
+  ];
 
   cmakeDir = "./src";
 
@@ -83,14 +85,18 @@ stdenv.mkDerivation rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
     description = "Library for computer-vision scientists and targeted for the Multiple View Geometry community";
     homepage = "https://openmvg.readthedocs.io/en/latest/";
+    downloadPage = "https://github.com/openMVG/openMVG";
+    changelog = "https://github.com/openMVG/openMVG/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mpl20;
     platforms = lib.platforms.unix;
+    badPlatforms = [
+      "x86_64-darwin"
+    ];
     maintainers = with lib.maintainers; [
       mdaiter
       bouk
     ];
   };
-}
+})
