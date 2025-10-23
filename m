From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.versioningit: don't test coverage
Date: Thu, 23 Oct 2025 03:16:59 +0000
Message-ID: <454759.patch.aec115f36cb3@nixpkgs.nixlore.dev>
In-Reply-To: <454759@nixpkgs.nixlore.dev>
References: <454759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454759/commits/aec115f36cb3fd46251004442a0706b1703b1e6c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/versioningit/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/versioningit/default.nix b/pkgs/development/python-modules/versioningit/default.nix
index 42cf3a141c0d..802614d21df8 100644
--- a/pkgs/development/python-modules/versioningit/default.nix
+++ b/pkgs/development/python-modules/versioningit/default.nix
@@ -5,7 +5,6 @@
   fetchPypi,
   packaging,
   tomli,
-  coverage,
   pytestCheckHook,
   build,
   hatchling,
@@ -27,6 +26,11 @@ buildPythonPackage rec {
     hash = "sha256-uRrX1z5z0hIg5pVA8gIT8rcpofmzXATp4Tfq8o0iFNo=";
   };
 
+  postPatch = ''
+    substituteInPlace tox.ini \
+      --replace-fail "ignore:.*No source for code:coverage.exceptions.CoverageWarning" ""
+  '';
+
   build-system = [ hatchling ];
 
   dependencies = [
@@ -35,7 +39,6 @@ buildPythonPackage rec {
   ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   nativeCheckInputs = [
-    coverage
     pytestCheckHook
     build
     hatchling
