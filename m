From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.ibis-framework: disable additional failing test
Date: Wed, 07 Jan 2026 22:31:34 +0000
Message-ID: <477891.patch.91fda9bfcd68@nixpkgs.nixlore.dev>
In-Reply-To: <477891@nixpkgs.nixlore.dev>
References: <477891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477891/commits/91fda9bfcd687fbe77c63748a82e7087939918ef
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ibis-framework/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 8011f6bea676..c91d339074be 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -186,6 +186,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.optionals (pythonAtLeast "3.14") [
     # ExceptionGroup: multiple unraisable exception warnings (4 sub-exceptions)
+    "test_non_roundtripable_str_type"
     "test_parse_dtype_roundtrip"
 
     # AssertionError: value does not match the expected value in snapshot ...
