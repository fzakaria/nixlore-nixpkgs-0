From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyosmium: update pname to match python metadata
Date: Mon, 27 Jul 2026 11:39:50 +0000
Message-ID: <546265.patch.6a2061189846@nixpkgs.nixlore.dev>
In-Reply-To: <546265@nixpkgs.nixlore.dev>
References: <546265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546265/commits/6a2061189846da4adc381c5383173732db2785dd
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osmium/default.nix         | 74 +++++++++++++++++++
 .../python-modules/pyosmium/default.nix       | 74 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 77 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/development/python-modules/osmium/default.nix
 delete mode 100644 pkgs/development/python-modules/pyosmium/default.nix

diff --git a/pkgs/development/python-modules/osmium/default.nix b/pkgs/development/python-modules/osmium/default.nix
new file mode 100644
index 000000000000..ad446f84cfb5
--- /dev/null
+++ b/pkgs/development/python-modules/osmium/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cmake,
+  libosmium,
+  protozero,
+  expat,
+  bzip2,
+  zlib,
+  pybind11,
+  pytest-httpserver,
+  pytestCheckHook,
+  scikit-build-core,
+  ninja,
+  shapely,
+  werkzeug,
+  isPyPy,
+  lz4,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "osmium";
+  version = "4.3.1";
+  pyproject = true;
+
+  disabled = isPyPy;
+
+  src = fetchFromGitHub {
+    owner = "osmcode";
+    repo = "pyosmium";
+    tag = "v${version}";
+    hash = "sha256-lEkT+3R6200XarMW1oZcOzMLPviDcpG8kQilXVWOyu0=";
+  };
+
+  build-system = [
+    scikit-build-core
+    ninja
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    libosmium
+    protozero
+    expat
+    bzip2
+    zlib
+    pybind11
+    lz4
+  ];
+
+  dependencies = [ requests ];
+
+  preBuild = "cd ..";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    shapely
+    werkzeug
+    pytest-httpserver
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Python bindings for libosmium";
+    homepage = "https://osmcode.org/pyosmium";
+    changelog = "https://github.com/osmcode/pyosmium/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ sikmir ];
+  };
+}
diff --git a/pkgs/development/python-modules/pyosmium/default.nix b/pkgs/development/python-modules/pyosmium/default.nix
deleted file mode 100644
index fa20f2cfa3f2..000000000000
--- a/pkgs/development/python-modules/pyosmium/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  cmake,
-  libosmium,
-  protozero,
-  expat,
-  bzip2,
-  zlib,
-  pybind11,
-  pytest-httpserver,
-  pytestCheckHook,
-  scikit-build-core,
-  ninja,
-  shapely,
-  werkzeug,
-  isPyPy,
-  lz4,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "pyosmium";
-  version = "4.3.1";
-  pyproject = true;
-
-  disabled = isPyPy;
-
-  src = fetchFromGitHub {
-    owner = "osmcode";
-    repo = "pyosmium";
-    tag = "v${version}";
-    hash = "sha256-lEkT+3R6200XarMW1oZcOzMLPviDcpG8kQilXVWOyu0=";
-  };
-
-  build-system = [
-    scikit-build-core
-    ninja
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    libosmium
-    protozero
-    expat
-    bzip2
-    zlib
-    pybind11
-    lz4
-  ];
-
-  dependencies = [ requests ];
-
-  preBuild = "cd ..";
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    shapely
-    werkzeug
-    pytest-httpserver
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  meta = {
-    description = "Python bindings for libosmium";
-    homepage = "https://osmcode.org/pyosmium";
-    changelog = "https://github.com/osmcode/pyosmium/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ sikmir ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 554e2bb59b9c..d69fc47900d0 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -500,6 +500,7 @@ mapAliases {
   pymyq = throw "'pymyq' has been renamed to/replaced by 'python-myq'"; # Converted to throw 2025-10-29
   pymystem3 = throw "'pymystem3' has been removed because it is broken and unmaintained"; # Added 2026-04-19
   pyobject = throw "'pyobject' has been removed because it was only supporting python 2"; # Added 2026-01-24
+  pyosmium = warnAlias "'pyosmium' has been renamed to 'osmium'" osmium; # Added 2026-07-27
   pyownet = throw "pyownet was removed because Home Assistant switched to aio-ownet"; # added 2025-10-31
   pypcap = throw "pypcap has been removed because it is broken and unmaintained upstream."; # added 2025-06-18
   pyqldb = throw "pyqldb has been removed, because the underlying service is reaching end of support"; # added 2025-07-30
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2fab74470676..aa54a5388798 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12623,6 +12623,8 @@ self: super: with self; {
 
   osmapi = callPackage ../development/python-modules/osmapi { };
 
+  osmium = callPackage ../development/python-modules/osmium { inherit (pkgs) lz4; };
+
   osmnx = callPackage ../development/python-modules/osmnx { };
 
   osmpythontools = callPackage ../development/python-modules/osmpythontools { };
@@ -15317,8 +15319,6 @@ self: super: with self; {
 
   pyosf = callPackage ../development/python-modules/pyosf { };
 
-  pyosmium = callPackage ../development/python-modules/pyosmium { inherit (pkgs) lz4; };
-
   pyosoenergyapi = callPackage ../development/python-modules/pyosoenergyapi { };
 
   pyosohotwaterapi = callPackage ../development/python-modules/pyosohotwaterapi { };
