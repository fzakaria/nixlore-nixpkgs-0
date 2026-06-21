From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.pyturbojpeg: enable tests
Date: Sun, 21 Jun 2026 19:30:35 +0000
Message-ID: <534001.patch.4ddd9cf2489a@nixpkgs.nixlore.dev>
In-Reply-To: <534001@nixpkgs.nixlore.dev>
References: <534001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534001/commits/4ddd9cf2489a4b8a68f38318b671605fa6a71bd1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyturbojpeg/default.nix     | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyturbojpeg/default.nix b/pkgs/development/python-modules/pyturbojpeg/default.nix
index f6aa0ba577f3..d45067c67647 100644
--- a/pkgs/development/python-modules/pyturbojpeg/default.nix
+++ b/pkgs/development/python-modules/pyturbojpeg/default.nix
@@ -6,7 +6,8 @@
   libjpeg_turbo,
   setuptools,
   numpy,
-  python,
+  pytest-memray,
+  pytestCheckHook,
   replaceVars,
 }:
 
@@ -32,14 +33,15 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
-  # upstream has no tests, but we want to test whether the library is found
-  checkPhase = ''
-    runHook preCheck
-
-    ${python.interpreter} -c 'from turbojpeg import TurboJPEG; TurboJPEG()'
+  nativeCheckInputs = [
+    pytest-memray
+    pytestCheckHook
+  ];
 
-    runHook postCheck
-  '';
+  disabledTests = [
+    # our patch breaks the test
+    "test_library_loading_error_message"
+  ];
 
   pythonImportsCheck = [ "turbojpeg" ];
 
