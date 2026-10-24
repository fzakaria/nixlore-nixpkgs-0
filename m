From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.connectrpc: 0.12.1 -> 0.13.0
Date: Sat, 24 Oct 2026 12:49:42 +0000
Message-ID: <578312.patch.2a380e33261a@nixpkgs.nixlore.dev>
In-Reply-To: <578312@nixpkgs.nixlore.dev>
References: <578312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578312/commits/2a380e33261a93e7a524329303219d279fe0b407
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/connectrpc/connect-py/releases/tag/v0.13.0
---
 pkgs/development/python-modules/connectrpc/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/connectrpc/default.nix b/pkgs/development/python-modules/connectrpc/default.nix
index a0528662ed49..b0c45323abb1 100644
--- a/pkgs/development/python-modules/connectrpc/default.nix
+++ b/pkgs/development/python-modules/connectrpc/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "connectrpc";
-  version = "0.12.1";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "connectrpc";
     repo = "connect-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tAI5zk0yzse7463mm78B6VGVnc/WCQ06iKyovWdoRK0=";
+    hash = "sha256-/lT/u/yyLZWkU92MgLFq6v1Jh+78O2WcW9/zqLNPTrc=";
   };
 
   postPatch = ''
@@ -70,6 +70,11 @@ buildPythonPackage (finalAttrs: {
     "test/test_grpc.py"
   ];
 
+  disabledTests = [
+    # importlib.metadata.PackageNotFoundError
+    "test_joint_release_package_versions_match"
+  ];
+
   meta = {
     description = "Server and client runtime library for Connect RPC";
     homepage = "https://github.com/connectrpc/connect-py";
