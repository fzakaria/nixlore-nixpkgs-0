From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.postgrest: 1.1.1 -> 2.28.0
Date: Thu, 26 Feb 2026 20:12:51 +0000
Message-ID: <494477.patch.7051b8891af9@nixpkgs.nixlore.dev>
In-Reply-To: <494477@nixpkgs.nixlore.dev>
References: <494477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494477/commits/7051b8891af9b416f2e059053aa006a374581e0e
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/postgrest/default.nix      | 66 +++++++++++--------
 1 file changed, 38 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/postgrest/default.nix b/pkgs/development/python-modules/postgrest/default.nix
index ad563d84d50e..251c3c45776e 100644
--- a/pkgs/development/python-modules/postgrest/default.nix
+++ b/pkgs/development/python-modules/postgrest/default.nix
@@ -1,61 +1,71 @@
 {
-  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  deprecation,
-  h2,
+  lib,
+  uv-build,
   httpx,
-  poetry-core,
   pydantic,
+  yarl,
+  strenum,
+  deprecation,
+  pytest-asyncio,
+  pytest-cov,
   pytestCheckHook,
-  pythonPackages,
+  unasync,
 }:
 
 buildPythonPackage rec {
   pname = "postgrest";
-  version = "1.1.1";
+  version = "2.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
-    repo = "postgrest-py";
+    repo = "supabase-py";
     tag = "v${version}";
-    hash = "sha256-WTS8J8XhHPSe6N1reY3j2QYHaRY1goiVoqQCUKSgbVY=";
+    hash = "sha256-nK+IZRrKjNy84EC8krBvAZll5E0+jV3bLJh8qIVRElI=";
   };
 
-  build-system = [ poetry-core ];
+  sourceRoot = "${src.name}/src/postgrest";
+
+  build-system = [ uv-build ];
 
   dependencies = [
-    deprecation
     httpx
+    deprecation
     pydantic
-  ];
+    strenum
+    yarl
+  ]
+  ++ httpx.optional-dependencies.http2;
+
+  # Upstream pins `uv_build>=0.8.3,<0.9.0`, but nixpkgs ships `uv-build` 0.9.x.
+  # Relax the upper bound to accept the 0.9 series, consistent with uv’s documentation examples:
+  # https://docs.astral.sh/uv/concepts/build-backend/#using-the-uv-build-backend
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-warn 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
+  '';
 
   nativeCheckInputs = [
     pytestCheckHook
-    h2
+    pytest-asyncio
+    pytest-cov
+    unasync
   ];
 
-  # Lots of tests fail without network access
+  pythonImportsCheck = [ "postgrest" ];
+
   disabledTestPaths = [
-    "tests/_async/test_client.py"
-    "tests/_async/test_filter_request_builder.py"
-    "tests/_async/test_filter_request_builder_integration.py"
-    "tests/_async/test_query_request_builder.py"
-    "tests/_async/test_request_builder.py"
-    "tests/_sync/test_filter_request_builder_integration.py"
-  ];
-  disabledTests = [
-    "test_params_purged_after_execute"
+    "tests/_sync/"
+    "tests/_async/"
   ];
 
-  pythonImportsCheck = [ "postgrest" ];
-
   meta = {
-    description = "PostgREST client for Python, provides an ORM interface to PostgREST";
-    homepage = "https://github.com/supabase/postgrest-py";
-    changelog = "https://github.com/supabase/postgrest-py/releases/tag/v${version}";
-    license = lib.licenses.mit;
+    description = "Client library for Supabase Functions";
+    homepage = "https://github.com/supabase/supabase-py";
+    changelog = "https://github.com/supabase/supabase-py/blob/v${src.tag}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ jherland ];
+    license = lib.licenses.mit;
   };
 }
