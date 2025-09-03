From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wn: fix build, add missing test deps
Date: Wed, 03 Sep 2025 14:32:04 +0000
Message-ID: <439874.patch.64958a23d49b@nixpkgs.nixlore.dev>
In-Reply-To: <439874@nixpkgs.nixlore.dev>
References: <439874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439874/commits/64958a23d49bd23d075a6f48afcc1d495a55cc82
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/305658569
---
 pkgs/development/python-modules/wn/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wn/default.nix b/pkgs/development/python-modules/wn/default.nix
index 6637038c34a5..fed2a7662bee 100644
--- a/pkgs/development/python-modules/wn/default.nix
+++ b/pkgs/development/python-modules/wn/default.nix
@@ -3,10 +3,12 @@
   buildPythonPackage,
   fetchPypi,
   pytestCheckHook,
+  pytest-benchmark,
   pythonOlder,
   hatchling,
   httpx,
   tomli,
+  starlette,
 }:
 
 buildPythonPackage rec {
@@ -28,7 +30,17 @@ buildPythonPackage rec {
     tomli
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies.web = [
+    starlette
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-benchmark
+  ]
+  ++ optional-dependencies.web;
+
+  pytestFlags = [ "--benchmark-disable" ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
