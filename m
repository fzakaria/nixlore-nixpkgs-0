From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/43] python3Packages.pyswitchbot: 0.72.1 -> 0.74.0
Date: Thu, 27 Nov 2025 00:21:43 +0000
Message-ID: <465435.patch.6e6acbe6088b@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/6e6acbe6088b13fbb40572c0d23dce0161f3cb2f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pySwitchbot/compare/0.72.1...0.74.0

Changelog: https://github.com/Danielhiversen/pySwitchbot/releases/tag/0.73.0
           https://github.com/Danielhiversen/pySwitchbot/releases/tag/0.74.0
---
 .../development/python-modules/pyswitchbot/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyswitchbot/default.nix b/pkgs/development/python-modules/pyswitchbot/default.nix
index fbbd3e713495..6f0474933008 100644
--- a/pkgs/development/python-modules/pyswitchbot/default.nix
+++ b/pkgs/development/python-modules/pyswitchbot/default.nix
@@ -1,39 +1,37 @@
 {
   lib,
+  aiohttp,
   bleak,
   bleak-retry-connector,
-  boto3,
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
   pyopenssl,
   pytest-asyncio,
   pytestCheckHook,
-  requests,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyswitchbot";
-  version = "0.72.1";
+  version = "0.74.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pySwitchbot";
     tag = version;
-    hash = "sha256-QwCeq9EnE7oKqTtb6lmMcEw37dOK7WYbDEC984NujzY=";
+    hash = "sha256-3n6ErE17W5Gsf/Isw4o45JcDihYUHendx8MLgh8gALk=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    aiohttp
     bleak
     bleak-retry-connector
-    boto3
     cryptography
     pyopenssl
-    requests
   ];
 
   nativeCheckInputs = [
