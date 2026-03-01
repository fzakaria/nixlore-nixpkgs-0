From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiogithubapi: 25.5.0 -> 26.0.0
Date: Sun, 01 Mar 2026 09:57:39 +0000
Message-ID: <495475.patch.425a20d4ea89@nixpkgs.nixlore.dev>
In-Reply-To: <495475@nixpkgs.nixlore.dev>
References: <495475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495475/commits/425a20d4ea89723be44d1aef92e77efbed28142d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ludeeus/aiogithubapi/releases/tag/26.0.0
---
 .../python-modules/aiogithubapi/default.nix           | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiogithubapi/default.nix b/pkgs/development/python-modules/aiogithubapi/default.nix
index 7603684fea3b..b1c79375b43f 100644
--- a/pkgs/development/python-modules/aiogithubapi/default.nix
+++ b/pkgs/development/python-modules/aiogithubapi/default.nix
@@ -2,11 +2,10 @@
   lib,
   aiohttp,
   aresponses,
-  async-timeout,
   backoff,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   pytest-asyncio,
   pytestCheckHook,
   sigstore,
@@ -15,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "aiogithubapi";
-  version = "25.5.0";
+  version = "26.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ludeeus";
     repo = "aiogithubapi";
     tag = version;
-    hash = "sha256-zl9QpFpkvSTs0BUDMBmwTeLY1YvNRSqbkIZ5LDUP3zw=";
+    hash = "sha256-LQFOmg59kusqYtaLQaFePh+4aM25MaXVNkYy3PIeZ5A=";
   };
 
   __darwinAllowLocalNetworking = true;
@@ -34,13 +33,11 @@ buildPythonPackage rec {
       --replace-fail 'version = "0"' 'version = "${version}"'
   '';
 
-  pythonRelaxDeps = [ "async-timeout" ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
-    async-timeout
     backoff
   ];
 
