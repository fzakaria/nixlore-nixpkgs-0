From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fhirpy: rename from fhir-py
Date: Tue, 13 Oct 2026 22:28:03 +0000
Message-ID: <573803.patch.55444a00f8a7@nixpkgs.nixlore.dev>
In-Reply-To: <573803@nixpkgs.nixlore.dev>
References: <573803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573803/commits/55444a00f8a73e383bbdffb8895bfb9e9597c7c8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PyPI distribution is called "fhirpy", so pythonMetadataCheckPhase
could not find metadata for "fhir-py". Rename the attribute to match
and keep an alias.

Assisted-by: claude-opus-5-5
---
 .../python-modules/fhir-py/default.nix        | 57 -------------------
 .../python-modules/fhirpy/default.nix         | 57 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 59 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fhir-py/default.nix
 create mode 100644 pkgs/development/python-modules/fhirpy/default.nix

diff --git a/pkgs/development/python-modules/fhir-py/default.nix b/pkgs/development/python-modules/fhir-py/default.nix
deleted file mode 100644
index d59be1227989..000000000000
--- a/pkgs/development/python-modules/fhir-py/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  flit-core,
-  aiohttp,
-  pytz,
-  requests,
-  pytestCheckHook,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pydantic,
-  responses,
-}:
-
-buildPythonPackage rec {
-  pname = "fhir-py";
-  version = "2.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "beda-software";
-    repo = "fhir-py";
-    tag = "v${version}";
-    hash = "sha256-C6ttVEYsnOzA4PFtq0wHfXrGSvpXOj0/oTuVDtx19qc=";
-  };
-
-  build-system = [ flit-core ];
-
-  dependencies = [
-    aiohttp
-    pytz
-    requests
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
-    pytest-cov-stub
-    pydantic
-    responses
-  ];
-
-  # sync/async test cases require docker-compose to set up services, so disable:
-  disabledTestPaths = [ "tests/test_lib_sync.py" ];
-  disabledTests = [ "TestLibAsyncCase" ];
-
-  pythonImportsCheck = [ "fhirpy" ];
-
-  meta = {
-    description = "Async/sync API for FHIR resources";
-    homepage = "https://github.com/beda-software/fhir-py";
-    changelog = "https://github.com/beda-software/fhir-py/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bcdarwin ];
-  };
-}
diff --git a/pkgs/development/python-modules/fhirpy/default.nix b/pkgs/development/python-modules/fhirpy/default.nix
new file mode 100644
index 000000000000..c3737a5fa2b8
--- /dev/null
+++ b/pkgs/development/python-modules/fhirpy/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  aiohttp,
+  pytz,
+  requests,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pydantic,
+  responses,
+}:
+
+buildPythonPackage rec {
+  pname = "fhirpy";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "beda-software";
+    repo = "fhir-py";
+    tag = "v${version}";
+    hash = "sha256-C6ttVEYsnOzA4PFtq0wHfXrGSvpXOj0/oTuVDtx19qc=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    aiohttp
+    pytz
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    pydantic
+    responses
+  ];
+
+  # sync/async test cases require docker-compose to set up services, so disable:
+  disabledTestPaths = [ "tests/test_lib_sync.py" ];
+  disabledTests = [ "TestLibAsyncCase" ];
+
+  pythonImportsCheck = [ "fhirpy" ];
+
+  meta = {
+    description = "Async/sync API for FHIR resources";
+    homepage = "https://github.com/beda-software/fhir-py";
+    changelog = "https://github.com/beda-software/fhir-py/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a9ecc5c495e1..50b31ebbd735 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -260,6 +260,7 @@ mapAliases {
   fasttext-predict = throw "'fasttext-predict' has been removed as the only consumer searxng removed its usage"; # Added 2026-03-11
   fb-re2 = throw "fb-re2 has been removed since it is unmaintained upstream, consider google-re2 instead"; # added 2025-10-18
   fenics = throw "fenics has been removed, use fenics-dolfinx instead"; # added 2025-08-07
+  fhir-py = fhirpy; # added 2026-10-13
   filebrowser_safe = throw "'filebrowser_safe' has been renamed to/replaced by 'filebrowser-safe'"; # Converted to throw 2025-10-29
   filesplit = throw "filesplit has been removed, since it is unmaintained"; # added 2025-08-20
   fints_4 = throw "fints_4 has been removed, migrate to fints"; # added 2026-06-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e9c35b89734..48946a5a90a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6079,7 +6079,7 @@ self: super: with self; {
 
   ffpyplayer = callPackage ../development/python-modules/ffpyplayer { };
 
-  fhir-py = callPackage ../development/python-modules/fhir-py { };
+  fhirpy = callPackage ../development/python-modules/fhirpy { };
 
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
 
