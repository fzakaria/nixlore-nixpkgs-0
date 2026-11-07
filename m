From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyreqwest: fix build with system libs
Date: Sat, 07 Nov 2026 05:36:17 +0000
Message-ID: <584288.patch.fbcd2180ca8f@nixpkgs.nixlore.dev>
In-Reply-To: <584288@nixpkgs.nixlore.dev>
References: <584288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584288/commits/fbcd2180ca8f8ac4a796c703ddf51f7dbfc83d47
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/pyreqwest/default.nix | 10 ++++++++++
 pkgs/top-level/python-packages.nix                    |  2 +-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyreqwest/default.nix b/pkgs/development/python-modules/pyreqwest/default.nix
index f302ac1569fe..7ee864345a44 100644
--- a/pkgs/development/python-modules/pyreqwest/default.nix
+++ b/pkgs/development/python-modules/pyreqwest/default.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   buildPythonPackage,
   cacert,
   dirty-equals,
@@ -7,6 +8,7 @@
   granian,
   httpx,
   lib,
+  pkg-config,
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
@@ -16,6 +18,7 @@
   syrupy,
   trustme,
   yarl,
+  zstd-c,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -40,6 +43,13 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.maturinBuildHook
   ];
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    aws-lc
+    zstd-c
+  ];
+
   pythonImportsCheck = [ "pyreqwest" ];
 
   nativeCheckInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 616db1389297..f945588a2b4d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16234,7 +16234,7 @@ self: super: with self; {
 
   pyrepetierng = callPackage ../development/python-modules/pyrepetierng { };
 
-  pyreqwest = callPackage ../development/python-modules/pyreqwest { };
+  pyreqwest = callPackage ../development/python-modules/pyreqwest { zstd-c = pkgs.zstd; };
 
   pyrevolve = callPackage ../development/python-modules/pyrevolve { };
 
