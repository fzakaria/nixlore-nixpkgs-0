From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.opentelemetry-instrumentation-botocore: drop
Date: Sun, 08 Nov 2026 22:59:55 +0000
Message-ID: <585167.patch.8105384c8300@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/8105384c8300177ee29070e59e1e6873f19a8011
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 58 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 --
 3 files changed, 1 insertion(+), 62 deletions(-)
 delete mode 100644 pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
deleted file mode 100644
index c783c0eec77e..000000000000
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-botocore/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  hatchling,
-  opentelemetry-api,
-  opentelemetry-instrumentation,
-  opentelemetry-semantic-conventions,
-  botocore,
-  moto,
-  opentelemetry-test-utils,
-  opentelemetry-propagator-aws-xray,
-  pytest-vcr,
-  pytestCheckHook,
-  aws-xray-sdk,
-}:
-
-buildPythonPackage {
-  inherit (opentelemetry-instrumentation) version src;
-  pname = "opentelemetry-instrumentation-botocore";
-  pyproject = true;
-
-  sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-botocore";
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    opentelemetry-api
-    opentelemetry-instrumentation
-    opentelemetry-propagator-aws-xray
-    opentelemetry-semantic-conventions
-  ];
-
-  nativeCheckInputs = [
-    opentelemetry-test-utils
-    pytest-vcr
-    pytestCheckHook
-  ];
-
-  checkInputs = [
-    aws-xray-sdk
-    moto
-  ];
-
-  optional-dependencies = {
-    instruments = [ botocore ];
-  };
-
-  pythonImportsCheck = [ "opentelemetry.instrumentation.botocore" ];
-
-  disabledTests = [
-    "test_scan"
-  ];
-
-  meta = opentelemetry-instrumentation.meta // {
-    homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-botocore";
-    description = "Botocore instrumentation for OpenTelemetry";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b19e5fbf8cfa..66beba27c0bd 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -507,6 +507,7 @@ mapAliases {
   openccu-loom-types = throw "'openccu-loom-types' was removed because its content now ships inside 'openccu-loom-client'"; # added 2026-09-06
   opencensus-ext-azure = throw "'opencensus-ext-azure' was removed because it was broken and archived upstream."; # added 2026-10-30
   openslide = openslide-python; # added 2026-10-01;
+  opentelemetry-instrumentation-botocore = throw "'opentelemetry-instrumentation-botocore' was removed because it was no longer used"; # added 2026-11-13
   opsdroid_get_image_size = throw "'opsdroid_get_image_size' has been renamed to/replaced by 'opsdroid-get-image-size'"; # Converted to throw 2025-10-29
   orange3 = throw "'orange3' has been removed as it was unmaintained and depended on qt5 webengine"; # Added 2026-02-10
   orange-canvas-core = throw "'orange-canvas-core' has been removed as it was unmaintained and unused outside orange3"; # Added 2026-02-10
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a81b4aeb1e21..1d74f3ca195d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12996,10 +12996,6 @@ self: super: with self; {
     callPackage ../development/python-modules/opentelemetry-instrumentation-asgi
       { };
 
-  opentelemetry-instrumentation-botocore =
-    callPackage ../development/python-modules/opentelemetry-instrumentation-botocore
-      { };
-
   opentelemetry-instrumentation-celery =
     callPackage ../development/python-modules/opentelemetry-instrumentation-celery
       { };
