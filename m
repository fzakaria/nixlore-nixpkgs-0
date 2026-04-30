From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiocomelit: 2.0.2 -> 2.0.3
Date: Thu, 30 Apr 2026 20:59:07 +0000
Message-ID: <515181.patch.32f213e7b831@nixpkgs.nixlore.dev>
In-Reply-To: <515181@nixpkgs.nixlore.dev>
References: <515181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515181/commits/32f213e7b831bfa81e4ec4e9fc810dc28e6d3200
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/chemelli74/aiocomelit/blob/v2.0.3/CHANGELOG.md
---
 .../development/python-modules/aiocomelit/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiocomelit/default.nix b/pkgs/development/python-modules/aiocomelit/default.nix
index cd4edf3efc26..d59a3f99823c 100644
--- a/pkgs/development/python-modules/aiocomelit/default.nix
+++ b/pkgs/development/python-modules/aiocomelit/default.nix
@@ -4,25 +4,23 @@
   buildPythonPackage,
   colorlog,
   fetchFromGitHub,
+  orjson,
   pint,
-  setuptools,
   pytest-cov-stub,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiocomelit";
-  version = "2.0.2";
+  version = "2.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aiocomelit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k/p6z+flMvmuwwHqPH9Aw/ai761kbT+HQUXVNKeqk0U=";
+    hash = "sha256-EB07sAGSyTpsCNH8xwOuHBYhQyajBnZBP+8WCLBq7i4=";
   };
 
   build-system = [ setuptools ];
@@ -30,6 +28,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     colorlog
+    orjson
     pint
   ];
 
