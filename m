From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pytest-testmon: modernize
Date: Sun, 07 Dec 2025 14:14:41 +0000
Message-ID: <468686.patch.c5f05f163dee@nixpkgs.nixlore.dev>
In-Reply-To: <468686@nixpkgs.nixlore.dev>
References: <468686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468686/commits/c5f05f163dee65588996098b35abf60183e5a7d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-testmon/default.nix         | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
index 2ae2c01f6468..4e2fafe3816e 100644
--- a/pkgs/development/python-modules/pytest-testmon/default.nix
+++ b/pkgs/development/python-modules/pytest-testmon/default.nix
@@ -4,16 +4,13 @@
   coverage,
   fetchFromGitHub,
   pytest,
-  pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-testmon";
   version = "2.2.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tarpas";
@@ -22,11 +19,11 @@ buildPythonPackage rec {
     hash = "sha256-BVQ7rEusbW0G1C6cUeHH7fZWndSErcBQfGNdw0/4eTg=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   buildInputs = [ pytest ];
 
-  propagatedBuildInputs = [ coverage ];
+  dependencies = [ coverage ];
 
   # The project does not include tests since version 1.3.0
   doCheck = false;
@@ -36,7 +33,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Pytest plug-in which automatically selects and re-executes only tests affected by recent changes";
     homepage = "https://github.com/tarpas/pytest-testmon/";
-    changelog = "https://github.com/tarpas/pytest-testmon/releases/tag/v${version}";
+    changelog = "https://github.com/tarpas/pytest-testmon/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ dmvianna ];
   };
