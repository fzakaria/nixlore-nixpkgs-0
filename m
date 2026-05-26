From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.mlx-metal: add macOS wheel variants
Date: Tue, 26 May 2026 15:35:51 +0000
Message-ID: <524484.patch.053ac1708470@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484/commits/053ac1708470993794cb01e4f2866530f45261dc
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/bin.nix   | 12 ++++----
 pkgs/development/python-modules/mlx/metal.nix | 28 ++++++++++++-------
 .../python-modules/mlx/update-wheels.nix      | 24 ++++++++--------
 .../python-modules/mlx/wheel-sources.nix      | 15 ++++++++--
 pkgs/top-level/python-packages.nix            |  4 +++
 5 files changed, 52 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index 6e117b831c89..6f95e064d93b 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -13,6 +13,7 @@ let
   wheelSources = import ./wheel-sources.nix;
   inherit (wheelSources) version;
   inherit (python) pythonVersion;
+  sourceKey = "${pythonVersion}-${stdenv.hostPlatform.system}";
 
   getSrcFromPypi =
     {
@@ -41,11 +42,9 @@ buildPythonPackage (finalAttrs: {
   format = "wheel";
   __structuredAttrs = true;
 
-  disabled = !(srcs ? "${pythonVersion}-${stdenv.hostPlatform.system}");
+  disabled = !(srcs ? ${sourceKey});
 
-  src =
-    srcs."${pythonVersion}-${stdenv.hostPlatform.system}"
-      or (throw "mlx-bin is only supported on Python ${builtins.concatStringsSep ", " (builtins.attrNames srcs)}");
+  src = srcs.${sourceKey} or (throw "mlx-bin: unsupported Python version or system: ${sourceKey}");
 
   # Upstream pins the Metal runtime to the same release as the Python wheel.
   dependencies =
@@ -64,8 +63,9 @@ buildPythonPackage (finalAttrs: {
 
   passthru.updateScript = callPackage ./update-wheels.nix { };
 
-  passthru.srcs = srcs // {
-    metal = mlx-metal.src;
+  passthru.srcs = {
+    mlx = srcs;
+    mlx-metal = mlx-metal.srcs;
     testSource = fetchFromGitHub {
       owner = "ml-explore";
       repo = "mlx";
diff --git a/pkgs/development/python-modules/mlx/metal.nix b/pkgs/development/python-modules/mlx/metal.nix
index 297b1220bf06..80fadb9db1ac 100644
--- a/pkgs/development/python-modules/mlx/metal.nix
+++ b/pkgs/development/python-modules/mlx/metal.nix
@@ -3,10 +3,23 @@
   callPackage,
   fetchPypi,
   lib,
+  macosVariant ? "14",
 }:
 
 let
   wheelSources = import ./wheel-sources.nix;
+  srcs = lib.mapAttrs (
+    _: source:
+    fetchPypi {
+      pname = "mlx_metal";
+      inherit (wheelSources) version;
+      format = "wheel";
+      dist = "py3";
+      python = "py3";
+      abi = "none";
+      inherit (source) platform hash;
+    }
+  ) wheelSources.mlx-metal;
 in
 buildPythonPackage rec {
   pname = "mlx-metal";
@@ -14,17 +27,12 @@ buildPythonPackage rec {
   format = "wheel";
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "mlx_metal";
-    inherit version;
-    format = "wheel";
-    dist = "py3";
-    python = "py3";
-    abi = "none";
-    inherit (wheelSources.mlx-metal) platform hash;
-  };
+  src = srcs.${macosVariant} or (throw "mlx-metal: unsupported macOS wheel variant ${macosVariant}");
 
-  passthru.updateScript = callPackage ./update-wheels.nix { };
+  passthru = {
+    inherit macosVariant srcs;
+    updateScript = callPackage ./update-wheels.nix { };
+  };
 
   meta = {
     description = "Prebuilt Metal runtime for MLX";
diff --git a/pkgs/development/python-modules/mlx/update-wheels.nix b/pkgs/development/python-modules/mlx/update-wheels.nix
index 8b322438c8b0..638aba5515c6 100644
--- a/pkgs/development/python-modules/mlx/update-wheels.nix
+++ b/pkgs/development/python-modules/mlx/update-wheels.nix
@@ -3,6 +3,13 @@
   nix-update-script,
 }:
 
+let
+  wheelSources = import ./wheel-sources.nix;
+  subpackages =
+    map (name: ''srcs.mlx."${name}"'') (builtins.attrNames wheelSources.mlx)
+    ++ map (name: ''srcs.mlx-metal."${name}"'') (builtins.attrNames wheelSources.mlx-metal)
+    ++ [ "srcs.testSource" ];
+in
 nix-update-script {
   # Both packages update the same release and all of its sources.
   attrPath = "python3Packages.mlx-bin";
@@ -11,17 +18,8 @@ nix-update-script {
     "--override-filename=pkgs/development/python-modules/mlx/wheel-sources.nix"
     "--no-src"
   ]
-  ++
-    lib.concatMap
-      (name: [
-        "--subpackage"
-        ''srcs."${name}"''
-      ])
-      (
-        builtins.attrNames (import ./wheel-sources.nix).mlx
-        ++ [
-          "metal"
-          "testSource"
-        ]
-      );
+  ++ lib.concatMap (path: [
+    "--subpackage"
+    path
+  ]) subpackages;
 }
diff --git a/pkgs/development/python-modules/mlx/wheel-sources.nix b/pkgs/development/python-modules/mlx/wheel-sources.nix
index c86f6024d2a3..fbca810f4e0d 100644
--- a/pkgs/development/python-modules/mlx/wheel-sources.nix
+++ b/pkgs/development/python-modules/mlx/wheel-sources.nix
@@ -17,7 +17,18 @@
   };
 
   mlx-metal = {
-    platform = "macosx_14_0_arm64";
-    hash = "sha256-slOFvO4Y/BlAkiVbi1O5o9hInrZQ5ZFg8bV6rdB6otw=";
+    "14" = {
+      platform = "macosx_14_0_arm64";
+      hash = "sha256-slOFvO4Y/BlAkiVbi1O5o9hInrZQ5ZFg8bV6rdB6otw=";
+    };
+    "15" = {
+      platform = "macosx_15_0_arm64";
+      hash = "sha256-6dTl/ObKEKh6DjiFl/mVGa1ZTQnmdHCLUxK9i9T1mX0=";
+    };
+    # Includes NAX kernels for supported GPUs running macOS 26.2 or newer.
+    "26" = {
+      platform = "macosx_26_0_arm64";
+      hash = "sha256-hP+2DuUD8D62hPX7Fo1c/zHioWt/J8FzHq92Yr1um0Y=";
+    };
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 839c42f9e490..a18899dda415 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11076,6 +11076,10 @@ self: super: with self; {
 
   mlx-metal = callPackage ../development/python-modules/mlx/metal.nix { };
 
+  mlx-metal-macos15 = self.mlx-metal.override { macosVariant = "15"; };
+
+  mlx-metal-macos26 = self.mlx-metal.override { macosVariant = "26"; };
+
   mlx-vlm = callPackage ../development/python-modules/mlx-vlm { };
 
   mlxtend = callPackage ../development/python-modules/mlxtend { };
