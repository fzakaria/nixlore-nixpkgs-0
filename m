From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.isFunction: failing test for non-function __functor
Date: Fri, 14 Aug 2026 17:01:27 +0000
Message-ID: <552711.patch.703a4f5e0084@nixpkgs.nixlore.dev>
In-Reply-To: <552711@nixpkgs.nixlore.dev>
References: <552711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552711/commits/703a4f5e0084d91a52a5098e0bb1ca0e26947f6c
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test errors trying to call the non-function `__functor`.
---
 lib/tests/misc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 125e772a70e3..e118461a3d35 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -978,6 +978,10 @@ runTests {
     expr = isFunction { __functor = _: null; };
     expected = false;
   };
+  testIsFunctionAttrsWithNonFunctionFunctor = {
+    expr = isFunction { __functor = null; };
+    expected = false;
+  };
 
   testIsStorePath = {
     expr =
