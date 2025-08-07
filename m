From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openstep-plist: add patch for CPython >= 3.1 compat
Date: Thu, 07 Aug 2025 12:44:49 +0000
Message-ID: <431739.patch.5c6f92fb2eb4@nixpkgs.nixlore.dev>
In-Reply-To: <431739@nixpkgs.nixlore.dev>
References: <431739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431739/commits/5c6f92fb2eb498e8eef494e2ffa99e46b2f2cd0f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openstep-plist/default.nix            | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/openstep-plist/default.nix b/pkgs/development/python-modules/openstep-plist/default.nix
index eca377b4b738..7bde570f3d48 100644
--- a/pkgs/development/python-modules/openstep-plist/default.nix
+++ b/pkgs/development/python-modules/openstep-plist/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   cython,
   setuptools,
   setuptools-scm,
@@ -25,6 +26,14 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "openstep-plist-cpython-3.1-compat.patch";
+      url = "https://github.com/fonttools/openstep-plist/commit/5467a2c3bed3004b79c70b5b288f33293c96742b.patch";
+      hash = "sha256-dKZgthvPgdnCKA0o70TBtvipwnBr4wcayvK8SFqwrbY=";
+    })
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "openstep_plist" ];
