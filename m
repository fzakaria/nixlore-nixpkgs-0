From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.exiv2: 0.18.0 -> 0.18.1
Date: Sun, 22 Mar 2026 10:51:04 +0000
Message-ID: <502171.patch.2745118c3d38@nixpkgs.nixlore.dev>
In-Reply-To: <502171@nixpkgs.nixlore.dev>
References: <502171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502171/commits/2745118c3d385069a1d7ce17b1caa1e7ecf43ef2
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jim-easterbrook/python-exiv2/blob/0.18.1/CHANGELOG.txt
Diff: https://github.com/jim-easterbrook/python-exiv2/compare/0.18.0...0.18.1
---
 .../python-modules/exiv2/default.nix            | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/exiv2/default.nix b/pkgs/development/python-modules/exiv2/default.nix
index 3b9861911045..3cfb005880a8 100644
--- a/pkgs/development/python-modules/exiv2/default.nix
+++ b/pkgs/development/python-modules/exiv2/default.nix
@@ -9,32 +9,19 @@
   setuptools,
   toml,
   pytestCheckHook,
-  fetchpatch,
 }:
 buildPythonPackage rec {
   pname = "exiv2";
-  version = "0.18.0";
+  version = "0.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jim-easterbrook";
     repo = "python-exiv2";
     tag = version;
-    hash = "sha256-lYz0TWiiBtpwZ56Oiy2v8DFBXoofMv60hxsG0q7Cx9Y=";
+    hash = "sha256-3r0qGsCkfe2sQuXiCipXzW0vF2JRg77L1IcOiLTPslM=";
   };
 
-  patches = [
-    # Disable refcount tests for python >= 3.14
-    (fetchpatch {
-      url = "https://github.com/jim-easterbrook/python-exiv2/commit/fe98ad09ff30f1b6cc5fd5dcc0769f9505c09166.patch";
-      hash = "sha256-+KepYfzocG6qkak+DwXFtCaMiLEAE+FegONgL4vo21o=";
-    })
-    (fetchpatch {
-      url = "https://github.com/jim-easterbrook/python-exiv2/commit/e0a5284620e8d020771bf8c1fa73d6113e662ebf.patch";
-      hash = "sha256-n/yfhP/Z4Is/+2bKsFZtcNXnQe61DjoE9Ryi2q9yTSA=";
-    })
-  ];
-
   build-system = [
     setuptools
     toml
