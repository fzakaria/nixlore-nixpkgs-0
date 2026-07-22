From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.protobuf4: fix for setuptools >= 81
Date: Wed, 22 Jul 2026 21:41:58 +0000
Message-ID: <544698.patch.b2e5b6048877@nixpkgs.nixlore.dev>
In-Reply-To: <544698@nixpkgs.nixlore.dev>
References: <544698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544698/commits/b2e5b6048877b2cd4f809ccb17b8aa2a30d51e92
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkg_resources` was finally removed, use `packaging` for parsing version strings instead

this is the recommended approach from setuptools' docs: https://setuptools.pypa.io/en/latest/deprecated/pkg_resources.html
---
 pkgs/development/python-modules/protobuf/4.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/protobuf/4.nix b/pkgs/development/python-modules/protobuf/4.nix
index 9e88591bb108..4ba55804e1db 100644
--- a/pkgs/development/python-modules/protobuf/4.nix
+++ b/pkgs/development/python-modules/protobuf/4.nix
@@ -6,6 +6,7 @@
   lib,
   stdenv,
   numpy,
+  packaging,
   protobuf,
   pytestCheckHook,
   pythonAtLeast,
@@ -68,9 +69,18 @@ buildPythonPackage {
     + ''
       substituteInPlace google/protobuf/internal/json_format_test.py \
         --replace-warn assertRaisesRegexp assertRaisesRegex
+    ''
+    # setuptools 81 dropped pkg_resources, parse versions via packaging module
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail "import pkg_resources" "import packaging.version" \
+        --replace-fail "pkg_resources.parse_version" "packaging.version.parse"
     '';
 
-  nativeBuildInputs = lib.optional isPyPy tzdata;
+  nativeBuildInputs = [
+    packaging
+  ]
+  ++ lib.optional isPyPy tzdata;
 
   buildInputs = [ protobuf ];
 
