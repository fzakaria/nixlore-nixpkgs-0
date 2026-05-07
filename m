From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.oinker: enable tests octodns-providers.porkbun: enable tests
Date: Thu, 07 May 2026 02:35:50 +0000
Message-ID: <517510.patch.0e6e424ddf4d@nixpkgs.nixlore.dev>
In-Reply-To: <517510@nixpkgs.nixlore.dev>
References: <517510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517510/commits/0e6e424ddf4df70809289faeae80632b07bac739
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oc/octodns/providers/porkbun/package.nix  | 11 ++++++++++-
 .../python-modules/oinker/default.nix         | 19 +++++++++++++++++++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/octodns/providers/porkbun/package.nix b/pkgs/by-name/oc/octodns/providers/porkbun/package.nix
index db0ef703a58f..65f366185c45 100644
--- a/pkgs/by-name/oc/octodns/providers/porkbun/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/porkbun/package.nix
@@ -2,9 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  uv-build,
   octodns,
   oinker,
+  pytest-cov-stub,
+  pytest-randomly,
+  pytestCheckHook,
+  uv-build,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "octodns-porkbun";
@@ -25,6 +28,12 @@ buildPythonPackage (finalAttrs: {
     oinker
   ];
 
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-randomly
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "octodns_porkbun" ];
 
   meta = {
diff --git a/pkgs/development/python-modules/oinker/default.nix b/pkgs/development/python-modules/oinker/default.nix
index 5647a0ccc059..f3f3fdd7e4cf 100644
--- a/pkgs/development/python-modules/oinker/default.nix
+++ b/pkgs/development/python-modules/oinker/default.nix
@@ -3,6 +3,11 @@
   buildPythonPackage,
   fetchFromGitHub,
   httpx,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  rich,
+  typer,
   uv-build,
 }:
 buildPythonPackage (finalAttrs: {
@@ -21,6 +26,20 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ httpx ];
 
+  optional-dependencies = {
+    cli = [
+      rich
+      typer
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ]
+  ++ finalAttrs.finalPackage.optional-dependencies.cli;
+
   pythonImportsCheck = [ "oinker" ];
 
   meta = {
