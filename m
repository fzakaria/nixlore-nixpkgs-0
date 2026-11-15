From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-gvm: 26.11.1 -> 27.10.1
Date: Sun, 15 Nov 2026 14:31:01 +0000
Message-ID: <588612.patch.eaa29625378f@nixpkgs.nixlore.dev>
In-Reply-To: <588612@nixpkgs.nixlore.dev>
References: <588612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588612/commits/eaa29625378f1de6e60410173cbea9bc53b23bd6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/greenbone/python-gvm/compare/v26.11.1...v27.10.1

Changelog: https://github.com/greenbone/python-gvm/releases/tag/v27.10.1
---
 .../python-modules/python-gvm/default.nix     | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/python-gvm/default.nix b/pkgs/development/python-modules/python-gvm/default.nix
index a678ab70d65f..3490f610e933 100644
--- a/pkgs/development/python-modules/python-gvm/default.nix
+++ b/pkgs/development/python-modules/python-gvm/default.nix
@@ -2,38 +2,37 @@
   lib,
   stdenv,
   buildPythonPackage,
-  defusedxml,
   fetchFromGitHub,
+  hatchling,
+  httpx,
   lxml,
   paramiko,
-  poetry-core,
   pontos,
   pytestCheckHook,
-  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-gvm";
-  version = "26.11.1";
+  version = "27.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "python-gvm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NTUDFZnDavHhl5AELMNj8AkwwVtY+96cMB9uhm4veQg=";
+    hash = "sha256-c8L7RAX9Zdnze9/vIR4bMPEHeRMPSYXxVUUD+vW4N+g=";
   };
 
-  build-system = [ poetry-core ];
-
   pythonRelaxDeps = [ "defusedxml" ];
 
+  build-system = [ hatchling ];
+
   dependencies = [
-    defusedxml
+    httpx
     lxml
     paramiko
-    typing-extensions
-  ];
+  ]
+  ++ httpx.optional-dependencies.http2;
 
   nativeCheckInputs = [
     pontos
