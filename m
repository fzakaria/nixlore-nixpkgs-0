From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.surepy: 0.9.0 -> 0.10.0
Date: Fri, 06 Nov 2026 01:24:57 +0000
Message-ID: <583840.patch.ba3b783530ac@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/ba3b783530ac06a2fe18ebb122e7fc30abb9934a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/benleb/surepy/compare/v0.9.0...v0.10.0

Changelog: https://github.com/benleb/surepy/releases/tag/v0.10.0
---
 .../python-modules/surepy/default.nix         | 34 +++++--------------
 1 file changed, 9 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/surepy/default.nix b/pkgs/development/python-modules/surepy/default.nix
index 75d32713da4c..8066a698a104 100644
--- a/pkgs/development/python-modules/surepy/default.nix
+++ b/pkgs/development/python-modules/surepy/default.nix
@@ -1,56 +1,40 @@
 {
   lib,
-  aiodns,
   aiohttp,
-  async-timeout,
-  attrs,
-  brotlipy,
   buildPythonPackage,
-  faust-cchardet,
   click,
-  colorama,
   fetchFromGitHub,
-  halo,
   poetry-core,
-  requests,
+  pytest-asyncio,
+  pytest-cov,
+  pytestCheckHook,
   rich,
 }:
 
 buildPythonPackage rec {
   pname = "surepy";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "benleb";
     repo = "surepy";
     tag = "v${version}";
-    hash = "sha256-ETgpXSUUsV1xoZjdnL2bzn4HwDjKC2t13yXwf28OBqI=";
+    hash = "sha256-b93SqZr+9VKYHoFxkutZ01LsuvtGiDO5FrHIrZvho94=";
   };
 
-  pythonRelaxDeps = [
-    "aiohttp"
-    "async-timeout"
-    "rich"
-  ];
+  pythonRelaxDeps = [ "aiohttp" ];
 
   build-system = [ poetry-core ];
 
   dependencies = [
-    aiodns
     aiohttp
-    async-timeout
-    attrs
-    brotlipy
     click
-    colorama
-    faust-cchardet
-    halo
-    requests
     rich
-  ];
+  ]
+  ++ aiohttp.optional-dependencies.speedups;
 
-  # Project has no tests
+  # tests require to configure a token
   doCheck = false;
 
   pythonImportsCheck = [ "surepy" ];
