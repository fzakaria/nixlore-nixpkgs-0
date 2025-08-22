From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python3Packages.zcc-helper: 3.5.2 -> 3.6
Date: Fri, 22 Aug 2025 00:47:57 +0000
Message-ID: <435726.patch.e0a11f197072@nixpkgs.nixlore.dev>
In-Reply-To: <435726@nixpkgs.nixlore.dev>
References: <435726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435726/commits/e0a11f197072707040a556f31d68522f0c93afd7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bitbucket.org/mark_hannon/zcc/branches/compare/release_3.6%0Drelease_3.5.2
---
 .../development/python-modules/zcc-helper/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/zcc-helper/default.nix b/pkgs/development/python-modules/zcc-helper/default.nix
index a53b5f032f71..2a12bb60cb67 100644
--- a/pkgs/development/python-modules/zcc-helper/default.nix
+++ b/pkgs/development/python-modules/zcc-helper/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "zcc-helper";
-  version = "3.5.2";
+  version = "3.6";
   pyproject = true;
 
   src = fetchFromBitbucket {
     owner = "mark_hannon";
     repo = "zcc";
     rev = "release_${version}";
-    hash = "sha256-6cpLpzzJPoyWaldXZzptV2LY5aYmRtVf0rd1Ye71VG0=";
+    hash = "sha256-93zSEGr5y00+heuG0hTME+BkLQBUmHnXXMH12ktMtM4=";
   };
 
   build-system = [ setuptools ];
@@ -26,13 +26,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    # tests require running a server
-    "tests/test_controller.py"
-    # fixture 'when' not found
-    "tests/test_socket.py"
-  ];
-
   meta = {
     description = "ZIMI ZCC helper module";
     homepage = "https://bitbucket.org/mark_hannon/zcc";
