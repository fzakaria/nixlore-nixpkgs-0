From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.obspy: 1.4.2-unstable-2025-08-21 -> 1.5.1
Date: Tue, 15 Sep 2026 14:00:31 +0000
Message-ID: <563593.patch.a2a2401bb189@nixpkgs.nixlore.dev>
In-Reply-To: <563593@nixpkgs.nixlore.dev>
References: <563593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563593/commits/a2a2401bb189ea8b61a5c51208b99eca2267e5ec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/obspy/obspy/compare/75bac0c96aa04a0e233e72a7c89ebe97a3b48954...75bac0c96aa04a0e233e72a7c89ebe97a3b48954

Changelog: https://github.com/obspy/obspy/releases/tag/v1.4.2
---
 .../python-modules/obspy/default.nix          | 71 ++++++++++++++++---
 1 file changed, 62 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/obspy/default.nix b/pkgs/development/python-modules/obspy/default.nix
index c9dd4f7b46a2..8471099a23dd 100644
--- a/pkgs/development/python-modules/obspy/default.nix
+++ b/pkgs/development/python-modules/obspy/default.nix
@@ -14,24 +14,40 @@
   requests,
   scipy,
   sqlalchemy,
+
+  # optional-dependencies
+  cartopy,
+  geographiclib,
+  pyshp,
+
+  # tests
+  packaging,
+  pyproj,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "obspy";
-  version = "1.4.2-unstable-2025-08-21";
+  version = "1.5.1";
   pyproject = true;
+  __structuredAttrs = true;
 
-  # Applies a gcc fix that can't be applied as a patch due to other repo changes
   src = fetchFromGitHub {
     owner = "obspy";
     repo = "obspy";
-    rev = "75bac0c96aa04a0e233e72a7c89ebe97a3b48954";
-    hash = "sha256-B55tVae8NRZZclekTvnxiFUk/bVijk7GpaccPFh15Xc=";
+    tag = finalAttrs.version;
+    hash = "sha256-bR1+0ohf6kS5nOTC8INuFesFRc+fsnjYZFEzZpuV2i4=";
   };
 
-  build-system = [ setuptools ];
+  postPatch =
+    # `setup.py` and `obspy.__version__` both determine the version through `git describe` and fall
+    # back to this file when that fails (which it does in the sandbox).
+    ''
+      echo "${finalAttrs.version}" > obspy/RELEASE-VERSION
+    '';
 
-  pythonRelaxDeps = [ "sqlalchemy" ];
+  build-system = [ setuptools ];
 
   dependencies = [
     decorator
@@ -40,18 +56,55 @@ buildPythonPackage (finalAttrs: {
     numpy
     requests
     scipy
+    setuptools
     sqlalchemy
   ];
 
-  # Tests require Internet access.
-  doCheck = false;
+  optional-dependencies = {
+    geo = [ geographiclib ];
+    imaging = [ cartopy ];
+    "io.shapefile" = [ pyshp ];
+  };
 
   pythonImportsCheck = [ "obspy" ];
 
+  # Darwin's `strip` misdetects the binary test fixtures that start with a long run of NUL bytes
+  # (`*.QBN`, some SEG-Y files) as object files and truncates them to a 24-byte stub.
+  stripExclude = [ "*/tests/data/*" ];
+
+  nativeCheckInputs = [
+    packaging
+    pyproj
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  preCheck =
+    # The C extensions are not built in-tree, so run the test suite against the installed package.
+    ''
+      cd "$TMPDIR"
+    '';
+
+  # Collect from the installed package, not from the source tree.
+  pytestFlags = [
+    "--pyargs"
+    "obspy"
+  ];
+
+  disabledTests = [
+    # Require internet access (`cartopy` downloads Natural Earth map data)
+    "test_combined_station_event_plot"
+    "test_location_plot_global"
+    "test_location_plot_local"
+    "test_location_plot_ortho"
+    "test_plot_farfield_without_quiver_with_maps"
+  ];
+
   meta = {
     description = "Python framework for seismological observatories";
     homepage = "https://www.obspy.org";
-    changelog = "https://github.com/obspy/obspy/releases/tag/v1.4.2";
+    changelog = "https://github.com/obspy/obspy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl3Only;
     maintainers = [ lib.maintainers.ametrine ];
   };
