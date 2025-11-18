From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.bandit: modernize
Date: Tue, 18 Nov 2025 12:35:22 +0000
Message-ID: <462876.patch.2713659adbf8@nixpkgs.nixlore.dev>
In-Reply-To: <462876@nixpkgs.nixlore.dev>
References: <462876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462876/commits/2713659adbf89b1ca336b95c1638011a47874c68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bandit/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bandit/default.nix b/pkgs/development/python-modules/bandit/default.nix
index 4eac357001a2..ec449dcebd0a 100644
--- a/pkgs/development/python-modules/bandit/default.nix
+++ b/pkgs/development/python-modules/bandit/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   gitpython,
   pbr,
   pyyaml,
@@ -15,16 +14,14 @@ buildPythonPackage rec {
   version = "1.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-bbr9GlHiduBlQE8GmA1iS60UI0Ta6sOwhRIfz9EXt88=";
   };
 
-  nativeBuildInputs = [ pbr ];
+  build-system = [ pbr ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     gitpython
     pyyaml
     rich
@@ -32,7 +29,7 @@ buildPythonPackage rec {
   ];
 
   # Framework is Tox, tox performs 'pip install' inside the virtual-env
-  #   and this requires Network Connectivity
+  # and this requires Network Connectivity
   doCheck = false;
 
   pythonImportsCheck = [ "bandit" ];
