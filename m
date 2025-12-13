From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.victron-vrm: 0.1.8 -> 0.1.11
Date: Sat, 13 Dec 2025 22:10:21 +0000
Message-ID: <470554.patch.d651d0899159@nixpkgs.nixlore.dev>
In-Reply-To: <470554@nixpkgs.nixlore.dev>
References: <470554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470554/commits/d651d08991599260017dae80fc678ef10bd11d7e
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/KSoft-Si/vrm-client/releases/tag/v0.1.11

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/victron-vrm/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-vrm/default.nix b/pkgs/development/python-modules/victron-vrm/default.nix
index fdb916295599..597fb0b22cca 100644
--- a/pkgs/development/python-modules/victron-vrm/default.nix
+++ b/pkgs/development/python-modules/victron-vrm/default.nix
@@ -8,18 +8,19 @@
   pytest-asyncio,
   pytestCheckHook,
   pytz,
+  victron-mqtt,
 }:
 
 buildPythonPackage rec {
   pname = "victron-vrm";
-  version = "0.1.8";
+  version = "0.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KSoft-Si";
     repo = "vrm-client";
     tag = "v${version}";
-    hash = "sha256-NxkMUwiFD8C7Nrtd7cjoFvdkbAOJkIIt+TPtkous8Nc=";
+    hash = "sha256-t8YwoQzrcxX24xN2luvJLYaIZSoD3+guYETWeYE4tRw=";
   };
 
   build-system = [ hatchling ];
@@ -28,8 +29,11 @@ buildPythonPackage rec {
     aiohttp
     pydantic
     pytz
+    victron-mqtt
   ];
 
+  pythonRelaxDeps = [ "victron-mqtt" ];
+
   pythonImportsCheck = [ "victron_vrm" ];
 
   nativeCheckInputs = [
