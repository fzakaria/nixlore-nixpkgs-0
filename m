From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python313Packages.swisshydrodata: test with pytest-asyncio
Date: Fri, 22 Aug 2025 22:44:25 +0000
Message-ID: <436007.patch.5fa748a28a73@nixpkgs.nixlore.dev>
In-Reply-To: <436007@nixpkgs.nixlore.dev>
References: <436007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436007/commits/5fa748a28a730b1e8aeadb11a3e2d62a1dbcbecd
X-GitHub-Login: LegusX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/swisshydrodata/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/swisshydrodata/default.nix b/pkgs/development/python-modules/swisshydrodata/default.nix
index 4d7d159401bd..e9581c48ea5b 100644
--- a/pkgs/development/python-modules/swisshydrodata/default.nix
+++ b/pkgs/development/python-modules/swisshydrodata/default.nix
@@ -1,13 +1,14 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+  pytest-asyncio,
   pytest-cov-stub,
+  pytestCheckHook,
   pythonOlder,
   requests-mock,
   requests,
-  aiohttp,
   setuptools,
 }:
 
@@ -33,8 +34,9 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytest-asyncio
     pytest-cov-stub
+    pytestCheckHook
     requests-mock
   ];
 
