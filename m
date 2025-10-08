From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.pluginbase: modernize
Date: Wed, 08 Oct 2025 09:25:40 +0000
Message-ID: <449836.patch.0b1333979d9c@nixpkgs.nixlore.dev>
In-Reply-To: <449836@nixpkgs.nixlore.dev>
References: <449836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449836/commits/0b1333979d9c23f29508b8f09d7332efb6f348cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pluginbase/default.nix     | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pluginbase/default.nix b/pkgs/development/python-modules/pluginbase/default.nix
index b699870656b9..eb318545012f 100644
--- a/pkgs/development/python-modules/pluginbase/default.nix
+++ b/pkgs/development/python-modules/pluginbase/default.nix
@@ -2,31 +2,31 @@
   lib,
   fetchPypi,
   buildPythonPackage,
-  pytest,
+  setuptools,
 }:
 
 buildPythonPackage rec {
-  version = "1.0.1";
-  format = "setuptools";
   pname = "pluginbase";
+  version = "1.0.1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "ff6c33a98fce232e9c73841d787a643de574937069f0d18147028d70d7dee287";
+    hash = "sha256-/2wzqY/OIy6cc4QdeHpkPeV0k3Bp8NGBRwKNcNfe4oc=";
   };
 
-  nativeCheckInputs = [ pytest ];
+  build-system = [ setuptools ];
+
+  # https://github.com/mitsuhiko/pluginbase/issues/24
+  doCheck = false;
 
-  checkPhase = ''
-    cd tests
-    PYTHONPATH=.. pytest
-  '';
+  pythonImportsCheck = [ "pluginbase" ];
 
   meta = {
     description = "Support library for building plugins systems in Python";
     homepage = "https://github.com/mitsuhiko/pluginbase";
     changelog = "https://github.com/mitsuhiko/pluginbase/releases/tag/${version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
   };
 }
