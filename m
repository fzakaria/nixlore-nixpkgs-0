From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.redis: 8.0.1 -> 8.1.0
Date: Thu, 30 Jul 2026 23:57:37 +0000
Message-ID: <547590.patch.6f9e207dc9c5@nixpkgs.nixlore.dev>
In-Reply-To: <547590@nixpkgs.nixlore.dev>
References: <547590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547590/commits/6f9e207dc9c5bf3e7e69c2d109256ea8efb5ca4f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/redis/redis-py/compare/v8.0.1...v8.1.0

Changelog: https://github.com/redis/redis-py/releases/tag/v8.1.0
---
 pkgs/development/python-modules/redis/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redis/default.nix b/pkgs/development/python-modules/redis/default.nix
index 2e92150b8f9e..a8e419108252 100644
--- a/pkgs/development/python-modules/redis/default.nix
+++ b/pkgs/development/python-modules/redis/default.nix
@@ -33,6 +33,7 @@
   xxhash,
 
   # tests
+  aiohttp,
   numpy,
   pytest-asyncio,
   pytestCheckHook,
@@ -41,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redis";
-  version = "8.0.1";
+  version = "8.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-41i4oZmbWi87KBSaAAaZe2gPlCpgw6kEPne1IA3PHQM=";
+    hash = "sha256-qKrJaI4IaqTzdeaxx7Q7vEvE6qmmtkrRKefkrhCy4Q4=";
   };
 
   build-system = [ hatchling ];
@@ -85,6 +86,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    aiohttp
     numpy
     pytest-asyncio
     pytestCheckHook
