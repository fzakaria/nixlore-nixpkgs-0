From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_python3Packages.temporalio:_1.12.0_=E2=86=92_1.15.0?=
Date: Thu, 07 Aug 2025 12:24:18 +0000
Message-ID: <431733.patch.344565aa3ae3@nixpkgs.nixlore.dev>
In-Reply-To: <431733@nixpkgs.nixlore.dev>
References: <431733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431733/commits/344565aa3ae399d621ef7885d5a6997a091f2437
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/temporalio/default.nix            | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
index c176b65a1ebe..271031ee9090 100644
--- a/pkgs/development/python-modules/temporalio/default.nix
+++ b/pkgs/development/python-modules/temporalio/default.nix
@@ -5,9 +5,10 @@
   cargo,
   fetchFromGitHub,
   maturin,
+  nexusrpc,
   pythonOlder,
   poetry-core,
-  protobuf,
+  protobuf5,
   python-dateutil,
   rustc,
   rustPlatform,
@@ -19,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "temporalio";
-  version = "1.12.0";
+  version = "1.15.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,7 +29,7 @@ buildPythonPackage rec {
     owner = "temporalio";
     repo = "sdk-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-u74zbzYNVxMi0sdiPlBoEU+wAa24JmMksz7hGvraDeM=";
+    hash = "sha256-NY7+ryldTV60K1Ky9Q1iNEmXqXlZgSMEE4f6PGeZ5BE=";
     fetchSubmodules = true;
   };
 
@@ -39,7 +40,7 @@ buildPythonPackage rec {
       src
       cargoRoot
       ;
-    hash = "sha256-OIapL1+g6gIgyVzdB68PuK2K2RIr01DSm/UbCdt9kNY=";
+    hash = "sha256-Z0LxIGY7af1tcRTcMe4FDCH1zxzX1J9AJuZfZUMAAUI=";
   };
 
   cargoRoot = "temporalio/bridge";
@@ -54,7 +55,8 @@ buildPythonPackage rec {
   '';
 
   dependencies = [
-    protobuf
+    nexusrpc
+    protobuf5
     types-protobuf
     typing-extensions
   ]
