From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mistralai: fetchFromPypi to fetchFromGithub
Date: Fri, 12 Dec 2025 14:50:59 +0000
Message-ID: <470164.patch.acedec8ea892@nixpkgs.nixlore.dev>
In-Reply-To: <470164@nixpkgs.nixlore.dev>
References: <470164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470164/commits/acedec8ea892b87d3e4d0e2f8ba5270d6f156c54
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mistralai/default.nix       | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index 8bac81d2e2b4..e4f4bb216494 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   python3Packages,
-  fetchPypi,
+  fetchFromGitHub,
 }:
 
 python3Packages.buildPythonPackage rec {
@@ -9,9 +9,11 @@ python3Packages.buildPythonPackage rec {
   version = "1.9.11";
   format = "pyproject";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-PfnkA8MadW7HnnjfJe5zzqPrFfhmk3c+FrFq2vWcm4o=";
+  src = fetchFromGitHub {
+    owner = "mistralai";
+    repo = "client-python";
+    rev = "v${version}";
+    hash = "sha256-34+HK4kTY1fcNWqiEJ/j5CA3xynO9DO3TCblndAJmmg=";
   };
 
   build-system = [ python3Packages.poetry-core ];
@@ -38,11 +40,17 @@ python3Packages.buildPythonPackage rec {
     ];
   };
 
+  # Fix README file for PyPI
+  patchPhase = ''
+    substituteInPlace pyproject.toml \
+      --replace 'readme = "README-PYPI.md"' 'readme = "README.md"'
+  '';
+
   pythonImportsCheck = [ "mistralai" ];
 
   meta = {
     description = "Python Client SDK for the Mistral AI API";
-    homepage = "https://pypi.org/project/mistralai/";
+    homepage = "https://github.com/mistralai/client-python";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ mana-byte ];
   };
