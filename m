From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] lib.types: add variables to global scope
Date: Thu, 07 May 2026 22:59:03 +0000
Message-ID: <517843.patch.1f94af932c20@nixpkgs.nixlore.dev>
In-Reply-To: <517843@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843/commits/1f94af932c20e31a5ae27bdb98a22c0c050cb850
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index f0e3f282a54a..b943f2bd5d43 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -8,6 +8,7 @@ let
     elem
     flip
     hasContext
+    functionArgs
     isAttrs
     isBool
     isDerivation
@@ -1115,9 +1116,7 @@ rec {
       check = isFunction;
       merge = loc: defs: {
         # An argument attribute has a default when it has a default in all definitions
-        __functionArgs = lib.zipAttrsWith (_: lib.all (x: x)) (
-          lib.map (fn: lib.functionArgs fn.value) defs
-        );
+        __functionArgs = zipAttrsWith (_: all (x: x)) (map (fn: functionArgs fn.value) defs);
         __functor =
           _: callerArgs:
           (mergeDefinitions (loc ++ [ "<function body>" ]) elemType (
