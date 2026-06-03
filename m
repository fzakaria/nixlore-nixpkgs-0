From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.atomicwrites-homeassistant: migrate to pyproject
Date: Wed, 03 Jun 2026 14:57:44 +0000
Message-ID: <527604.patch.0d250a4f8d9b@nixpkgs.nixlore.dev>
In-Reply-To: <527604@nixpkgs.nixlore.dev>
References: <527604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527604/commits/0d250a4f8d9b161f5520e083ffcb54c1aee8e74c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atomicwrites-homeassistant/default.nix    | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/atomicwrites-homeassistant/default.nix b/pkgs/development/python-modules/atomicwrites-homeassistant/default.nix
index 7c7b1c87a056..871824449421 100644
--- a/pkgs/development/python-modules/atomicwrites-homeassistant/default.nix
+++ b/pkgs/development/python-modules/atomicwrites-homeassistant/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
+  setuptools,
 }:
 
 let
@@ -12,13 +13,15 @@ in
 
 buildPythonPackage {
   inherit pname version;
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-JWpnIQbxZ0VEUijZZiQLd7VfRqCW0gMFkBpXql0fTC8=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "atomicwrites" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
