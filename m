From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.treelog: 1.0 -> 2.0
Date: Sat, 26 Sep 2026 08:17:14 +0000
Message-ID: <567088.patch.a59f38a3129a@nixpkgs.nixlore.dev>
In-Reply-To: <567088@nixpkgs.nixlore.dev>
References: <567088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567088/commits/a59f38a3129a23a08ed6cc6562617857830a32c8
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/treelog/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/treelog/default.nix b/pkgs/development/python-modules/treelog/default.nix
index c3140c16f81c..518ab9885a70 100644
--- a/pkgs/development/python-modules/treelog/default.nix
+++ b/pkgs/development/python-modules/treelog/default.nix
@@ -3,20 +3,24 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
+  flit-core,
   typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "treelog";
-  version = "1.0";
+  version = "2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    sha256 = "0hnivz4p4llky6djxgcsr9r3j4vr46mkjvp0ksybhpx0fsnhdi81";
+    hash = "sha256-zwsTVtrnUyncn8ezHLa/YU2JpmcI3fnC815zmFtPhk4=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    flit-core
+  ];
 
   dependencies = [ typing-extensions ];
 
