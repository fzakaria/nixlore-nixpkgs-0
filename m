From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Pakckages.opencensus-ext-azure: drop
Date: Fri, 30 Oct 2026 22:18:08 +0000
Message-ID: <581158.patch.bfea1fec8b85@nixpkgs.nixlore.dev>
In-Reply-To: <581158@nixpkgs.nixlore.dev>
References: <581158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581158/commits/bfea1fec8b854d4cc8cf33861db2f5fe46c1cfc3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken leaf package that has been archived upstream.

See https://github.com/census-instrumentation/opencensus-python/tree/master/contrib/opencensus-ext-azure
---
 .../opencensus-ext-azure/default.nix          | 50 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/opencensus-ext-azure/default.nix

diff --git a/pkgs/development/python-modules/opencensus-ext-azure/default.nix b/pkgs/development/python-modules/opencensus-ext-azure/default.nix
deleted file mode 100644
index 215c252c2048..000000000000
--- a/pkgs/development/python-modules/opencensus-ext-azure/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  azure-core,
-  azure-identity,
-  opencensus,
-  psutil,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "opencensus-ext-azure";
-  version = "1.1.15";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "census-instrumentation";
-    repo = "opencensus-python";
-    tag = "opencensus-ext-azure@${version}";
-    hash = "sha256-fnqflSyNnkEy9XYoirk4iDZI1zYTRMbrYMyQ/4ge3Rs=";
-  };
-
-  sourceRoot = "${src.name}/contrib/opencensus-ext-azure";
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    azure-core
-    azure-identity
-    opencensus
-    psutil
-    requests
-  ];
-
-  pythonImportsCheck = [ "opencensus.ext.azure" ];
-
-  doCheck = false; # tests are not included in the PyPi tarball
-
-  meta = {
-    homepage = "https://github.com/census-instrumentation/opencensus-python/tree/master/contrib/opencensus-ext-azure";
-    description = "OpenCensus Azure Monitor Exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      billhuang
-      evilmav
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6724a4add2f..7e40fc8f94f7 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -485,6 +485,7 @@ mapAliases {
   openai-triton-no-cuda = throw "'openai-triton-no-cuda' has been renamed to/replaced by 'triton-no-cuda'"; # Converted to throw 2025-10-29
   openbabel-bindings = openbabel; # added 2025-09-17
   openccu-loom-types = throw "'openccu-loom-types' was removed because its content now ships inside 'openccu-loom-client'"; # added 2026-09-06
+  opencensus-ext-azure = throw "'opencensus-ext-azure' was removed because it was broken and archived upstream."; # added 2026-10-30
   opsdroid_get_image_size = throw "'opsdroid_get_image_size' has been renamed to/replaced by 'opsdroid-get-image-size'"; # Converted to throw 2025-10-29
   orange3 = throw "'orange3' has been removed as it was unmaintained and depended on qt5 webengine"; # Added 2026-02-10
   orange-canvas-core = throw "'orange-canvas-core' has been removed as it was unmaintained and unused outside orange3"; # Added 2026-02-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c5353b3f346..8a20de6ff51a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12715,8 +12715,6 @@ self: super: with self; {
 
   opencensus-context = callPackage ../development/python-modules/opencensus-context { };
 
-  opencensus-ext-azure = callPackage ../development/python-modules/opencensus-ext-azure { };
-
   opencontainers = callPackage ../development/python-modules/opencontainers { };
 
   opencv-contrib-python = callPackage ../development/python-modules/opencv-contrib-python { };
