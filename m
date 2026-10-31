From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bepasty: fix build
Date: Sat, 31 Oct 2026 16:12:44 +0000
Message-ID: <581461.patch.e08f8ffd01f9@nixpkgs.nixlore.dev>
In-Reply-To: <581461@nixpkgs.nixlore.dev>
References: <581461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581461/commits/e08f8ffd01f9f7b706748540ddf4c66a4d2c4089
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xstatic-jquery-ui is currently 1 patch version ahead of the constraints
in bepasty, and xstatic-jquery-file-upload is 1 minor version ahead, so
the relaxed deps should not break things.
---
 pkgs/by-name/be/bepasty/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/bepasty/package.nix b/pkgs/by-name/be/bepasty/package.nix
index 06628919b1af..cd75c2dbd865 100644
--- a/pkgs/by-name/be/bepasty/package.nix
+++ b/pkgs/by-name/be/bepasty/package.nix
@@ -20,10 +20,14 @@ let
       });
       xstatic-font-awesome = super.xstatic-font-awesome.overridePythonAttrs (oldAttrs: rec {
         version = "4.7.0.0";
-        src = oldAttrs.src.override {
+        src = fetchPypi {
+          pname = "XStatic-Font-Awesome";
           inherit version;
           hash = "sha256-4B+0gMqqfHlj3LMyikcA5jG+9gcNsOi2hYFtIg5oX2w=";
         };
+
+        # uses pkg_resources.declare_namespace, removed in setuptools 83.
+        build-system = [ self.setuptools_80 ];
       });
     };
   };
@@ -56,6 +60,11 @@ bepastyPython.pkgs.buildPythonPackage rec {
 
   buildInputs = with bepastyPython.pkgs; [ setuptools-scm ];
 
+  pythonRelaxDeps = [
+    "xstatic-jquery-ui"
+    "xstatic-jquery-file-upload"
+  ];
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-teazPj+IrgbVeUkWqgWhpIldgfCTbZYJAqn5Q5blcm8=";
