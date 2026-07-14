From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.cwsandbox: provide pytest-dotenv for tests
Date: Tue, 14 Jul 2026 15:38:40 +0000
Message-ID: <541843.patch.062e14e2f9b1@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/062e14e2f9b1f544a0d7355394553670c31cebfc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pytest 9.1 fails hard when there are unhandled settings in its config.
---
 pkgs/development/python-modules/cwsandbox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cwsandbox/default.nix b/pkgs/development/python-modules/cwsandbox/default.nix
index 33f1ddd727c6..cfba92ff6376 100644
--- a/pkgs/development/python-modules/cwsandbox/default.nix
+++ b/pkgs/development/python-modules/cwsandbox/default.nix
@@ -16,6 +16,7 @@
 
   # tests
   pytest-asyncio,
+  pytest-dotenv,
   pytestCheckHook,
 }:
 
@@ -55,6 +56,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-dotenv
     pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.cli;
