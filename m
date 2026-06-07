From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.update-copyright: migrate to pyproject
Date: Sun, 07 Jun 2026 21:12:53 +0000
Message-ID: <529259.patch.3941ea6656c9@nixpkgs.nixlore.dev>
In-Reply-To: <529259@nixpkgs.nixlore.dev>
References: <529259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529259/commits/3941ea6656c9dccdd0cabe4eb71545adc5752650
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/update-copyright/default.nix     | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/update-copyright/default.nix b/pkgs/development/python-modules/update-copyright/default.nix
index 67f4883a6797..8712d5494d7b 100644
--- a/pkgs/development/python-modules/update-copyright/default.nix
+++ b/pkgs/development/python-modules/update-copyright/default.nix
@@ -3,26 +3,31 @@
   buildPythonPackage,
   fetchPypi,
   isPy3k,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "update-copyright";
   version = "0.6.2";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
   disabled = !isPy3k;
 
-  # Has no tests
-  doCheck = false;
-
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "update-copyright";
     sha256 = "17ybdgbdc62yqhda4kfy1vcs1yzp78d91qfhj5zbvz1afvmvdk7z";
   };
 
+  build-system = [
+    setuptools
+  ];
+
+  # Has no tests
+  doCheck = false;
+
   meta = {
     description = "Automatic copyright update tool";
     mainProgram = "update-copyright.py";
