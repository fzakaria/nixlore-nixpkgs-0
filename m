From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.xnat: rename from xnatpy
Date: Sun, 01 Nov 2026 04:14:10 +0000
Message-ID: <581641.patch.87a89206fe8a@nixpkgs.nixlore.dev>
In-Reply-To: <581641@nixpkgs.nixlore.dev>
References: <581641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581641/commits/87a89206fe8a42ed37fe644f93f46a2ef011ca63
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xnat/default.nix           | 64 +++++++++++++++++++
 .../python-modules/xnatpy/default.nix         | 64 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 66 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/development/python-modules/xnat/default.nix
 delete mode 100644 pkgs/development/python-modules/xnatpy/default.nix

diff --git a/pkgs/development/python-modules/xnat/default.nix b/pkgs/development/python-modules/xnat/default.nix
new file mode 100644
index 000000000000..cc64d0fc82ed
--- /dev/null
+++ b/pkgs/development/python-modules/xnat/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  versioningit,
+  click,
+  click-option-group,
+  importlib-metadata,
+  isodate,
+  progressbar2,
+  pydicom,
+  python-dateutil,
+  pyyaml,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "xnat";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-2hU+fUu058G+z/ecncQJd1D1b3e+9KpbnCxEb+VPWa0=";
+  };
+
+  build-system = [
+    hatchling
+    versioningit
+  ];
+
+  dependencies = [
+    click
+    click-option-group
+    importlib-metadata
+    isodate
+    progressbar2
+    pydicom
+    python-dateutil
+    pyyaml
+    requests
+  ];
+
+  pythonRelaxDeps = [
+    "importlib-metadata"
+    "python-dateutil"
+    "pydicom"
+  ];
+
+  # tests missing in PyPI dist and require network access and Docker container
+  doCheck = false;
+
+  pythonImportsCheck = [ "xnat" ];
+
+  meta = {
+    homepage = "https://xnat.readthedocs.io";
+    description = "New XNAT client (distinct from pyxnat) that exposes XNAT objects/functions as Python objects/functions";
+    changelog = "https://gitlab.com/radiology/infrastructure/xnatpy/-/blob/${finalAttrs.version}/CHANGELOG?ref_type=tags";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    mainProgram = "xnat";
+  };
+})
diff --git a/pkgs/development/python-modules/xnatpy/default.nix b/pkgs/development/python-modules/xnatpy/default.nix
deleted file mode 100644
index cc64d0fc82ed..000000000000
--- a/pkgs/development/python-modules/xnatpy/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  hatchling,
-  versioningit,
-  click,
-  click-option-group,
-  importlib-metadata,
-  isodate,
-  progressbar2,
-  pydicom,
-  python-dateutil,
-  pyyaml,
-  requests,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "xnat";
-  version = "0.8.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-2hU+fUu058G+z/ecncQJd1D1b3e+9KpbnCxEb+VPWa0=";
-  };
-
-  build-system = [
-    hatchling
-    versioningit
-  ];
-
-  dependencies = [
-    click
-    click-option-group
-    importlib-metadata
-    isodate
-    progressbar2
-    pydicom
-    python-dateutil
-    pyyaml
-    requests
-  ];
-
-  pythonRelaxDeps = [
-    "importlib-metadata"
-    "python-dateutil"
-    "pydicom"
-  ];
-
-  # tests missing in PyPI dist and require network access and Docker container
-  doCheck = false;
-
-  pythonImportsCheck = [ "xnat" ];
-
-  meta = {
-    homepage = "https://xnat.readthedocs.io";
-    description = "New XNAT client (distinct from pyxnat) that exposes XNAT objects/functions as Python objects/functions";
-    changelog = "https://gitlab.com/radiology/infrastructure/xnatpy/-/blob/${finalAttrs.version}/CHANGELOG?ref_type=tags";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bcdarwin ];
-    mainProgram = "xnat";
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6724a4add2f..d5704c83edf1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -843,6 +843,7 @@ mapAliases {
   xcaplib = warnAlias "'xcaplib' has been renamed to/replaced by 'python3-xcaplib'" python3-xcaplib; # added 2026-10-21
   xlib = python-xlib; # added 2026-06-21
   XlsxWriter = throw "'XlsxWriter' has been renamed to/replaced by 'xlsxwriter'"; # Converted to throw 2025-10-29
+  xnatpy = xnat; # added 2026-11-01
   y-py = throw "'y-py' has been removed as it was archived upstream; consider using 'pycrdt' instead"; # Added 2026-01-21
   Yapsy = throw "'Yapsy' has been renamed to/replaced by 'yapsy'"; # Converted to throw 2025-10-29
   yasi = throw "'yasi' has been removed as it is unmaintained upstream"; # Added 2026-01-31
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c5353b3f346..68bee2d063f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23049,7 +23049,7 @@ self: super: with self; {
 
   xmpppy = callPackage ../development/python-modules/xmpppy { };
 
-  xnatpy = callPackage ../development/python-modules/xnatpy { };
+  xnat = callPackage ../development/python-modules/xnat { };
 
   xnd = callPackage ../development/python-modules/xnd { };
 
