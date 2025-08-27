From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.postgrest: rename from postgrest-py
Date: Wed, 27 Aug 2025 04:49:29 +0000
Message-ID: <437387.patch.85a8f5e6c2fa@nixpkgs.nixlore.dev>
In-Reply-To: <437387@nixpkgs.nixlore.dev>
References: <437387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437387/commits/85a8f5e6c2fa174dc76eec9e2f1bbf7e75b85b16
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/postgrest-py/default.nix   | 61 -------------------
 .../python-modules/postgrest/default.nix      | 61 +++++++++++++++++++
 .../python-modules/supabase/default.nix       |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 65 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/development/python-modules/postgrest-py/default.nix
 create mode 100644 pkgs/development/python-modules/postgrest/default.nix

diff --git a/pkgs/development/python-modules/postgrest-py/default.nix b/pkgs/development/python-modules/postgrest-py/default.nix
deleted file mode 100644
index 8e3b02bdd457..000000000000
--- a/pkgs/development/python-modules/postgrest-py/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  deprecation,
-  h2,
-  httpx,
-  poetry-core,
-  pydantic,
-  pytestCheckHook,
-  pythonPackages,
-}:
-
-buildPythonPackage rec {
-  pname = "postgrest-py";
-  version = "1.1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "supabase";
-    repo = "postgrest-py";
-    tag = "v${version}";
-    hash = "sha256-WTS8J8XhHPSe6N1reY3j2QYHaRY1goiVoqQCUKSgbVY=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    deprecation
-    httpx
-    pydantic
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    h2
-  ];
-
-  # Lots of tests fail without network access
-  disabledTestPaths = [
-    "tests/_async/test_client.py"
-    "tests/_async/test_filter_request_builder.py"
-    "tests/_async/test_filter_request_builder_integration.py"
-    "tests/_async/test_query_request_builder.py"
-    "tests/_async/test_request_builder.py"
-    "tests/_sync/test_filter_request_builder_integration.py"
-  ];
-  disabledTests = [
-    "test_params_purged_after_execute"
-  ];
-
-  pythonImportsCheck = [ "postgrest" ];
-
-  meta = {
-    description = "PostgREST client for Python, provides an ORM interface to PostgREST";
-    homepage = "https://github.com/supabase/postgrest-py";
-    changelog = "https://github.com/supabase/postgrest-py/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jherland ];
-  };
-}
diff --git a/pkgs/development/python-modules/postgrest/default.nix b/pkgs/development/python-modules/postgrest/default.nix
new file mode 100644
index 000000000000..ad563d84d50e
--- /dev/null
+++ b/pkgs/development/python-modules/postgrest/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  deprecation,
+  h2,
+  httpx,
+  poetry-core,
+  pydantic,
+  pytestCheckHook,
+  pythonPackages,
+}:
+
+buildPythonPackage rec {
+  pname = "postgrest";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "supabase";
+    repo = "postgrest-py";
+    tag = "v${version}";
+    hash = "sha256-WTS8J8XhHPSe6N1reY3j2QYHaRY1goiVoqQCUKSgbVY=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    deprecation
+    httpx
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    h2
+  ];
+
+  # Lots of tests fail without network access
+  disabledTestPaths = [
+    "tests/_async/test_client.py"
+    "tests/_async/test_filter_request_builder.py"
+    "tests/_async/test_filter_request_builder_integration.py"
+    "tests/_async/test_query_request_builder.py"
+    "tests/_async/test_request_builder.py"
+    "tests/_sync/test_filter_request_builder_integration.py"
+  ];
+  disabledTests = [
+    "test_params_purged_after_execute"
+  ];
+
+  pythonImportsCheck = [ "postgrest" ];
+
+  meta = {
+    description = "PostgREST client for Python, provides an ORM interface to PostgREST";
+    homepage = "https://github.com/supabase/postgrest-py";
+    changelog = "https://github.com/supabase/postgrest-py/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/development/python-modules/supabase/default.nix b/pkgs/development/python-modules/supabase/default.nix
index dfb3c813f430..7a9f71aa7183 100644
--- a/pkgs/development/python-modules/supabase/default.nix
+++ b/pkgs/development/python-modules/supabase/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   poetry-core,
   gotrue,
-  postgrest-py,
+  postgrest,
   realtime,
   storage3,
   supafunc,
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = true;
 
   dependencies = [
-    postgrest-py
+    postgrest
     realtime
     gotrue
     httpx
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fdb38432f1dd..5102d2a5e38d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -516,6 +516,7 @@ mapAliases ({
   Polygon3 = polygon3; # Added 2023-08-08
   posix_ipc = posix-ipc; # added 2024-01-07
   poster3 = throw "poster3 is unmaintained and source is no longer available"; # added 2023-05-29
+  postgrest-py = postgrest; # added 2024-08-29
   postorius = throw "Please use pkgs.mailmanPackages.postorius"; # added 2022-04-29
   powerlineMemSegment = powerline-mem-segment; # added 2021-10-08
   prayer-times-calculator = prayer-times-calculator-offline; # added 2024-08-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63a2b6385f5d..3a62d8f56951 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11918,7 +11918,7 @@ self: super: with self; {
 
   posix-ipc = callPackage ../development/python-modules/posix-ipc { };
 
-  postgrest-py = callPackage ../development/python-modules/postgrest-py { };
+  postgrest = callPackage ../development/python-modules/postgrest { };
 
   posthog = callPackage ../development/python-modules/posthog { };
 
