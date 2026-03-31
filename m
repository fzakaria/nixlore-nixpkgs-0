From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] python3Packages.gz-math: install bindings into sitePackages
Date: Tue, 31 Mar 2026 08:55:33 +0000
Message-ID: <505237.patch.93b227b55883@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/93b227b5588372e97b9f71e8addad084c312539e
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gz-math installs its Python bindings to $out/lib/python, which is not
on sys.path, so `toPythonModule (pkgs.gz-math)` exposed a module that
could not be imported. Copy the bindings into sitePackages instead and
assert they import.

Also build the bindings against the Python being wrapped, so
pythonXYPackages.gz-math matches its interpreter rather than always
using the default python3.

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 .../python-modules/gz-math/default.nix        | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gz-math/default.nix b/pkgs/development/python-modules/gz-math/default.nix
index d755984c7fbf..24c59d73137b 100644
--- a/pkgs/development/python-modules/gz-math/default.nix
+++ b/pkgs/development/python-modules/gz-math/default.nix
@@ -1,6 +1,35 @@
 {
+  buildPythonPackage,
+  python,
   pkgs,
-  toPythonModule,
 }:
 
-toPythonModule (pkgs.gz-math)
+let
+  gz-math = pkgs.gz-math.override { python3Packages = python.pkgs; };
+in
+buildPythonPackage {
+  pname = "gz-math";
+  inherit (gz-math) version;
+  pyproject = false;
+
+  # The bindings are built by the C++ package; this just places them in
+  # site-packages for the selected interpreter.
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/${python.sitePackages}"
+    cp -r ${gz-math}/lib/python/. "$out/${python.sitePackages}/"
+    runHook postInstall
+  '';
+
+  dependencies = [ ];
+
+  pythonImportsCheck = [
+    "gz.math"
+  ];
+
+  meta = gz-math.meta // {
+    description = "Python bindings for gz-math";
+  };
+}
