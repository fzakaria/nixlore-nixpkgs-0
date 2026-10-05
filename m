From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.pyavm: 0.9.8 -> 0.9.9
Date: Mon, 05 Oct 2026 01:53:11 +0000
Message-ID: <570347.patch.35f4cd24ab9d@nixpkgs.nixlore.dev>
In-Reply-To: <570347@nixpkgs.nixlore.dev>
References: <570347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570347/commits/35f4cd24ab9d304b45641b718cc4e7a33321a651
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyavm/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyavm/default.nix b/pkgs/development/python-modules/pyavm/default.nix
index 918fdf203f4e..a3867a6876b1 100644
--- a/pkgs/development/python-modules/pyavm/default.nix
+++ b/pkgs/development/python-modules/pyavm/default.nix
@@ -2,12 +2,8 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-
-  # build-system
-  setuptools,
-  setuptools-scm,
-
-  # tests
+  hatch-vcs,
+  hatchling,
   astropy,
   numpy,
   pillow,
@@ -24,9 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-vA9gXZV8H9bXdlUj/LqLmnI3esbFFGHCqDj+RGALzZo=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
+  build-system = [
+    hatch-vcs
+    hatchling
   ];
 
   nativeCheckInputs = [
