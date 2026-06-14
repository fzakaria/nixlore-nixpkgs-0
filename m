From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xxhash: enable tests nad migrate to finalAttrs
Date: Sun, 14 Jun 2026 08:18:15 +0000
Message-ID: <531587.patch.228a7cce0664@nixpkgs.nixlore.dev>
In-Reply-To: <531587@nixpkgs.nixlore.dev>
References: <531587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531587/commits/228a7cce0664cc94807592139e1ebab9bb2f1b35
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xxhash/default.nix           | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/xxhash/default.nix b/pkgs/development/python-modules/xxhash/default.nix
index 8add610c7849..58b56ef3434f 100644
--- a/pkgs/development/python-modules/xxhash/default.nix
+++ b/pkgs/development/python-modules/xxhash/default.nix
@@ -2,28 +2,35 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pytestCheckHook,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xxhash";
   version = "3.7.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-bMTu+7VCpdb/1tcOqcUClXySXoAPmYxWMOzICdZwK64=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  preCheck = ''
+    rm -rf xxhash
+  '';
 
   pythonImportsCheck = [ "xxhash" ];
 
   meta = {
     description = "Python Binding for xxHash";
     homepage = "https://github.com/ifduyue/python-xxhash";
-    changelog = "https://github.com/ifduyue/python-xxhash/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/ifduyue/python-xxhash/blob/v${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ teh ];
   };
-}
+})
