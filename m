From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.asyncprawcore: 2.4.0 -> 3.0.2
Date: Wed, 13 Aug 2025 19:18:02 +0000
Message-ID: <433460.patch.4c7a054fddea@nixpkgs.nixlore.dev>
In-Reply-To: <433460@nixpkgs.nixlore.dev>
References: <433460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433460/commits/4c7a054fddea144b4e3f0be28ef198db4e91c040
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/praw-dev/asyncprawcore/blob/v3.0.2/CHANGES.rst
---
 .../python-modules/asyncprawcore/default.nix    | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/asyncprawcore/default.nix b/pkgs/development/python-modules/asyncprawcore/default.nix
index 133d74aefb7c..fa7cda5b1c8d 100644
--- a/pkgs/development/python-modules/asyncprawcore/default.nix
+++ b/pkgs/development/python-modules/asyncprawcore/default.nix
@@ -9,7 +9,6 @@
   pytest-asyncio,
   pytest-vcr,
   pythonOlder,
-  requests,
   requests-toolbelt,
   testfixtures,
   vcrpy,
@@ -18,22 +17,21 @@
 
 buildPythonPackage rec {
   pname = "asyncprawcore";
-  version = "2.4.0";
+  version = "3.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "praw-dev";
     repo = "asyncprawcore";
     tag = "v${version}";
-    hash = "sha256-FDQdtnNjsbiEp9BUYdQFMC/hkyJDhCh2WHhQWSQwrFY=";
+    hash = "sha256-0FOMY/0LXGcHwDe4t+NMAovMhX83/mMv8sWvIf5gxok=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [
-    requests
+  dependencies = [
     aiohttp
     yarl
   ];
@@ -54,6 +52,11 @@ buildPythonPackage rec {
     "tests/integration/test_sessions.py"
   ];
 
+  disabledTests = [
+    # Test requires network access
+    "test_initialize"
+  ];
+
   pythonImportsCheck = [ "asyncprawcore" ];
 
   meta = {
