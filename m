From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.mlx{,-bin,-metal}: add Darwin wheel packaging
Date: Tue, 26 May 2026 15:35:46 +0000
Message-ID: <524484.patch.0903c89a5113@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484/commits/0903c89a5113dedafe5449982493efb217b32d02
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlx-metal/default.nix      | 33 +++++++
 pkgs/development/python-modules/mlx/bin.nix   | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 125 insertions(+)
 create mode 100644 pkgs/development/python-modules/mlx-metal/default.nix
 create mode 100644 pkgs/development/python-modules/mlx/bin.nix

diff --git a/pkgs/development/python-modules/mlx-metal/default.nix b/pkgs/development/python-modules/mlx-metal/default.nix
new file mode 100644
index 000000000000..7ffcf69d3e41
--- /dev/null
+++ b/pkgs/development/python-modules/mlx-metal/default.nix
@@ -0,0 +1,33 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+}:
+
+buildPythonPackage rec {
+  pname = "mlx-metal";
+  version = "0.31.2";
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
+    platform = "macosx_14_0_arm64";
+    hash = "sha256-slOFvO4Y/BlAkiVbi1O5o9hInrZQ5ZFg8bV6rdB6otw=";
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
diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
new file mode 100644
index 000000000000..d22bed2696e5
--- /dev/null
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -0,0 +1,88 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  mlx-metal,
+  python,
+  runCommand,
+  stdenv,
+}:
+
+let
+  version = "0.31.2";
+  inherit (python) pythonVersion;
+
+  getSrcFromPypi =
+    {
+      platform,
+      dist,
+      hash,
+    }:
+    fetchPypi {
+      pname = "mlx";
+      inherit
+        version
+        platform
+        dist
+        hash
+        ;
+      format = "wheel";
+      python = dist;
+      abi = dist;
+    };
+
+  srcs = {
+    "3.13-aarch64-darwin" = getSrcFromPypi {
+      platform = "macosx_14_0_arm64";
+      dist = "cp313";
+      hash = "sha256-Gz+w3alVsNVSzle91vQrMwmrIbBn5AWH1oSEQ9MH6R8=";
+    };
+    "3.14-aarch64-darwin" = getSrcFromPypi {
+      platform = "macosx_14_0_arm64";
+      dist = "cp314";
+      hash = "sha256-oTyc4jw97vaqWgkxXnlT4aXcMR6FH6Fvx0yB+yUJwLk=";
+    };
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "mlx";
+  inherit version;
+  format = "wheel";
+  __structuredAttrs = true;
+
+  disabled = !(srcs ? "${pythonVersion}-${stdenv.hostPlatform.system}");
+
+  src =
+    srcs."${pythonVersion}-${stdenv.hostPlatform.system}"
+      or (throw "mlx-bin is only supported on Python ${builtins.concatStringsSep ", " (builtins.attrNames srcs)}");
+
+  dependencies = [ mlx-metal ];
+
+  postInstall = ''
+    # The Python wheel expects libmlx.dylib and mlx.metallib to live under
+    # mlx/lib next to the extension module, but those files are shipped by the
+    # separate mlx-metal wheel.
+    ln -s ${mlx-metal}/${python.sitePackages}/mlx/lib $out/${python.sitePackages}/mlx/lib
+  '';
+
+  pythonImportsCheck = [ "mlx" ];
+
+  passthru.tests.linkedMetalRuntime =
+    runCommand "python${python.pythonVersion}-mlx-bin-linked-metal-runtime" { }
+      ''
+        test -L ${finalAttrs.finalPackage}/${python.sitePackages}/mlx/lib
+        test -e ${finalAttrs.finalPackage}/${python.sitePackages}/mlx/lib/libmlx.dylib
+        test -e ${finalAttrs.finalPackage}/${python.sitePackages}/mlx/lib/mlx.metallib
+        touch $out
+      '';
+
+  meta = {
+    description = "Prebuilt MLX wheel for Apple silicon with Metal runtime";
+    homepage = "https://github.com/ml-explore/mlx";
+    changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kinnrai ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "aarch64-darwin" ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 33447fd4ffaa..39101bcecc79 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11070,8 +11070,12 @@ self: super: with self; {
 
   mlx = callPackage ../development/python-modules/mlx { };
 
+  mlx-bin = callPackage ../development/python-modules/mlx/bin.nix { };
+
   mlx-lm = callPackage ../development/python-modules/mlx-lm { };
 
+  mlx-metal = callPackage ../development/python-modules/mlx-metal { };
+
   mlx-vlm = callPackage ../development/python-modules/mlx-vlm { };
 
   mlxtend = callPackage ../development/python-modules/mlxtend { };
