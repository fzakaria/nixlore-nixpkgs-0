From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.plover: add passthru.wrapPloverExes
Date: Sun, 10 May 2026 19:56:06 +0000
Message-ID: <518828.patch.a970e74ca3d4@nixpkgs.nixlore.dev>
In-Reply-To: <518828@nixpkgs.nixlore.dev>
References: <518828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518828/commits/a970e74ca3d4f47eac01bbd0a417bf8bbfbbb14d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow wrapping around the Python environment to avoid installation collisions.

Co-authored-by: Gavin John <gavinnjohn@gmail.com>
---
 pkgs/development/python-modules/plover/4.nix  |  7 ++++
 pkgs/development/python-modules/plover/5.nix  | 33 ++++++++++++++++
 .../plover/wrap-plover-exes.nix               | 38 +++++++++++++++++++
 3 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover/wrap-plover-exes.nix

diff --git a/pkgs/development/python-modules/plover/4.nix b/pkgs/development/python-modules/plover/4.nix
index 2abee7903a86..3df43d766896 100644
--- a/pkgs/development/python-modules/plover/4.nix
+++ b/pkgs/development/python-modules/plover/4.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  callPackage,
   fetchFromGitHub,
   versionCheckHook,
   appdirs,
@@ -87,6 +88,12 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "plover" ];
 
+  passthru = {
+    wrapPloverExes = callPackage ./wrap-plover-exes.nix {
+      plover = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "OpenSteno Plover stenography software";
     homepage = "https://www.openstenoproject.org/plover/";
diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
index f3e628bbb962..7918795adfd6 100644
--- a/pkgs/development/python-modules/plover/5.nix
+++ b/pkgs/development/python-modules/plover/5.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPackages,
   buildPythonPackage,
+  callPackage,
   fetchFromGitHub,
   versionCheckHook,
   appdirs,
@@ -153,6 +154,38 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "plover" ];
 
+  passthru = {
+    /**
+      Take a `python3.withPackage`-constructed derivation containing Plover
+      and return a new derivation containing only the plover executables,
+      avoiding collisions while installing Plover with plugins.
+
+      Use as
+      ```nix
+      { python3 }:
+      let
+        python3Overridden = python3.override {
+          packageOverrides =
+            final: previous:
+            {
+              plover = final.plover_5;
+              plover-lapwing-aio = previous.plover-lapwing-aio.overrideAttrs { };
+            };
+        };
+      in
+      python3Overridden.pkgs.plover.wrapPloverExes (
+        python3Overridden.withPackages (ps: with ps; [
+          plover
+          plover-lapwing-aio
+        ])
+      )
+      ```
+    */
+    wrapPloverExes = callPackage ./wrap-plover-exes.nix {
+      plover = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "OpenSteno Plover stenography software";
     homepage = "https://www.openstenoproject.org/plover/";
diff --git a/pkgs/development/python-modules/plover/wrap-plover-exes.nix b/pkgs/development/python-modules/plover/wrap-plover-exes.nix
new file mode 100644
index 000000000000..6eef995bec52
--- /dev/null
+++ b/pkgs/development/python-modules/plover/wrap-plover-exes.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  makeWrapper,
+  versionCheckHook,
+  plover,
+}:
+pythonEnv:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit pythonEnv;
+  pname = "plover-wrapper-with-plugins";
+  inherit (plover) version;
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "''${!outputBin}/bin"
+    for _pathFromPlover in ${lib.getBin plover}/bin/*; do
+      _nameFromPlover=$(basename "$_pathFromPlover")
+      makeWrapper "$pythonEnv/bin/$_nameFromPlover" "''${!outputBin}/bin/$_nameFromPlover"
+    done
+    runHook postInstall
+  '';
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  meta = removeAttrs plover.meta [
+    "attrs"
+    "position"
+    "references"
+    "validity"
+  ];
+})
