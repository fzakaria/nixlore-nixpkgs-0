From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bleak-retry-connector: update dependencies
Date: Sat, 01 Nov 2025 04:01:43 +0000
Message-ID: <457442.patch.49cf03303ba0@nixpkgs.nixlore.dev>
In-Reply-To: <457442@nixpkgs.nixlore.dev>
References: <457442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457442/commits/49cf03303ba08d0c516c7bde57332b9f148792ba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bleak-retry-connector/default.nix           | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bleak-retry-connector/default.nix b/pkgs/development/python-modules/bleak-retry-connector/default.nix
index 1c665e12d6e8..5d3578df5ef2 100644
--- a/pkgs/development/python-modules/bleak-retry-connector/default.nix
+++ b/pkgs/development/python-modules/bleak-retry-connector/default.nix
@@ -9,6 +9,8 @@
   pytestCheckHook,
   pytest-asyncio,
   pytest-cov-stub,
+  pythonOlder,
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -25,11 +27,16 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  dependencies = [
-    bleak
-    bluetooth-adapters
-    dbus-fast
-  ];
+  dependencies =
+    lib.optionals (pythonOlder "3.14") [
+      bleak
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && pythonOlder "3.14") [
+      bluetooth-adapters
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      dbus-fast
+    ];
 
   nativeCheckInputs = [
     pytest-asyncio
