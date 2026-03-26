From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.opentelemetry-api: cleanup
Date: Thu, 26 Mar 2026 23:33:39 +0000
Message-ID: <503890.patch.0caa73c6579a@nixpkgs.nixlore.dev>
In-Reply-To: <503890@nixpkgs.nixlore.dev>
References: <503890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503890/commits/0caa73c6579aee198811eeafe65e955cc83ac268
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-api/default.nix             | 122 +++++++++---------
 1 file changed, 64 insertions(+), 58 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
index f5a482ee5155..deb4ccd2b8b8 100644
--- a/pkgs/development/python-modules/opentelemetry-api/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-api/default.nix
@@ -2,70 +2,76 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  deprecated,
+
+  # build-system
   hatchling,
+
+  # dependencies
+  deprecated,
   importlib-metadata,
   typing-extensions,
+
+  # tests
   opentelemetry-test-utils,
   pytestCheckHook,
+
+  # passthru
   writeScript,
+  opentelemetry-api,
 }:
 
-let
-  self = buildPythonPackage rec {
-    pname = "opentelemetry-api";
-    version = "1.40.0";
-    pyproject = true;
-
-    # to avoid breakage, every package in opentelemetry-python must inherit this version, src, and meta
-    src = fetchFromGitHub {
-      owner = "open-telemetry";
-      repo = "opentelemetry-python";
-      tag = "v${version}";
-      hash = "sha256-1KVy9s+zjlB4w7E45PMCWRxPus24bgBmmM3k2R9d+Jg=";
-    };
-
-    sourceRoot = "${src.name}/opentelemetry-api";
-
-    build-system = [ hatchling ];
-
-    dependencies = [
-      deprecated
-      importlib-metadata
-      typing-extensions
-    ];
-
-    pythonRelaxDeps = [ "importlib-metadata" ];
-
-    nativeCheckInputs = [
-      opentelemetry-test-utils
-      pytestCheckHook
-    ];
-
-    pythonImportsCheck = [ "opentelemetry" ];
-
-    doCheck = false;
-
-    passthru = {
-      updateScript = writeScript "update.sh" ''
-        #!/usr/bin/env nix-shell
-        #!nix-shell -i bash -p nix-update
-
-        set -eu -o pipefail
-        nix-update --version-regex 'v(.*)' python3Packages.opentelemetry-api
-        nix-update python3Packages.opentelemetry-instrumentation
-      '';
-      # Enable tests via passthru to avoid cyclic dependency with opentelemetry-test-utils.
-      tests.${self.pname} = self.overridePythonAttrs { doCheck = true; };
-    };
-
-    meta = {
-      homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/opentelemetry-api";
-      description = "OpenTelemetry Python API";
-      changelog = "https://github.com/open-telemetry/opentelemetry-python/releases/tag/${src.tag}";
-      license = lib.licenses.asl20;
-      maintainers = [ lib.maintainers.natsukium ];
-    };
+buildPythonPackage (finalAttrs: {
+  pname = "opentelemetry-api";
+  version = "1.40.0";
+  pyproject = true;
+
+  # to avoid breakage, every package in opentelemetry-python must inherit this version, src, and meta
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1KVy9s+zjlB4w7E45PMCWRxPus24bgBmmM3k2R9d+Jg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/opentelemetry-api";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    deprecated
+    importlib-metadata
+    typing-extensions
+  ];
+
+  pythonRelaxDeps = [ "importlib-metadata" ];
+
+  nativeCheckInputs = [
+    opentelemetry-test-utils
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "opentelemetry" ];
+
+  doCheck = false;
+
+  passthru = {
+    updateScript = writeScript "update.sh" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p nix-update
+
+      set -eu -o pipefail
+      nix-update --version-regex 'v(.*)' python3Packages.opentelemetry-api
+      nix-update python3Packages.opentelemetry-instrumentation
+    '';
+    # Enable tests via passthru to avoid cyclic dependency with opentelemetry-test-utils.
+    tests.pytest = opentelemetry-api.overridePythonAttrs { doCheck = true; };
+  };
+
+  meta = {
+    homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/opentelemetry-api";
+    description = "OpenTelemetry Python API";
+    changelog = "https://github.com/open-telemetry/opentelemetry-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.natsukium ];
   };
-in
-self
+})
