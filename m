From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyswitchbot: 0.72.1 -> 0.74.0
Date: Sun, 16 Nov 2025 18:43:11 +0000
Message-ID: <462320.patch.bdca63e1cbf0@nixpkgs.nixlore.dev>
In-Reply-To: <462320@nixpkgs.nixlore.dev>
References: <462320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462320/commits/bdca63e1cbf0f61f112b9613ea861d97e6c0f21c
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
