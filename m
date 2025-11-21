From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.frictionless: don't test coverage
Date: Fri, 21 Nov 2025 02:05:19 +0000
Message-ID: <463610.patch.ff1a26a43dad@nixpkgs.nixlore.dev>
In-Reply-To: <463610@nixpkgs.nixlore.dev>
References: <463610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463610/commits/ff1a26a43dadb38cdb25b97b3ddef9e4c52d326b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/frictionless/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/frictionless/default.nix b/pkgs/development/python-modules/frictionless/default.nix
index 95962afd69f0..875d88119ace 100644
--- a/pkgs/development/python-modules/frictionless/default.nix
+++ b/pkgs/development/python-modules/frictionless/default.nix
@@ -47,8 +47,6 @@
 
   # Tests
   pytestCheckHook,
-  pytest-cov,
-  pytest-dotenv,
   pytest-lazy-fixtures,
   pytest-mock,
   pytest-timeout,
@@ -73,6 +71,12 @@ buildPythonPackage rec {
     hash = "sha256-svspEHcEw994pEjnuzWf0FFaYeFZuqriK96yFAB6/gI=";
   };
 
+  postPatch = ''
+    substituteInPlace frictionless/conftest.py \
+      --replace-fail "from pytest_cov.embed import cleanup_on_sigterm" "" \
+      --replace-fail "cleanup_on_sigterm()" ""
+  '';
+
   build-system = [
     hatchling
   ];
@@ -179,8 +183,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-cov
-    pytest-dotenv
     pytest-lazy-fixtures
     pytest-mock
     pytest-timeout
