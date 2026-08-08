From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quast: use python3Packages, python3
Date: Sat, 08 Aug 2026 19:35:27 +0000
Message-ID: <550573.patch.c52bf47992e9@nixpkgs.nixlore.dev>
In-Reply-To: <550573@nixpkgs.nixlore.dev>
References: <550573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550573/commits/c52bf47992e9c7d04a7ce34e0b7cf0cc6c5a1f33
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quast/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/qu/quast/package.nix b/pkgs/by-name/qu/quast/package.nix
index 84dbd28329b8..5dfd8a4b7b06 100644
--- a/pkgs/by-name/qu/quast/package.nix
+++ b/pkgs/by-name/qu/quast/package.nix
@@ -3,16 +3,12 @@
   stdenv,
   fetchurl,
   python3Packages,
+  python3,
   zlib,
   bash,
 }:
 
-let
-  pythonPackages = python3Packages;
-  inherit (pythonPackages) python;
-in
-
-pythonPackages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "quast";
   version = "5.3.0";
   format = "other";
@@ -22,7 +18,7 @@ pythonPackages.buildPythonApplication rec {
     hash = "sha256-rJ26A++dClHXqeLFaCYQTnjzQPYmOjrTk2SEQt68dOw=";
   };
 
-  pythonPath = with pythonPackages; [
+  pythonPath = with python3Packages; [
     simplejson
     joblib
     setuptools
@@ -39,10 +35,10 @@ pythonPackages.buildPythonApplication rec {
   installPhase = ''
     substituteInPlace quast_libs/bedtools/Makefile \
       --replace "/bin/bash" "${bash}/bin/bash"
-    mkdir -p "$out/${python.sitePackages}"
-    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
-    ${python.pythonOnBuildForHost.interpreter} setup.py install \
-      --install-lib=$out/${python.sitePackages} \
+    mkdir -p "$out/${python3.sitePackages}"
+    export PYTHONPATH="$out/${python3.sitePackages}:$PYTHONPATH"
+    ${python3.pythonOnBuildForHost.interpreter} setup.py install \
+      --install-lib=$out/${python3.sitePackages} \
       --prefix="$out"
   '';
 
