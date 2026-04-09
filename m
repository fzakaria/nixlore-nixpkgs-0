From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.unsloth-zoo: 2026.4.2 -> 2026.4.7
Date: Thu, 09 Apr 2026 20:19:21 +0000
Message-ID: <508419.patch.d8d77f85b17d@nixpkgs.nixlore.dev>
In-Reply-To: <508419@nixpkgs.nixlore.dev>
References: <508419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508419/commits/d8d77f85b17d8bf57fa6ad87feee5e027058d447
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unsloth-zoo/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
index 810628911f66..016b7b155ff3 100644
--- a/pkgs/development/python-modules/unsloth-zoo/default.nix
+++ b/pkgs/development/python-modules/unsloth-zoo/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unsloth-zoo";
-  version = "2026.4.2";
+  version = "2026.4.7";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     pname = "unsloth_zoo";
     inherit (finalAttrs) version;
-    hash = "sha256-l0OTaZjPrNnrxVYIfZcf6pYr1tJS9EGj+iguU6S+D28=";
+    hash = "sha256-jJ58d2+5lEALEaASELZtQkY2YxNWaLrfLvOCUGnwrh4=";
   };
 
   postPatch = ''
@@ -59,12 +59,10 @@ buildPythonPackage (finalAttrs: {
         "setuptools-scm"
   '';
 
-  # Upstream constrains datasets/torch more tightly than the versions
-  # currently shipped in nixpkgs, but the package still builds and works with
-  # the newer dependency set here.
   pythonRelaxDeps = [
     "datasets"
     "torch"
+    "transformers"
   ];
 
   patches = [
