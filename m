From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioasuswrt: 1.4.0 -> 1.5.0
Date: Mon, 29 Sep 2025 07:47:35 +0000
Message-ID: <447103.patch.271adc4df7d7@nixpkgs.nixlore.dev>
In-Reply-To: <447103@nixpkgs.nixlore.dev>
References: <447103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447103/commits/271adc4df7d728deb158b06eee3b98bc17cb0617
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kennedyshead/aioasuswrt/compare/v1.4.0...v1.5.0

Changelog: https://github.com/kennedyshead/aioasuswrt/releases/tag/v1.5.0
---
 .../python-modules/aioasuswrt/default.nix           | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aioasuswrt/default.nix b/pkgs/development/python-modules/aioasuswrt/default.nix
index 2544f86902ee..99af9278e631 100644
--- a/pkgs/development/python-modules/aioasuswrt/default.nix
+++ b/pkgs/development/python-modules/aioasuswrt/default.nix
@@ -7,22 +7,19 @@
   pytest-asyncio_0,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aioasuswrt";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "kennedyshead";
     repo = "aioasuswrt";
-    tag = "V${version}";
-    hash = "sha256-RQxIgAU9KsTbcTKc/Zl+aP77lbDSeiYzR48MtIVwacc=";
+    tag = "v${version}";
+    hash = "sha256-Dipyl9njf3EH6ugm3+jrNulqJ5cMnmihOwSZHkqdueg=";
   };
 
   build-system = [ setuptools ];
@@ -41,8 +38,8 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python module for Asuswrt";
     homepage = "https://github.com/kennedyshead/aioasuswrt";
-    changelog = "https://github.com/kennedyshead/aioasuswrt/releases/tag/V${version}";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/kennedyshead/aioasuswrt/releases/tag/${src.tag}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
