From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3Packages.scim2-tester: 0.2.8 -> 0.6.4
Date: Sat, 31 Oct 2026 18:52:18 +0000
Message-ID: <581494.patch.a8dc1939e3ee@nixpkgs.nixlore.dev>
In-Reply-To: <581494@nixpkgs.nixlore.dev>
References: <581494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581494/commits/a8dc1939e3ee719e3ba53fc5c9d0c4cde7d8f2d0
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-scim/scim2-tester/compare/0.2.8...0.6.4

Changelog: https://github.com/python-scim/scim2-tester/releases/tag/0.6.4
---
 .../python-modules/scim2-tester/default.nix           | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
index bedbcec478bf..43d6e44fc495 100644
--- a/pkgs/development/python-modules/scim2-tester/default.nix
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   uv-build,
   scim2-client,
@@ -13,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "scim2-tester";
-  version = "0.2.8";
+  version = "0.6.4";
 
   pyproject = true;
 
@@ -21,12 +20,12 @@ buildPythonPackage rec {
     owner = "python-scim";
     repo = "scim2-tester";
     tag = version;
-    hash = "sha256-mWlIZC7080YABBWT2oNDVyrV5YrRzkzCUSZZBK7NNVM=";
+    hash = "sha256-V57yIi/0SbvRxqtXbZ5TKbNzieVZpIhx3l0Kwm/N7JE=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'uv_build>=0.8.9,<0.9.0' 'uv_build'
+      --replace-fail 'uv_build>=0.12.13,<0.14.0' 'uv_build'
   '';
 
   build-system = [ uv-build ];
@@ -41,11 +40,11 @@ buildPythonPackage rec {
     pytest-scim2-server
     pytest-httpserver
   ]
-  ++ optional-dependencies.httpx;
+  ++ optional-dependencies.httpx2;
 
   pythonImportsCheck = [ "scim2_tester" ];
 
-  optional-dependencies.httpx = scim2-client.optional-dependencies.httpx;
+  optional-dependencies.httpx2 = scim2-client.optional-dependencies.httpx2;
 
   meta = {
     description = "SCIM RFCs server compliance checker";
