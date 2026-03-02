From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python: unsloth: 2025.9.4 -> 2026.2.1
Date: Mon, 02 Mar 2026 20:55:05 +0000
Message-ID: <495958.patch.b688d8f45544@nixpkgs.nixlore.dev>
In-Reply-To: <495958@nixpkgs.nixlore.dev>
References: <495958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495958/commits/b688d8f45544cbe90599e1129e3da08e68e575c7
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unsloth/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
index c5e1a8425c41..4123d87632ab 100644
--- a/pkgs/development/python-modules/unsloth/default.nix
+++ b/pkgs/development/python-modules/unsloth/default.nix
@@ -53,16 +53,22 @@ in
 
 buildPythonPackage rec {
   pname = "unsloth";
-  version = "2026.1.3";
+  version = "2026.2.1";
   pyproject = true;
 
   # Tags on the GitHub repo don't match
   src = fetchPypi {
     pname = "unsloth";
     inherit version;
-    hash = "sha256-Vq47dKdOyRm+sQmGkfEQ8vM1A1Xq7NwqyE2NGhgyK/s=";
+    hash = "sha256-z9FbMdzs08A2jgD/GLSlZGVRpIw+qjCmpkAeK/Di/7A=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'requires = ["setuptools==80.9.0", "setuptools-scm==9.2.0"]' \
+                'requires = ["setuptools", "setuptools-scm"]'
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
@@ -96,6 +102,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "datasets"
     "protobuf"
+    "trl"
     "transformers"
     "torch"
   ];
