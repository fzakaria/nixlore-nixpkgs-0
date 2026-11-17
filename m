From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.todoist-api-python: 3.2.1 -> 4.0.1
Date: Tue, 17 Nov 2026 16:40:24 +0000
Message-ID: <589577.patch.4d795e093ac9@nixpkgs.nixlore.dev>
In-Reply-To: <589577@nixpkgs.nixlore.dev>
References: <589577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589577/commits/4d795e093ac9bfff60d44fb6ef6a0e7a63892b60
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Doist/todoist-api-python/blob/v4.0.1/CHANGELOG.md
---
 .../python-modules/todoist-api-python/default.nix    | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/todoist-api-python/default.nix b/pkgs/development/python-modules/todoist-api-python/default.nix
index 100a41ef5a6b..0f483d6bc3aa 100644
--- a/pkgs/development/python-modules/todoist-api-python/default.nix
+++ b/pkgs/development/python-modules/todoist-api-python/default.nix
@@ -7,34 +7,34 @@
   hatchling,
   pytest-asyncio,
   pytestCheckHook,
-  requests,
-  responses,
+  httpx,
+  respx,
 }:
 
 buildPythonPackage rec {
   pname = "todoist-api-python";
-  version = "3.2.1";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Doist";
     repo = "todoist-api-python";
     tag = "v${version}";
-    hash = "sha256-udYFWTrWW2G6JBKQUkiqKpyBz1D4dwq7Pix6bzuWnDY=";
+    hash = "sha256-rZKmDnVkIFX573bcvj8F9KTALBbX1y+E9NZHwKoGjDk=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
     annotated-types
+    httpx
     dataclass-wizard
-    requests
   ];
 
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
-    responses
+    respx
   ];
 
   pythonImportsCheck = [ "todoist_api_python" ];
