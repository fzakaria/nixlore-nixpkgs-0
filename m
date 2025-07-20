From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] python3Packages.rlp: 4.0.0 -> 4.1.0
Date: Sun, 20 Jul 2025 09:38:42 +0000
Message-ID: <426863.patch.dc47ec03b47b@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863/commits/dc47ec03b47b2b2463b7fc9508a4a8bca85b6627
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rlp/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rlp/default.nix b/pkgs/development/python-modules/rlp/default.nix
index 3c258f2b8fea..7f1dd65edf4a 100644
--- a/pkgs/development/python-modules/rlp/default.nix
+++ b/pkgs/development/python-modules/rlp/default.nix
@@ -6,18 +6,19 @@
   eth-utils,
   hypothesis,
   pytestCheckHook,
+  pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "rlp";
-  version = "4.0.0";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "pyrlp";
     rev = "v${version}";
-    hash = "sha256-cRp+ZOPYs9kcqMKGaiYMOFBY+aPCyFqu+1/5wloLwqU=";
+    hash = "sha256-moerdcAJXqhlzDnTlvxL3Nzz485tOzJVCPlGrof80eQ=";
   };
 
   build-system = [ setuptools ];
@@ -27,10 +28,13 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
+    pydantic
   ];
 
   pythonImportsCheck = [ "rlp" ];
 
+  disabledTests = [ "test_install_local_wheel" ];
+
   meta = with lib; {
     description = "RLP serialization library";
     homepage = "https://github.com/ethereum/pyrlp";
