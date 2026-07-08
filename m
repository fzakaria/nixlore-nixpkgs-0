From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlsrpt-reporter: disable failing tests
Date: Wed, 08 Jul 2026 16:06:49 +0000
Message-ID: <539658.patch.ec272fbc8da8@nixpkgs.nixlore.dev>
In-Reply-To: <539658@nixpkgs.nixlore.dev>
References: <539658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539658/commits/ec272fbc8da8d8ba6e388ec03066f092c65d40ed
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests match on argparse output, which changed in Python 3.14.
---
 pkgs/by-name/tl/tlsrpt-reporter/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tl/tlsrpt-reporter/package.nix b/pkgs/by-name/tl/tlsrpt-reporter/package.nix
index fe34b0d91050..ad67d0e61a70 100644
--- a/pkgs/by-name/tl/tlsrpt-reporter/package.nix
+++ b/pkgs/by-name/tl/tlsrpt-reporter/package.nix
@@ -58,6 +58,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     python3.pkgs.pytestCheckHook
   ];
 
+  disabledTests = [
+    # argparse string matching offset since py314
+    "test_b0rkcmd"
+    "test_intarg_cmd_float"
+    "test_intarg_cmd_string"
+  ];
+
   pythonImportsCheck = [
     "tlsrpt_reporter"
   ];
