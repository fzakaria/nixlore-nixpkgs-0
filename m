From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libe57format: simplify using upstream commit "Allow external googletest"
Date: Sun, 23 Aug 2026 21:57:22 +0000
Message-ID: <555869.patch.ac8d2ede3ce5@nixpkgs.nixlore.dev>
In-Reply-To: <555869@nixpkgs.nixlore.dev>
References: <555869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555869/commits/ac8d2ede3ce5c1b6894d5ebabcfc4304272c8673
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/asmaloney/libE57Format/commit/ad54a32b22d4df96f569f667610f4a883c8f51ff

Assisted-by: Claude Opus 5.5 in Zoo Code.
---
 pkgs/by-name/li/libe57format/package.nix | 26 ++++++++++++++----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libe57format/package.nix b/pkgs/by-name/li/libe57format/package.nix
index 8ced26b9c581..c0bc37e69563 100644
--- a/pkgs/by-name/li/libe57format/package.nix
+++ b/pkgs/by-name/li/libe57format/package.nix
@@ -19,11 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-HzlQ9Jy/Nx9X7OMx7Hcu4rgxBRCDtDcnySK9aHWSv7Y=";
   };
 
-  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
-    rmdir test/extern/googletest
-    ln -s ${gtest.src} test/extern/googletest
-  '';
-
   # Repository of E57 files used for testing.
   libE57Format-test-data_src = fetchFromGitHub {
     owner = "asmaloney";
@@ -40,19 +35,28 @@ stdenv.mkDerivation (finalAttrs: {
     xercesc
   ];
 
+  checkInputs = [
+    gtest
+  ];
+
   cmakeFlags = [
     # Without this, LTO will be enabled, which seems to cause
     # errors when consumers try to link the `.a` file, see:
     #     https://github.com/asmaloney/libE57Format/pull/313#issuecomment-2907797367
     "-DE57_RELEASE_LTO=OFF"
     # See https://github.com/asmaloney/libE57Format/blob/9372bdea8db2cc0c032a08f6d655a53833d484b8/test/README.md
-    (
-      if finalAttrs.finalPackage.doCheck then
+  ]
+  ++ (
+    if finalAttrs.finalPackage.doCheck then
+      [
         "-DE57_TEST_DATA_PATH=${finalAttrs.libE57Format-test-data_src}"
-      else
-        "-DE57_BUILD_TEST=OFF"
-    )
-  ];
+        # Use nixpkgs' gtest instead of the (empty)
+        # `test/extern/googletest` submodule.
+        "-DE57_USE_EXTERNAL_GTEST=ON"
+      ]
+    else
+      [ "-DE57_BUILD_TEST=OFF" ]
+  );
 
   doCheck = true;
 
