From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pymediainfo: fix build
Date: Sat, 14 Nov 2026 09:48:12 +0000
Message-ID: <588048.patch.df510c8c0ced@nixpkgs.nixlore.dev>
In-Reply-To: <588048@nixpkgs.nixlore.dev>
References: <588048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588048/commits/df510c8c0ced49dbe22056b815364f4442b11a11
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymediainfo/default.nix     | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
index 0d3113a7ca90..3dc6440f5054 100644
--- a/pkgs/development/python-modules/pymediainfo/default.nix
+++ b/pkgs/development/python-modules/pymediainfo/default.nix
@@ -5,7 +5,7 @@
   buildPythonPackage,
   libmediainfo,
   pdm-backend,
-  pytest,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -31,12 +31,20 @@ buildPythonPackage rec {
   build-system = [ pdm-backend ];
 
   nativeCheckInputs = [
-    pytest
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    py.test -k 'not test_parse_url' tests
-  '';
+  disabledTests = [
+    # Disabled upstream due to bug in MediaInfo 26.10
+    # See: https://github.com/sbraz/pymediainfo/blob/master/tests/test_pymediainfo.py#L236
+    # See: https://github.com/MediaArea/MediaInfoLib/pull/2744
+    # TODO: Remove this once MediaInfo 26.10 is no longer used in Nixpkgs
+    "test_parse_cover_data"
+  ]
+  ++ lib.optionals stdenv.buildPlatform.isDarwin [
+    # Cannot open a socket on darwin
+    "test_parse_url"
+  ];
 
   pythonImportsCheck = [ "pymediainfo" ];
 
