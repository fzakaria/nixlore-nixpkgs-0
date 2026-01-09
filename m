From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.aiohttp-utils: disable failing tests
Date: Fri, 09 Jan 2026 22:30:22 +0000
Message-ID: <478551.patch.3c8c012a8d0d@nixpkgs.nixlore.dev>
In-Reply-To: <478551@nixpkgs.nixlore.dev>
References: <478551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478551/commits/3c8c012a8d0d8091fbe372834c08e6c6d08685d2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp-utils/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-utils/default.nix b/pkgs/development/python-modules/aiohttp-utils/default.nix
index 5b4976bd8718..7fae9b8a46d2 100644
--- a/pkgs/development/python-modules/aiohttp-utils/default.nix
+++ b/pkgs/development/python-modules/aiohttp-utils/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   setuptools,
   aiohttp,
   python-mimeparse,
@@ -48,6 +49,13 @@ buildPythonPackage rec {
     "test_renders_to_json_by_default"
   ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.14") [
+    # RuntimeError: There is no current event loop in thread 'MainThread'.
+    "tests/test_examples.py"
+    "tests/test_negotiation.py"
+    "tests/test_routing.py"
+  ];
+
   meta = {
     description = "Handy utilities for building aiohttp.web applications";
     homepage = "https://github.com/sloria/aiohttp-utils";
