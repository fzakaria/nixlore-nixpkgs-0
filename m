From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vpype: init at 1.15.0
Date: Sat, 06 Jun 2026 13:43:45 +0000
Message-ID: <528799.patch.9860fd036eaa@nixpkgs.nixlore.dev>
In-Reply-To: <528799@nixpkgs.nixlore.dev>
References: <528799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528799/commits/9860fd036eaaa87dca28c133c6fa2008aa478d86
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vpype/default.nix          | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/vpype/default.nix

diff --git a/pkgs/development/python-modules/vpype/default.nix b/pkgs/development/python-modules/vpype/default.nix
new file mode 100644
index 000000000000..f1549400c16f
--- /dev/null
+++ b/pkgs/development/python-modules/vpype/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  asteval,
+  cachetools,
+  click,
+  moderngl,
+  multiprocess,
+  numpy,
+  pnoise,
+  pyphen,
+  scipy,
+  shapely,
+  svgelements,
+  svgwrite,
+  tomli,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vpype";
+  version = "1.15.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-CQofiMiII43wdE3gF5udnzgpzYi6xguISQ4+OXqErtM=";
+  };
+
+  pythonRelaxDeps = [ "pyphen" ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    asteval
+    cachetools
+    click
+    moderngl
+    multiprocess
+    numpy
+    pnoise
+    pyphen
+    scipy
+    shapely
+    svgelements
+    svgwrite
+    tomli
+  ];
+
+  meta = {
+    changelog = "https://github.com/abey79/vpype/blob/${finalAttrs.version}/CHANGELOG.md";
+    description = "Swiss-Army-knife command-line/libary tool for plotter vector graphics";
+    homepage = "https://github.com/abey79/vpype";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kybe236 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9940f1ae2498..666ab3010999 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21252,6 +21252,8 @@ self: super: with self; {
 
   vprof = callPackage ../development/python-modules/vprof { };
 
+  vpype = callPackage ../development/python-modules/vpype { };
+
   vqgan-jax = callPackage ../development/python-modules/vqgan-jax { };
 
   vsts = callPackage ../development/python-modules/vsts { };
