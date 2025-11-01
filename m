From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.stdlib-list: modernize
Date: Sat, 01 Nov 2025 08:16:50 +0000
Message-ID: <457486.patch.deb1c8ffa89e@nixpkgs.nixlore.dev>
In-Reply-To: <457486@nixpkgs.nixlore.dev>
References: <457486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457486/commits/deb1c8ffa89eb7f48e90318db273f42e36d8b7f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stdlib-list/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/stdlib-list/default.nix b/pkgs/development/python-modules/stdlib-list/default.nix
index be1b25fb2c1e..a5eaf80e0220 100644
--- a/pkgs/development/python-modules/stdlib-list/default.nix
+++ b/pkgs/development/python-modules/stdlib-list/default.nix
@@ -2,15 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-
-  # build-system
   flit-core,
 }:
 
 buildPythonPackage rec {
   pname = "stdlib-list";
   version = "0.12.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "stdlib_list";
@@ -18,7 +16,7 @@ buildPythonPackage rec {
     hash = "sha256-UXgk8n7onlkdiufB3Z/zT2curlDuiG6jG7iBbXdTVnU=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
   pythonImportsCheck = [ "stdlib_list" ];
 
@@ -26,9 +24,9 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    changelog = "https://github.com/pypi/stdlib-list/releases/tag/v${version}";
     description = "List of Python Standard Libraries";
     homepage = "https://github.com/jackmaney/python-stdlib-list";
+    changelog = "https://github.com/pypi/stdlib-list/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = [ ];
   };
