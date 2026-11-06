From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.librehardwaremonitor-api: 1.11.1 -> 1.12.0
Date: Fri, 06 Nov 2026 01:24:48 +0000
Message-ID: <583840.patch.0cd60cfbb9d9@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/0cd60cfbb9d9aa7e46ff3fef45f10aad76b17ac5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../librehardwaremonitor-api/default.nix             | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/librehardwaremonitor-api/default.nix b/pkgs/development/python-modules/librehardwaremonitor-api/default.nix
index c28de0228210..1c9bd59f6f5b 100644
--- a/pkgs/development/python-modules/librehardwaremonitor-api/default.nix
+++ b/pkgs/development/python-modules/librehardwaremonitor-api/default.nix
@@ -1,22 +1,24 @@
 {
+  lib,
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  lib,
-  pytestCheckHook,
   hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+  syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "librehardwaremonitor-api";
-  version = "1.11.1";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sab44";
     repo = "librehardwaremonitor-api";
     tag = "v${version}";
-    hash = "sha256-GAJgLrfYhkdafk0DSgcNgXQ2vjtBf/kOEkkRw7i9rlE=";
+    hash = "sha256-KwQjE+B7RJxk7AR2NmOic2qvQjrHHzUmNNRh72HS1VY=";
   };
 
   build-system = [ hatchling ];
@@ -28,7 +30,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "librehardwaremonitor_api" ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytestCheckHook
+    syrupy
   ];
 
   meta = {
