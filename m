From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.gql: 4.0.0 -> 4.4.0
Date: Sat, 21 Nov 2026 22:09:04 +0000
Message-ID: <591501.patch.1b490fbb22ae@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/1b490fbb22aea954a4adf4deae37e0a85743bc9d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/graphql-python/gql/releases/tag/v4.4.0
---
 pkgs/development/python-modules/gql/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index 2ece9094ad0f..b5e181ecdfa9 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -3,7 +3,6 @@
   aiofiles,
   aiohttp,
   anyio,
-  backoff,
   botocore,
   buildPythonPackage,
   fetchFromGitHub,
@@ -12,10 +11,11 @@
   parse,
   pytest-asyncio_0,
   pytest-console-scripts,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   requests,
   requests-toolbelt,
   setuptools,
+  tenacity,
   vcrpy,
   websockets,
   yarl,
@@ -23,22 +23,22 @@
 
 buildPythonPackage rec {
   pname = "gql";
-  version = "4.0.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "graphql-python";
     repo = "gql";
     tag = "v${version}";
-    hash = "sha256-bPdlFN6MRT6G9Mw2g2BBfsOGpQmT7pbRatpqa7CImSs=";
+    hash = "sha256-JsW+bbMWa7lQcebbAczbfKS4uzmI8Q9uU/tvq6aoevE=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     anyio
-    backoff
     graphql-core
+    tenacity
     yarl
   ];
 
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     parse
     pytest-asyncio_0
     pytest-console-scripts
-    pytestCheckHook
+    pytest9_1CheckHook
     vcrpy
   ]
   ++ optional-dependencies.all;
