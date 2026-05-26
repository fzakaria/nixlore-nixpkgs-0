From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.mlx-{bin,metal}: add coordinated update script
Date: Tue, 26 May 2026 15:35:49 +0000
Message-ID: <524484.patch.f8b2bde3c590@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484/commits/f8b2bde3c5900c57165cf1de55472a13026cdc10
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/bin.nix   | 15 ++++++++---
 pkgs/development/python-modules/mlx/metal.nix |  3 +++
 .../python-modules/mlx/update-wheels.nix      | 27 +++++++++++++++++++
 3 files changed, 41 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/mlx/update-wheels.nix

diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index 4b2408b4eb92..e998ba830cea 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -62,10 +62,11 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "mlx" ];
 
-  passthru.tests = callPackage ./tests.nix {
-    mlx = finalAttrs.finalPackage;
-    metalSupport = true;
-    src = fetchFromGitHub {
+  passthru.updateScript = callPackage ./update-wheels.nix { };
+
+  passthru.srcs = srcs // {
+    metal = mlx-metal.src;
+    testSource = fetchFromGitHub {
       owner = "ml-explore";
       repo = "mlx";
       tag = "v${finalAttrs.version}";
@@ -73,6 +74,12 @@ buildPythonPackage (finalAttrs: {
     };
   };
 
+  passthru.tests = callPackage ./tests.nix {
+    mlx = finalAttrs.finalPackage;
+    metalSupport = true;
+    src = finalAttrs.passthru.srcs.testSource;
+  };
+
   meta = {
     description = "Prebuilt MLX wheel for Apple silicon with Metal runtime";
     homepage = "https://github.com/ml-explore/mlx";
diff --git a/pkgs/development/python-modules/mlx/metal.nix b/pkgs/development/python-modules/mlx/metal.nix
index c641bd5d6b9c..0b687e1af09d 100644
--- a/pkgs/development/python-modules/mlx/metal.nix
+++ b/pkgs/development/python-modules/mlx/metal.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  callPackage,
   fetchPypi,
   lib,
 }:
@@ -23,6 +24,8 @@ buildPythonPackage rec {
     inherit (wheelSources.mlx-metal) platform hash;
   };
 
+  passthru.updateScript = callPackage ./update-wheels.nix { };
+
   meta = {
     description = "Prebuilt Metal runtime for MLX";
     homepage = "https://github.com/ml-explore/mlx";
diff --git a/pkgs/development/python-modules/mlx/update-wheels.nix b/pkgs/development/python-modules/mlx/update-wheels.nix
new file mode 100644
index 000000000000..8b322438c8b0
--- /dev/null
+++ b/pkgs/development/python-modules/mlx/update-wheels.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  nix-update-script,
+}:
+
+nix-update-script {
+  # Both packages update the same release and all of its sources.
+  attrPath = "python3Packages.mlx-bin";
+  extraArgs = [
+    "--url=mirror://pypi/m/mlx/"
+    "--override-filename=pkgs/development/python-modules/mlx/wheel-sources.nix"
+    "--no-src"
+  ]
+  ++
+    lib.concatMap
+      (name: [
+        "--subpackage"
+        ''srcs."${name}"''
+      ])
+      (
+        builtins.attrNames (import ./wheel-sources.nix).mlx
+        ++ [
+          "metal"
+          "testSource"
+        ]
+      );
+}
