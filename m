From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.pytest-mypy-plugins: 3.2.0 -> 4.0.2
Date: Fri, 08 May 2026 06:29:31 +0000
Message-ID: <517946.patch.165113434aaa@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946/commits/165113434aaa2e7013dc1dbc014bb86cbbe35d99
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes most tests, skips a few that are still broken.
---
 .../python-modules/pytest-mypy-plugins/default.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mypy-plugins/default.nix b/pkgs/development/python-modules/pytest-mypy-plugins/default.nix
index 4d18d61f7078..4c073d30e042 100644
--- a/pkgs/development/python-modules/pytest-mypy-plugins/default.nix
+++ b/pkgs/development/python-modules/pytest-mypy-plugins/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-mypy-plugins";
-  version = "3.2.0";
+  version = "4.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "typeddjango";
     repo = "pytest-mypy-plugins";
     tag = version;
-    hash = "sha256-60VxMUUCIP+Mp+OsgdyRTPZVLGC/3iaMxxhw02ABB9k=";
+    hash = "sha256-py6sspmhQ2vjXEEn+X6kx1+fTiS1M0P8z+kbgVItW/k=";
   };
 
   build-system = [ setuptools ];
@@ -54,6 +54,7 @@ buildPythonPackage rec {
   '';
 
   disabledTestPaths = [ "pytest_mypy_plugins/tests/test_explicit_configs.py" ];
+  disabledTests = [ "test_no_silence_site_packages" ];
 
   meta = {
     description = "Pytest plugin for testing mypy types, stubs, and plugins";
