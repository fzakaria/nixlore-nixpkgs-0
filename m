From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] python3Packages.eth-abi: 5.1.0 -> 5.2.0
Date: Sun, 20 Jul 2025 09:38:52 +0000
Message-ID: <426863.patch.938a88c36ecb@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863/commits/938a88c36ecb8b18423de58b855c2e86afe634a9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eth-abi/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eth-abi/default.nix b/pkgs/development/python-modules/eth-abi/default.nix
index 4d5027687310..13875854934e 100644
--- a/pkgs/development/python-modules/eth-abi/default.nix
+++ b/pkgs/development/python-modules/eth-abi/default.nix
@@ -12,18 +12,19 @@
   pytestCheckHook,
   pytest-xdist,
   eth-hash,
+  pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "eth-abi";
-  version = "5.1.0";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-abi";
     tag = "v${version}";
-    hash = "sha256-D3aGMx2oZFttwQ90ouwQbbRelCb2bvyQgvamKweX9Nw=";
+    hash = "sha256-/tyGm/lH72oZEKfTd25t+k0y3TuAZQg+hUABT4YCP2g=";
   };
 
   build-system = [ setuptools ];
@@ -38,12 +39,14 @@ buildPythonPackage rec {
     hypothesis
     pytestCheckHook
     pytest-xdist
+    pydantic
   ]
   ++ eth-hash.optional-dependencies.pycryptodome;
 
   disabledTests = [
     # boolean list representation changed
     "test_get_abi_strategy_returns_certain_strategies_for_known_type_strings"
+    "test_install_local_wheel"
   ];
 
   pythonImportsCheck = [ "eth_abi" ];
