From: "Biswapriyo Nath" <nathbappai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autopxd2: 3.2.2 -> 3.2.3
Date: Mon, 15 Jun 2026 19:20:21 +0000
Message-ID: <532063.patch.e45b4c3064d7@nixpkgs.nixlore.dev>
In-Reply-To: <532063@nixpkgs.nixlore.dev>
References: <532063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532063/commits/e45b4c3064d70c5c82f93022a9f662a02478024e
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autopxd2/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/autopxd2/default.nix b/pkgs/development/python-modules/autopxd2/default.nix
index a76919118895..ac98e106b73b 100644
--- a/pkgs/development/python-modules/autopxd2/default.nix
+++ b/pkgs/development/python-modules/autopxd2/default.nix
@@ -11,13 +11,14 @@
 
 buildPythonPackage rec {
   pname = "python-autopxd2";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "autopxd2";
     inherit version;
-    hash = "sha256-fzq5xy7vPjxwgaEyBXk3Ke9JnySJ3PM5WAucFCZ/IP8=";
+    hash = "sha256-Zf44gmkuWvp8lfrScq4GAhOisLYu4scyuNp1Cn3lnVc=";
   };
 
   build-system = [
@@ -34,6 +35,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestMarks = [
+    # downloads headers at runtime
+    "real_headers"
+    # needs clang2 python module
+    "libclang"
+  ];
+
   enabledTestPaths = [
     "test/"
   ];
