From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] python3Packages.eth-account: 0.13.5 -> 0.13.7
Date: Sun, 20 Jul 2025 09:38:47 +0000
Message-ID: <426863.patch.14f90a640116@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863/commits/14f90a64011637e10b8f94f3b989010c6fafb704
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eth-account/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
index be26789c0623..43b996fa24ce 100644
--- a/pkgs/development/python-modules/eth-account/default.nix
+++ b/pkgs/development/python-modules/eth-account/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "eth-account";
-  version = "0.13.5";
+  version = "0.13.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-account";
     tag = "v${version}";
-    hash = "sha256-CBD0vJLYA+3FreOTsVXJlDJhRvPbDUn4X55o6EF+uBA=";
+    hash = "sha256-Ipz2zIKCpIzKBtX0UZnvpKZeTUcDPbGTzMgmcJC/4qs=";
   };
 
   build-system = [ setuptools ];
@@ -48,6 +48,7 @@ buildPythonPackage rec {
     eth-rlp
     eth-utils
     hexbytes
+    pydantic
     rlp
     websockets
   ];
@@ -74,6 +75,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "eth_account" ];
 
+  pythonRelaxDeps = [ "eth-keyfile" ];
+
   meta = {
     description = "Account abstraction library for web3.py";
     homepage = "https://github.com/ethereum/eth-account";
