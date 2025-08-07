From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.channels: 4.2.2 -> 4.3.1
Date: Thu, 07 Aug 2025 15:20:53 +0000
Message-ID: <431778.patch.bb5af12ed2a7@nixpkgs.nixlore.dev>
In-Reply-To: <431778@nixpkgs.nixlore.dev>
References: <431778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431778/commits/bb5af12ed2a7f75ba40d7e6b6f96e2586ecc58f7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/django/channels/blob/4.3.1/CHANGELOG.txt
---
 .../python-modules/channels/default.nix        | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/channels/default.nix b/pkgs/development/python-modules/channels/default.nix
index b7b66ffc7dea..46020a4d90eb 100644
--- a/pkgs/development/python-modules/channels/default.nix
+++ b/pkgs/development/python-modules/channels/default.nix
@@ -9,22 +9,21 @@
   pytest-asyncio,
   pytest-django,
   pytestCheckHook,
-  pythonOlder,
+  selenium,
   setuptools,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "channels";
-  version = "4.2.2";
+  version = "4.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "django";
     repo = "channels";
     tag = version;
-    hash = "sha256-Hx6ItDLt+QAy43SvyYVUY76Sva7+MYjcz0wJeXES/HQ=";
+    hash = "sha256-dRKK6AQNlPdBQumbLmPyOTW96N/PJ9yUY6GYe5x/c+A=";
   };
 
   build-system = [ setuptools ];
@@ -43,15 +42,22 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-django
     pytestCheckHook
+    selenium
+    writableTmpDirAsHomeHook
   ]
   ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "channels" ];
 
+  disabledTestPaths = [
+    # Don't test the sample project
+    "tests/sample_project/"
+  ];
+
   meta = with lib; {
     description = "Brings event-driven capabilities to Django with a channel system";
     homepage = "https://github.com/django/channels";
-    changelog = "https://github.com/django/channels/blob/${version}/CHANGELOG.txt";
+    changelog = "https://github.com/django/channels/blob/${src.tag}/CHANGELOG.txt";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fab ];
   };
