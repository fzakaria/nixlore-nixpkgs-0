From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python314Packages.ploomber-core: disable tests that depend on pre-3.14 attributes
Date: Mon, 16 Feb 2026 20:46:27 +0000
Message-ID: <491152.patch.386033debcdd@nixpkgs.nixlore.dev>
In-Reply-To: <491152@nixpkgs.nixlore.dev>
References: <491152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491152/commits/386033debcdd4b31a54444813a4807bcaa1ae32a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ploomber-core/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/ploomber-core/default.nix b/pkgs/development/python-modules/ploomber-core/default.nix
index 52907f3127d1..3d6ac8dfbfd9 100644
--- a/pkgs/development/python-modules/ploomber-core/default.nix
+++ b/pkgs/development/python-modules/ploomber-core/default.nix
@@ -6,6 +6,7 @@
   pyyaml,
   posthog,
   pytestCheckHook,
+  pythonAtLeast,
   typing-extensions,
 }:
 
@@ -36,6 +37,11 @@ buildPythonPackage rec {
     "exceptions" # requires stderr capture
   ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.14") [
+    # Depends on pre-3.14 attribute access
+    "tests/test_config.py"
+  ];
+
   pythonImportsCheck = [ "ploomber_core" ];
 
   meta = {
