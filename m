From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trino: rename from trino-python-client
Date: Wed, 25 Nov 2026 23:13:08 +0000
Message-ID: <593335.patch.43c50336d361@nixpkgs.nixlore.dev>
In-Reply-To: <593335@nixpkgs.nixlore.dev>
References: <593335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593335/commits/43c50336d361c81c76e3a08ed73bbd7ab7ed592d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 1c789bf2b7b86d33525343c0132d0bdde716c517)
---
 .../python-modules/ibis-framework/default.nix |  4 +-
 .../trino-python-client/default.nix           | 91 -------------------
 .../python-modules/trino/default.nix          | 91 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 95 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/development/python-modules/trino-python-client/default.nix
 create mode 100644 pkgs/development/python-modules/trino/default.nix

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index b71ed3dc476c..5b8762900041 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -76,7 +76,7 @@
   # sqlite
   regex,
   # - trino
-  trino-python-client,
+  trino,
   # - visualization
   graphviz,
   # examples
@@ -441,7 +441,7 @@ buildPythonPackage (finalAttrs: {
       rich
     ];
     trino = [
-      trino-python-client
+      trino
       pyarrow
       pyarrow-hotfix
       numpy
diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
deleted file mode 100644
index ffab91253b22..000000000000
--- a/pkgs/development/python-modules/trino-python-client/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  boto3,
-  buildPythonPackage,
-  fetchFromGitHub,
-  httpretty,
-  keyring,
-  lz4,
-  orjson,
-  pytestCheckHook,
-  python-dateutil,
-  pytz,
-  requests-gssapi,
-  requests-kerberos,
-  requests,
-  setuptools,
-  sqlalchemy,
-  testcontainers,
-  tzlocal,
-  zstandard,
-}:
-
-buildPythonPackage rec {
-  pname = "trino-python-client";
-  version = "0.338.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    repo = "trino-python-client";
-    owner = "trinodb";
-    tag = version;
-    hash = "sha256-kWbqzdeOkzjhcaQOS4bCUnXFILpurtVE3N3KLoqSeds=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    lz4
-    orjson
-    python-dateutil
-    pytz
-    requests
-    tzlocal
-    zstandard
-  ];
-
-  optional-dependencies = lib.fix (self: {
-    kerberos = [ requests-kerberos ];
-    gsaapi = [ requests-gssapi ];
-    sqlalchemy = [ sqlalchemy ];
-    external-authentication-token-cache = [ keyring ];
-    all = self.kerberos ++ self.sqlalchemy;
-  });
-
-  nativeCheckInputs = [
-    boto3
-    httpretty
-    pytestCheckHook
-    testcontainers
-  ]
-  ++ lib.concatAttrValues optional-dependencies;
-
-  pythonImportsCheck = [ "trino" ];
-
-  disabledTestPaths = [
-    # Tests require a running trino instance
-    "tests/integration/test_types_integration.py"
-    "tests/integration/test_dbapi_integration.py"
-    "tests/integration/test_sqlalchemy_integration.py"
-  ];
-
-  disabledTestMarks = [ "auth" ];
-
-  disabledTests = [
-    # Tests require a running trino instance
-    "test_oauth2"
-    "test_token_retrieved_once_when_authentication_instance_is_shared"
-    "test_multithreaded_oauth2_authentication_flow"
-  ];
-
-  meta = {
-    changelog = "https://github.com/trinodb/trino-python-client/blob/${src.tag}/CHANGES.md";
-    description = "Client for the Trino distributed SQL Engine";
-    homepage = "https://github.com/trinodb/trino-python-client";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      cpcloud
-      flokli
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/trino/default.nix b/pkgs/development/python-modules/trino/default.nix
new file mode 100644
index 000000000000..f03ab59189fe
--- /dev/null
+++ b/pkgs/development/python-modules/trino/default.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  boto3,
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpretty,
+  keyring,
+  lz4,
+  orjson,
+  pytestCheckHook,
+  python-dateutil,
+  pytz,
+  requests-gssapi,
+  requests-kerberos,
+  requests,
+  setuptools,
+  sqlalchemy,
+  testcontainers,
+  tzlocal,
+  zstandard,
+}:
+
+buildPythonPackage rec {
+  pname = "trino";
+  version = "0.338.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    repo = "trino-python-client";
+    owner = "trinodb";
+    tag = version;
+    hash = "sha256-kWbqzdeOkzjhcaQOS4bCUnXFILpurtVE3N3KLoqSeds=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    lz4
+    orjson
+    python-dateutil
+    pytz
+    requests
+    tzlocal
+    zstandard
+  ];
+
+  optional-dependencies = lib.fix (self: {
+    kerberos = [ requests-kerberos ];
+    gsaapi = [ requests-gssapi ];
+    sqlalchemy = [ sqlalchemy ];
+    external-authentication-token-cache = [ keyring ];
+    all = self.kerberos ++ self.sqlalchemy;
+  });
+
+  nativeCheckInputs = [
+    boto3
+    httpretty
+    pytestCheckHook
+    testcontainers
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
+
+  pythonImportsCheck = [ "trino" ];
+
+  disabledTestPaths = [
+    # Tests require a running trino instance
+    "tests/integration/test_types_integration.py"
+    "tests/integration/test_dbapi_integration.py"
+    "tests/integration/test_sqlalchemy_integration.py"
+  ];
+
+  disabledTestMarks = [ "auth" ];
+
+  disabledTests = [
+    # Tests require a running trino instance
+    "test_oauth2"
+    "test_token_retrieved_once_when_authentication_instance_is_shared"
+    "test_multithreaded_oauth2_authentication_flow"
+  ];
+
+  meta = {
+    changelog = "https://github.com/trinodb/trino-python-client/blob/${src.tag}/CHANGES.md";
+    description = "Client for the Trino distributed SQL Engine";
+    homepage = "https://github.com/trinodb/trino-python-client";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      cpcloud
+      flokli
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index adec70215159..431d6e97214c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -841,6 +841,7 @@ mapAliases {
   treeo = throw "treeo has been removed because it has been marked as broken since 2023."; # Added 2025-10-11
   treex = throw "treex has been removed because it has transitively been marked as broken since 2023."; # Added 2025-10-11
   trezor_agent = throw "'trezor_agent' has been renamed to/replaced by 'trezor-agent'"; # Converted to throw 2025-10-29
+  trino-python-client = trino; # added 2026-11-25
   ts1-signatures = warnAlias "'ts1-signatures' has been renamed to 'th1'" th1; # Added 2026-11-07
   tunigo = throw "'tunigo' has been removed because the Tunigo service is no longer operational. For similar functionality, consider the Spotify Web API."; # Added 2026-11-20
   tuyaha = throw "'tuyaha' has been removed because it is unmaintained upstream. Use 'tuya-iot-py-sdk' instead."; # Added 2026-11-22
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..40a3908c1091 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21573,7 +21573,7 @@ self: super: with self; {
 
   trimesh = callPackage ../development/python-modules/trimesh { };
 
-  trino-python-client = callPackage ../development/python-modules/trino-python-client { };
+  trino = callPackage ../development/python-modules/trino { };
 
   trio = callPackage ../development/python-modules/trio { };
 
