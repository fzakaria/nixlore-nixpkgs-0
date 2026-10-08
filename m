From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thrift: tweak the parent commit to avoid extra rebuilds
Date: Thu, 08 Oct 2026 06:46:10 +0000
Message-ID: <571623.patch.acc98c030d76@nixpkgs.nixlore.dev>
In-Reply-To: <571623@nixpkgs.nixlore.dev>
References: <571623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571623/commits/acc98c030d76cfc1a999cf905fb1c13638c39ebd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hate the way nixfmt does this, but what can I do.
---
 pkgs/by-name/th/thrift/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index 3ea420825628..a2c19935a86c 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -27,11 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+o/2exHsunjQBGjXrNQ1pQ5TKV53++qCxIMeVyOh5QY=";
   };
 
-  postPatch = lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
-    # Compiling the tests doesn't work for cross builds.
-    substituteInPlace lib/py/CMakeLists.txt \
-      --replace-fail 'COMMAND ''${THRIFT_COMPILER} --gen py test/test_thrift_file/TestServer.thrift' ""
-  '';
+  postPatch =
+    if finalAttrs.finalPackage.doCheck then
+      null
+    else
+      ''
+        # Compiling the tests doesn't work for cross builds.
+        substituteInPlace lib/py/CMakeLists.txt \
+          --replace-fail 'COMMAND ''${THRIFT_COMPILER} --gen py test/test_thrift_file/TestServer.thrift' ""
+      '';
 
   # Workaround to make the Python wrapper not drop this package:
   # pythonFull.buildEnv.override { extraLibs = [ thrift ]; }
@@ -82,8 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
     # FIXME: Fails to link in static mode with undefined reference to
     # `boost::unit_test::unit_test_main(bool (*)(), int, char**)'
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     # Building tutorials requires running thrift.
-    (lib.cmakeBool "BUILD_TUTORIALS" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
+    (lib.cmakeBool "BUILD_TUTORIALS" false)
   ];
 
   disabledTests = [
