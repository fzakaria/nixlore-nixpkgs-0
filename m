From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.urllib3: run more tests
Date: Mon, 08 Dec 2025 17:06:04 +0000
Message-ID: <469041.patch.de0008bac2c9@nixpkgs.nixlore.dev>
In-Reply-To: <469041@nixpkgs.nixlore.dev>
References: <469041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469041/commits/de0008bac2c9a48071bcb33765ccaf5f2024d6f5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets the tests running again and enables more of them. I still did
not manage to fix all of them.
---
 .../python-modules/urllib3/default.nix           | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
index 1ffb969719ba..474fcee846ce 100644
--- a/pkgs/development/python-modules/urllib3/default.nix
+++ b/pkgs/development/python-modules/urllib3/default.nix
@@ -16,9 +16,15 @@
   pysocks,
 
   # tests
+  httpx,
+  pyopenssl,
   pytestCheckHook,
+  pytest-socket,
   pytest-timeout,
+  quart,
+  quart-trio,
   tornado,
+  trio,
   trustme,
 }:
 
@@ -51,13 +57,23 @@ let
     };
 
     nativeCheckInputs = [
+      httpx
+      pyopenssl
+      pytest-socket
       pytest-timeout
       pytestCheckHook
+      quart
+      quart-trio
       tornado
+      trio
       trustme
     ]
     ++ lib.concatAttrValues optional-dependencies;
 
+    disabledTestMarks = [
+      "requires_network"
+    ];
+
     # Tests in urllib3 are mostly timeout-based instead of event-based and
     # are therefore inherently flaky. On your own machine, the tests will
     # typically build fine, but on a loaded cluster such as Hydra random
