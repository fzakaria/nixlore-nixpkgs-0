From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.victron-vrm: 0.1.8 -> 0.1.11
Date: Sat, 14 Feb 2026 19:07:13 +0000
Message-ID: <490474.patch.cdf7d68e7237@nixpkgs.nixlore.dev>
In-Reply-To: <490474@nixpkgs.nixlore.dev>
References: <490474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490474/commits/cdf7d68e72370f09009ab4dfee75965f5d12a565
X-GitHub-Login: mdaniels5757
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
