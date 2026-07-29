From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.web3: fix Python 3.14 build
Date: Wed, 29 Jul 2026 09:28:26 +0000
Message-ID: <547026.patch.821ae66adb32@nixpkgs.nixlore.dev>
In-Reply-To: <547026@nixpkgs.nixlore.dev>
References: <547026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547026/commits/821ae66adb32cc7d6965b9edc29fa1b1af06af3d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/web3/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
index 70221aee96e4..5ce5cd84cc7e 100644
--- a/pkgs/development/python-modules/web3/default.nix
+++ b/pkgs/development/python-modules/web3/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -39,16 +40,26 @@
 
 buildPythonPackage rec {
   pname = "web3";
-  version = "7.15.0";
+  version = "7.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "web3.py";
     tag = "v${version}";
-    hash = "sha256-BStkLH7lCnhVs2Fc3c0EBXzyZtEgI8ywA01OEBYLUeQ=";
+    hash = "sha256-Dgkmmx4gmVJa4P26X1waaQaKc75COC17OSeJz43EZZ0=";
   };
 
+  patches = [
+    # fix Python 3.14, avoid copying itertools.count, which is no longer supported
+    # https://github.com/ethereum/web3.py/pull/3779
+    (fetchpatch {
+      url = "https://github.com/ethereum/web3.py/commit/9923ee46cab6a49af4d7bdb3f922c4f8d9670633.patch";
+      includes = [ "web3/_utils/module_testing/utils.py" ];
+      hash = "sha256-N6v3QVDN0fCEWqs34uZ+B18+WXOPoY+Lyk9rIM+btjk=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
