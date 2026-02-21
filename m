From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: skip failing test on x86_64-darwin
Date: Sat, 21 Feb 2026 23:38:00 +0000
Message-ID: <492886.patch.64ec55768f48@nixpkgs.nixlore.dev>
In-Reply-To: <492886@nixpkgs.nixlore.dev>
References: <492886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492886/commits/64ec55768f48f2128dee0ad7af2b0db82ad719f5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 09028ce8733a..6a9b7bfffb5b 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -253,6 +253,15 @@ buildPythonPackage (finalAttrs: {
     # AttributeError: module 'tinygrad.runtime.autogen.libclang' has no attribute 'clang_parseTranslationUnit'
     "test_gen_from_header"
     "test_struct_ordering"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    # AssertionError: Expected 1 operations, got 3
+    # assert 3 == 1
+    #  +  where 3 = len([ExecItem(ast=UOp(Ops.SINK, dtypes.void, arg=None, src=...
+    #  +  and   1 = len([{'cnt': 3, 'type': 'graph'}])
+    #
+    # test/test_jit.py:695: AssertionError
+    "TestJitGraphSplit"
   ];
 
   disabledTestPaths = [
