From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.google-cloud-iot: remove
Date: Sat, 02 May 2026 12:15:41 +0000
Message-ID: <515858.patch.bc2f22653765@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/bc2f22653765c76e5a78bd28eda3a3a6f6df11c4
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../google-cloud-iot/default.nix              | 66 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 68 deletions(-)
 delete mode 100644 pkgs/development/python-modules/google-cloud-iot/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-iot/default.nix b/pkgs/development/python-modules/google-cloud-iot/default.nix
deleted file mode 100644
index f5aaed675f30..000000000000
--- a/pkgs/development/python-modules/google-cloud-iot/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  google-api-core,
-  grpc-google-iam-v1,
-  libcst,
-  mock,
-  proto-plus,
-  protobuf,
-  pytest-asyncio,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "google-cloud-iot";
-  version = "2.9.2";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-pLQgcwR89F+9jcSDtW/5+6Gy+Wk7XQf4iD49vDPkN9U=";
-  };
-
-  propagatedBuildInputs = [
-    google-api-core
-    grpc-google-iam-v1
-    libcst
-    proto-plus
-    protobuf
-  ]
-  ++ google-api-core.optional-dependencies.grpc;
-
-  nativeCheckInputs = [
-    mock
-    pytest-asyncio
-    pytestCheckHook
-  ];
-
-  # including_default_value_fields was deprecated, the new version is called
-  # always_print_fields_with_no_presence
-  postPatch = ''
-    substituteInPlace "tests/unit/gapic/iot_v1/test_device_manager.py" \
-      --replace-fail "including_default_value_fields" "always_print_fields_with_no_presence"
-    substituteInPlace "google/cloud/iot_v1/services/device_manager/transports/rest.py" \
-      --replace-fail "including_default_value_fields" "always_print_fields_with_no_presence"
-  '';
-
-  disabledTests = [
-    # requires credentials
-    "test_list_device_registries"
-  ];
-
-  pythonImportsCheck = [
-    "google.cloud.iot"
-    "google.cloud.iot_v1"
-  ];
-
-  meta = {
-    description = "Cloud IoT API API client library";
-    homepage = "https://github.com/googleapis/python-iot";
-    changelog = "https://github.com/googleapis/python-iot/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 66acc4e78ea8..0d304e8c926c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -306,6 +306,7 @@ mapAliases {
   github3_py = throw "'github3_py' has been renamed to/replaced by 'github3-py'"; # Converted to throw 2025-10-29
   GitPython = throw "'GitPython' has been renamed to/replaced by 'gitpython'"; # Converted to throw 2025-10-29
   gitterpy = throw "'gitterpy' was removed. The service was migrated to Matrix"; # Added 2026-06-04
+  google-cloud-iot = throw "google-cloud-iot has been removed, as it has been archived upstream in 2023"; # added 2026-11-07
   google_api_python_client = throw "'google_api_python_client' has been renamed to/replaced by 'google-api-python-client'"; # Converted to throw 2025-10-29
   googleapis_common_protos = throw "'googleapis_common_protos' has been renamed to/replaced by 'googleapis-common-protos'"; # Converted to throw 2025-10-29
   gotrue = throw "'gotrue' has been replaced by 'supabase-auth'"; # Added 2026-03-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebb6b0ca8d29..6bd790f2f016 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7132,8 +7132,6 @@ self: super: with self; {
 
   google-cloud-iam-logging = callPackage ../development/python-modules/google-cloud-iam-logging { };
 
-  google-cloud-iot = callPackage ../development/python-modules/google-cloud-iot { };
-
   google-cloud-kms = callPackage ../development/python-modules/google-cloud-kms { };
 
   google-cloud-language = callPackage ../development/python-modules/google-cloud-language { };
