From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.returns: fix test and re-enable mypy tests
Date: Sun, 04 Jan 2026 17:39:12 +0000
Message-ID: <476911.patch.bbea02aa2cbd@nixpkgs.nixlore.dev>
In-Reply-To: <476911@nixpkgs.nixlore.dev>
References: <476911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476911/commits/bbea02aa2cbdfb7156edd7639d316b3144d9794e
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/returns/default.nix        | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
index 86dc74ed479d..0379e04ac124 100644
--- a/pkgs/development/python-modules/returns/default.nix
+++ b/pkgs/development/python-modules/returns/default.nix
@@ -5,8 +5,11 @@
   fetchFromGitHub,
   httpx,
   hypothesis,
+  mypy,
   poetry-core,
   pytest-aio,
+  pytest-mypy,
+  pytest-mypy-plugins,
   pytest-subtests,
   pytestCheckHook,
   pythonOlder,
@@ -31,8 +34,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     sed -i setup.cfg \
-      -e '/--cov.*/d' \
-      -e '/--mypy.*/d'
+      -e '/--cov.*/d'
   '';
 
   nativeBuildInputs = [ poetry-core ];
@@ -42,18 +44,25 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     anyio
     httpx
-    hypothesis
+    # https://github.com/dry-python/returns/issues/2224
+    (hypothesis.overrideAttrs (old: {
+      src = fetchFromGitHub {
+        owner = "HypothesisWorks";
+        repo = "hypothesis";
+        tag = "hypothesis-python-6.136.9";
+        hash = "sha256-Q1wxIJwAYKZ0x6c85CJSGgcdKw9a3xFw8YpJROElSNU=";
+      };
+    }))
+    mypy
     pytestCheckHook
     pytest-aio
+    pytest-mypy
+    pytest-mypy-plugins
     pytest-subtests
     setuptools
     trio
   ];
 
-  preCheck = ''
-    rm -rf returns/contrib/mypy
-  '';
-
   pythonImportsCheck = [ "returns" ];
 
   disabledTestPaths = [ "typesafety" ];
