From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bitmath: 1.3.3.1 -> 2.1.1
Date: Mon, 25 May 2026 20:42:44 +0000
Message-ID: <524189.patch.9b9bbc90182f@nixpkgs.nixlore.dev>
In-Reply-To: <524189@nixpkgs.nixlore.dev>
References: <524189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524189/commits/9b9bbc90182f0dab4085fed86bdd049f29ac2de5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timlnx/bitmath/compare/v1.3.3.1...v2.1.1

Changelog: https://github.com/timlnx/bitmath/releases/tag/v2.1.1
---
 .../python-modules/bitmath/default.nix        | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/bitmath/default.nix b/pkgs/development/python-modules/bitmath/default.nix
index 52213081e0f5..87c00c52e548 100644
--- a/pkgs/development/python-modules/bitmath/default.nix
+++ b/pkgs/development/python-modules/bitmath/default.nix
@@ -1,33 +1,35 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  isPy3k,
-  progressbar231 ? null,
-  progressbar33,
-  mock,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bitmath";
-  version = "1.3.3.1";
-  format = "setuptools";
+  version = "2.1.1";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "293325f01e65defe966853111df11d39215eb705a967cb115851da8c4cfa3eb8";
+  src = fetchFromGitHub {
+    owner = "timlnx";
+    repo = "bitmath";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9hiwIpDIAU+N+LhlJ9qlKBZQibbrwwhGM77fvEnABRI=";
   };
 
-  nativeCheckInputs = [
-    (if isPy3k then progressbar33 else progressbar231)
-    mock
-  ];
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "bitmath" ];
 
   meta = {
     description = "Module for representing and manipulating file sizes with different prefix";
-    mainProgram = "bitmath";
-    homepage = "https://github.com/tbielawa/bitmath";
+    homepage = "https://github.com/timlnx/bitmath";
+    changelog = "https://github.com/timlnx/bitmath/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ twey ];
+    mainProgram = "bitmath";
   };
-}
+})
