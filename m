From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bencode-py: migrate to pyproject
Date: Sat, 06 Jun 2026 09:27:38 +0000
Message-ID: <528730.patch.ad3f2a854b46@nixpkgs.nixlore.dev>
In-Reply-To: <528730@nixpkgs.nixlore.dev>
References: <528730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528730/commits/ad3f2a854b460daaef3d6426f35c6058e6464b24
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bencode-py/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bencode-py/default.nix b/pkgs/development/python-modules/bencode-py/default.nix
index f4c8ddf1c2e2..74495a797a87 100644
--- a/pkgs/development/python-modules/bencode-py/default.nix
+++ b/pkgs/development/python-modules/bencode-py/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pbr,
   pytestCheckHook,
 }:
 buildPythonPackage rec {
   pname = "beconde-py";
   version = "4.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
@@ -16,9 +17,12 @@ buildPythonPackage rec {
     hash = "sha256-KiTM2hclpRplCJPQtjJgE4NZ6qKZu256CZYTUKKm4Fw=";
   };
 
-  pythonImportsCheck = [ "bencodepy" ];
+  build-system = [
+    setuptools
+    pbr
+  ];
 
-  nativeBuildInputs = [ pbr ];
+  pythonImportsCheck = [ "bencodepy" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
