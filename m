From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ddgs: 9.13.1 -> 9.14.1
Date: Sat, 18 Apr 2026 21:40:51 +0000
Message-ID: <511242.patch.f8f99054baa3@nixpkgs.nixlore.dev>
In-Reply-To: <511242@nixpkgs.nixlore.dev>
References: <511242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511242/commits/f8f99054baa38c3badfce9e2b40e4ed7c4f072c3
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- changelog: https://github.com/deedy5/ddgs/compare/v9.13.1...v9.14.1
- add dht optional dependencies
---
 pkgs/development/python-modules/ddgs/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ddgs/default.nix b/pkgs/development/python-modules/ddgs/default.nix
index f6e2067e1a1e..358de956b071 100644
--- a/pkgs/development/python-modules/ddgs/default.nix
+++ b/pkgs/development/python-modules/ddgs/default.nix
@@ -8,20 +8,21 @@
   mcp,
   primp,
   setuptools,
+  trio,
   uvicorn,
   versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ddgs";
-  version = "9.13.1";
+  version = "9.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "ddgs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PCw6P8bYFmdRzDGyOsJ5vOBR8oEQkOSbvy5lGmkzdMQ=";
+    hash = "sha256-KA8MIuzArdkP/nlkaKdqJd/15Lb36Q7ePbVUf81iY6M=";
   };
 
   build-system = [ setuptools ];
@@ -40,6 +41,11 @@ buildPythonPackage (finalAttrs: {
     mcp = [
       mcp
     ];
+    dht = [
+      fastapi
+      uvicorn
+      trio
+    ];
   };
 
   nativeCheckInputs = [ versionCheckHook ];
