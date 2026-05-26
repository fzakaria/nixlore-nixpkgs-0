From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.mlx-{bin,metal}: share wheel release metadata
Date: Tue, 26 May 2026 15:35:47 +0000
Message-ID: <524484.patch.f9273e0e9e1e@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484/commits/f9273e0e9e1e9f72baf370960067213bc9a822f7
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlx-metal/default.nix      | 33 -----------------
 pkgs/development/python-modules/mlx/bin.nix   | 22 +++++-------
 pkgs/development/python-modules/mlx/metal.nix | 35 +++++++++++++++++++
 .../python-modules/mlx/wheel-sources.nix      | 21 +++++++++++
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 65 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/development/python-modules/mlx-metal/default.nix
 create mode 100644 pkgs/development/python-modules/mlx/metal.nix
 create mode 100644 pkgs/development/python-modules/mlx/wheel-sources.nix

diff --git a/pkgs/development/python-modules/mlx-metal/default.nix b/pkgs/development/python-modules/mlx-metal/default.nix
deleted file mode 100644
index 7ffcf69d3e41..000000000000
--- a/pkgs/development/python-modules/mlx-metal/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildPythonPackage,
-  fetchPypi,
-  lib,
-}:
-
-buildPythonPackage rec {
-  pname = "mlx-metal";
-  version = "0.31.2";
-  format = "wheel";
-  __structuredAttrs = true;
-
-  src = fetchPypi {
-    pname = "mlx_metal";
-    inherit version;
-    format = "wheel";
-    dist = "py3";
-    python = "py3";
-    abi = "none";
-    platform = "macosx_14_0_arm64";
-    hash = "sha256-slOFvO4Y/BlAkiVbi1O5o9hInrZQ5ZFg8bV6rdB6otw=";
-  };
-
-  meta = {
-    description = "Prebuilt Metal runtime for MLX";
-    homepage = "https://github.com/ml-explore/mlx";
-    changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kinnrai ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = [ "aarch64-darwin" ];
-  };
-}
diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index d22bed2696e5..edae305ea3ff 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -9,7 +9,8 @@
 }:
 
 let
-  version = "0.31.2";
+  wheelSources = import ./wheel-sources.nix;
+  inherit (wheelSources) version;
   inherit (python) pythonVersion;
 
   getSrcFromPypi =
@@ -31,18 +32,7 @@ let
       abi = dist;
     };
 
-  srcs = {
-    "3.13-aarch64-darwin" = getSrcFromPypi {
-      platform = "macosx_14_0_arm64";
-      dist = "cp313";
-      hash = "sha256-Gz+w3alVsNVSzle91vQrMwmrIbBn5AWH1oSEQ9MH6R8=";
-    };
-    "3.14-aarch64-darwin" = getSrcFromPypi {
-      platform = "macosx_14_0_arm64";
-      dist = "cp314";
-      hash = "sha256-oTyc4jw97vaqWgkxXnlT4aXcMR6FH6Fvx0yB+yUJwLk=";
-    };
-  };
+  srcs = lib.mapAttrs (_: source: getSrcFromPypi source) wheelSources.mlx;
 in
 buildPythonPackage (finalAttrs: {
   pname = "mlx";
@@ -56,7 +46,11 @@ buildPythonPackage (finalAttrs: {
     srcs."${pythonVersion}-${stdenv.hostPlatform.system}"
       or (throw "mlx-bin is only supported on Python ${builtins.concatStringsSep ", " (builtins.attrNames srcs)}");
 
-  dependencies = [ mlx-metal ];
+  # Upstream pins the Metal runtime to the same release as the Python wheel.
+  dependencies =
+    assert lib.assertMsg (mlx-metal.version == finalAttrs.version)
+      "mlx-bin ${finalAttrs.version} requires mlx-metal ${finalAttrs.version}, but got ${mlx-metal.version}";
+    [ mlx-metal ];
 
   postInstall = ''
     # The Python wheel expects libmlx.dylib and mlx.metallib to live under
diff --git a/pkgs/development/python-modules/mlx/metal.nix b/pkgs/development/python-modules/mlx/metal.nix
new file mode 100644
index 000000000000..c641bd5d6b9c
--- /dev/null
+++ b/pkgs/development/python-modules/mlx/metal.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+}:
+
+let
+  wheelSources = import ./wheel-sources.nix;
+in
+buildPythonPackage rec {
+  pname = "mlx-metal";
+  inherit (wheelSources) version;
+  format = "wheel";
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "mlx_metal";
+    inherit version;
+    format = "wheel";
+    dist = "py3";
+    python = "py3";
+    abi = "none";
+    inherit (wheelSources.mlx-metal) platform hash;
+  };
+
+  meta = {
+    description = "Prebuilt Metal runtime for MLX";
+    homepage = "https://github.com/ml-explore/mlx";
+    changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kinnrai ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/development/python-modules/mlx/wheel-sources.nix b/pkgs/development/python-modules/mlx/wheel-sources.nix
new file mode 100644
index 000000000000..8babf817c2ef
--- /dev/null
+++ b/pkgs/development/python-modules/mlx/wheel-sources.nix
@@ -0,0 +1,21 @@
+{
+  version = "0.31.2";
+
+  mlx = {
+    "3.13-aarch64-darwin" = {
+      platform = "macosx_14_0_arm64";
+      dist = "cp313";
+      hash = "sha256-Gz+w3alVsNVSzle91vQrMwmrIbBn5AWH1oSEQ9MH6R8=";
+    };
+    "3.14-aarch64-darwin" = {
+      platform = "macosx_14_0_arm64";
+      dist = "cp314";
+      hash = "sha256-oTyc4jw97vaqWgkxXnlT4aXcMR6FH6Fvx0yB+yUJwLk=";
+    };
+  };
+
+  mlx-metal = {
+    platform = "macosx_14_0_arm64";
+    hash = "sha256-slOFvO4Y/BlAkiVbi1O5o9hInrZQ5ZFg8bV6rdB6otw=";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39101bcecc79..839c42f9e490 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11074,7 +11074,7 @@ self: super: with self; {
 
   mlx-lm = callPackage ../development/python-modules/mlx-lm { };
 
-  mlx-metal = callPackage ../development/python-modules/mlx-metal { };
+  mlx-metal = callPackage ../development/python-modules/mlx/metal.nix { };
 
   mlx-vlm = callPackage ../development/python-modules/mlx-vlm { };
 
