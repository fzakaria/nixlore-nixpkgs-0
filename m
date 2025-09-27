From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.linearmodels: disable long-running tests
Date: Sat, 27 Sep 2025 15:25:52 +0000
Message-ID: <446677.patch.aa07ce7c5e20@nixpkgs.nixlore.dev>
In-Reply-To: <446677@nixpkgs.nixlore.dev>
References: <446677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446677/commits/aa07ce7c5e20c9653a292ed251d848a98e74e491
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linearmodels/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/linearmodels/default.nix b/pkgs/development/python-modules/linearmodels/default.nix
index 70c9c6b611ad..8210ae5d0a5f 100644
--- a/pkgs/development/python-modules/linearmodels/default.nix
+++ b/pkgs/development/python-modules/linearmodels/default.nix
@@ -56,6 +56,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "linearmodels" ];
 
+  disabledTestPaths = [
+    # Skip long-running tests
+    "linearmodels/tests/panel/test_panel_ols.py"
+  ];
+
   meta = {
     description = "Models for panel data, system regression, instrumental variables and asset pricing";
     homepage = "https://bashtage.github.io/linearmodels/";
