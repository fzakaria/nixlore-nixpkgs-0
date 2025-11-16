From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cachecontrol: 0.14.3 -> 0.14.4
Date: Sun, 16 Nov 2025 00:03:27 +0000
Message-ID: <462089.patch.6f23c1cb9258@nixpkgs.nixlore.dev>
In-Reply-To: <462089@nixpkgs.nixlore.dev>
References: <462089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462089/commits/6f23c1cb9258632a0124e674f56351b9a3b8cfbc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ionrock/cachecontrol/compare/v0.14.3...v0.14.4

Changelog: https://github.com/psf/cachecontrol/releases/tag/v0.14.4
---
 .../python-modules/cachecontrol/default.nix           | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/cachecontrol/default.nix b/pkgs/development/python-modules/cachecontrol/default.nix
index fdcfbe5c24f4..cc614b5d954f 100644
--- a/pkgs/development/python-modules/cachecontrol/default.nix
+++ b/pkgs/development/python-modules/cachecontrol/default.nix
@@ -3,18 +3,17 @@
   buildPythonPackage,
   cherrypy,
   fetchFromGitHub,
-  flit-core,
   filelock,
-  mock,
   msgpack,
   pytestCheckHook,
   redis,
   requests,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "cachecontrol";
-  version = "0.14.3";
+  version = "0.14.4";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -23,10 +22,10 @@ buildPythonPackage rec {
     owner = "ionrock";
     repo = "cachecontrol";
     tag = "v${version}";
-    hash = "sha256-V8RWTDxhKCvf5bz2j6anp8bkCzkicTRY+Kd6eHu1peg=";
+    hash = "sha256-627SqJocVOO0AfI8vswPqOr15MA/Lx7RLAdRAXzWu84=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ uv-build ];
 
   dependencies = [
     msgpack
@@ -40,9 +39,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     cherrypy
-    mock
     pytestCheckHook
-    requests
   ]
   ++ lib.flatten (builtins.attrValues optional-dependencies);
 
