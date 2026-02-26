From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.realtime: 2.7.0 -> 2.28.0
Date: Thu, 26 Feb 2026 23:14:53 +0000
Message-ID: <494511.patch.9e740a0a4f3c@nixpkgs.nixlore.dev>
In-Reply-To: <494511@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511/commits/9e740a0a4f3c7403e1b1e7f20d62208e48fdd105
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/realtime/default.nix       | 53 +++++++++++--------
 1 file changed, 30 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/realtime/default.nix b/pkgs/development/python-modules/realtime/default.nix
index 66ee2e1fb5c2..ab3354b2f0d5 100644
--- a/pkgs/development/python-modules/realtime/default.nix
+++ b/pkgs/development/python-modules/realtime/default.nix
@@ -1,58 +1,65 @@
 {
-  lib,
   buildPythonPackage,
   fetchFromGitHub,
+  lib,
   poetry-core,
-  pydantic,
-  typing-extensions,
-  websockets,
   aiohttp,
+  websockets,
+  typing-extensions,
+  pydantic,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest-cov-stub,
   python-dotenv,
+  pytestCheckHook,
+  pythonRelaxDepsHook,
 }:
 
 buildPythonPackage rec {
-  pname = "realtime-py";
-  version = "2.7.0";
+  pname = "realtime";
+  version = "2.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "supabase";
-    repo = "realtime-py";
+    repo = "supabase-py";
     tag = "v${version}";
-    hash = "sha256-cWWgVs+ZNRvBje3kuDQS5L5utkY3z7MluGFNmjf9LFc=";
+    hash = "sha256-nK+IZRrKjNy84EC8krBvAZll5E0+jV3bLJh8qIVRElI=";
   };
 
+  sourceRoot = "${src.name}/src/realtime";
+
+  build-system = [ poetry-core ];
+
   dependencies = [
-    pydantic
-    typing-extensions
     websockets
+    typing-extensions
+    pydantic
   ];
 
-  pythonRelaxDeps = [
-    "websockets"
-  ];
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+
+  pythonRelaxDeps = [ "websockets" ];
 
   nativeCheckInputs = [
     aiohttp
-    pytest-asyncio
     pytestCheckHook
+    pytest-cov-stub
     python-dotenv
+    pytest-asyncio
   ];
 
   pythonImportsCheck = [ "realtime" ];
 
-  build-system = [ poetry-core ];
-
-  # requires running Supabase
-  doCheck = false;
+  disabledTestPaths = [
+    "tests/test_connection.py"
+    "tests/test_presence.py"
+  ];
 
   meta = {
-    changelog = "https://github.com/supabase/realtime-py/blob/${src.tag}/CHANGELOG.md";
-    homepage = "https://github.com/supabase/realtime-py";
-    license = lib.licenses.mit;
-    description = "Python Realtime Client for Supabase";
+    description = "Client library for Supabase Functions";
+    homepage = "https://github.com/supabase/supabase-py";
+    changelog = "https://github.com/supabase/supabase-py/blob/v${src.tag}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ siegema ];
+    license = lib.licenses.mit;
   };
 }
