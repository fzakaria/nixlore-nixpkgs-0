From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skl2onnx: 0.18.0 -> 0.19.1
Date: Wed, 16 Jul 2025 05:00:36 +0000
Message-ID: <425685.patch.6a3b8d7c639e@nixpkgs.nixlore.dev>
In-Reply-To: <425685@nixpkgs.nixlore.dev>
References: <425685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425685/commits/6a3b8d7c639e84475f4b1ddeadfa6a53118ce4d0
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/onnx/sklearn-onnx/releases/tag/v1.19.1
Changelog: https://github.com/onnx/sklearn-onnx/releases/tag/v1.19.0.1
---
 pkgs/development/python-modules/skl2onnx/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/skl2onnx/default.nix b/pkgs/development/python-modules/skl2onnx/default.nix
index cc6667fe48cb..af953ccd7ffa 100644
--- a/pkgs/development/python-modules/skl2onnx/default.nix
+++ b/pkgs/development/python-modules/skl2onnx/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   numpy,
   scipy,
+  setuptools,
   protobuf,
   onnx,
   scikit-learn,
@@ -15,14 +16,16 @@
 
 buildPythonPackage rec {
   pname = "skl2onnx";
-  version = "1.18.0";
-  format = "setuptools";
+  version = "1.19.1";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-OepK4wxcGCNVoYJEZwExWCFERODOCxjzMzi9gn1PsA8=";
+    hash = "sha256-DBBfKjuHpiTdIY0fuY/dGc8b9iFxkNJc5+FUhBJ9Dl0=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     numpy
     scipy
