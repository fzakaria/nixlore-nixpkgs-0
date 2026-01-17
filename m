From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pycares: 4.9.0 -> 5.0.1
Date: Sat, 17 Jan 2026 14:36:26 +0000
Message-ID: <481043.patch.57eaff9707fe@nixpkgs.nixlore.dev>
In-Reply-To: <481043@nixpkgs.nixlore.dev>
References: <481043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481043/commits/57eaff9707fe688d90cc6b853699bb742ad19bd1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/saghul/pycares/releases/tag/v5.0.1
---
 .../python-modules/pycares/default.nix          | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pycares/default.nix b/pkgs/development/python-modules/pycares/default.nix
index ee421e0b2a8e..87acf13283e4 100644
--- a/pkgs/development/python-modules/pycares/default.nix
+++ b/pkgs/development/python-modules/pycares/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   c-ares,
   cffi,
+  cmake,
   fetchPypi,
   idna,
   setuptools,
@@ -12,24 +13,26 @@
 
 buildPythonPackage rec {
   pname = "pycares";
-  version = "4.9.0";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-juSE3bI9vsTYjRTtW21ZLBlg0uk8OF1eUrb61WTYI5U=";
+    hash = "sha256-WjwknIMEMmMUOYFfmoGEY0FvKoy9semI54dX3prnUIE=";
   };
 
+  nativeBuildInputs = [ cmake ];
+  dontUseCmakeConfigure = true;
+
+  propagatedNativeBuildInputs = [ cffi ];
+
   build-system = [ setuptools ];
 
   buildInputs = [ c-ares ];
 
-  dependencies = [
-    cffi
-    idna
-  ];
+  dependencies = [ cffi ];
 
-  propagatedNativeBuildInputs = [ cffi ];
+  optional-dependencies.idna = [ idna ];
 
   # Requires network access
   doCheck = false;
