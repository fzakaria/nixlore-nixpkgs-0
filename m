From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.persim: migrate to pyproject
Date: Wed, 08 Jul 2026 14:53:14 +0000
Message-ID: <539639.patch.824e852e22f6@nixpkgs.nixlore.dev>
In-Reply-To: <539639@nixpkgs.nixlore.dev>
References: <539639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539639/commits/824e852e22f6dcb177ff5e668fb74fc3252d13c7
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/persim/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/persim/default.nix b/pkgs/development/python-modules/persim/default.nix
index ec7df3e4daad..1042afdc1992 100644
--- a/pkgs/development/python-modules/persim/default.nix
+++ b/pkgs/development/python-modules/persim/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   deprecated,
   hopcroftkarp,
   joblib,
@@ -15,7 +16,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "persim";
   version = "0.3.8";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -25,7 +26,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-4T0YWEF2uKdk0W1+Vt8I3Mi6ZsazJXoHI0W+O9WbpA0=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     deprecated
     hopcroftkarp
     joblib
