From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.agent-py: 0.0.24 -> 0.0.25
Date: Wed, 11 Nov 2026 09:42:46 +0000
Message-ID: <586642.patch.3669e47f6fe2@nixpkgs.nixlore.dev>
In-Reply-To: <586642@nixpkgs.nixlore.dev>
References: <586642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586642/commits/3669e47f6fe28de665c7da6a32263cfb16b9cd59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ispysoftware/agent-py/compare/agent-py.0.0.24...agent-py.0.0.25
---
 .../python-modules/agent-py/default.nix        | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/agent-py/default.nix b/pkgs/development/python-modules/agent-py/default.nix
index 814239f70a1e..16143ad35e75 100644
--- a/pkgs/development/python-modules/agent-py/default.nix
+++ b/pkgs/development/python-modules/agent-py/default.nix
@@ -1,34 +1,24 @@
 {
+  lib,
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  lib,
-  setuptools,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "agent-py";
-  version = "0.0.24";
+  version = "0.0.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ispysoftware";
     repo = "agent-py";
     tag = "agent-py.${version}";
-    hash = "sha256-PP4gQ3AFYLJPUt9jhhiV9HkfBhIzd+JIsGpgK6FNmaE=";
+    hash = "sha256-G7rmOl2H/xpOSVmjvZXLm8WBqn+aCgOzqz/yKy2huMY=";
   };
 
-  patches = [
-    # https://github.com/ispysoftware/agent-py/pull/4
-    (fetchpatch {
-      name = "replace-async-timeout-with-asyncio.timeout.patch";
-      url = "https://github.com/ispysoftware/agent-py/commit/2d7bcf46dce9bc733ce243858f0e91ced512c72d.patch";
-      hash = "sha256-G/C/e/F+xtUH+2a7mNhhKONqVjYvLHt5/I75WGafl0w=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [ aiohttp ];
