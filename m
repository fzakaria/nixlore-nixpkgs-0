From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.storage3: 0.12.2 -> 2.28.0
Date: Thu, 26 Feb 2026 23:14:52 +0000
Message-ID: <494511.patch.b205372699b8@nixpkgs.nixlore.dev>
In-Reply-To: <494511@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511/commits/b205372699b80c62ed6545fe1367bea52a917887
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/storage3/default.nix       | 55 ++++++++++++++-----
 1 file changed, 40 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/storage3/default.nix b/pkgs/development/python-modules/storage3/default.nix
index c5d0dc277fd6..caf58fab05d3 100644
--- a/pkgs/development/python-modules/storage3/default.nix
+++ b/pkgs/development/python-modules/storage3/default.nix
@@ -1,43 +1,68 @@
 {
-  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
-  python-dateutil,
+  lib,
+  uv-build,
   httpx,
-  h2,
+  pydantic,
+  yarl,
+  pyiceberg,
   deprecation,
+  pytest-asyncio,
+  pytest-cov-stub,
+  python-dotenv,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "storage3";
-  version = "0.12.2";
+  version = "2.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
-    repo = "storage-py";
+    repo = "supabase-py";
     tag = "v${version}";
-    hash = "sha256-ACilbwSCNEsXyr2lUTkhOgfw/SiTnwj+rA07tnuFy5A=";
+    hash = "sha256-nK+IZRrKjNy84EC8krBvAZll5E0+jV3bLJh8qIVRElI=";
   };
 
+  sourceRoot = "${src.name}/src/storage";
+
+  build-system = [ uv-build ];
+
   dependencies = [
-    python-dateutil
     httpx
-    h2
+    pydantic
+    yarl
+    pyiceberg
     deprecation
-  ];
+  ]
+  ++ httpx.optional-dependencies.http2;
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.8.3,<0.9.0' 'uv_build>=0.8.3'
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+    python-dotenv
+  ];
 
   pythonImportsCheck = [ "storage3" ];
 
-  # tests fail due to mock server not starting
+  disabledTestPaths = [
+    "tests/_sync/"
+    "tests/_async/"
+  ];
 
   meta = {
-    homepage = "https://github.com/supabase/storage-py";
-    license = lib.licenses.mit;
-    description = "Supabase Storage client for Python.";
+    description = "Client library for Supabase Functions";
+    homepage = "https://github.com/supabase/supabase-py";
+    changelog = "https://github.com/supabase/supabase-py/blob/v${src.tag}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ siegema ];
+    license = lib.licenses.mit;
   };
 }
