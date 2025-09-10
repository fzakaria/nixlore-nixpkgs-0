From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.makeOverridable: propagate .override
Date: Wed, 10 Sep 2025 18:42:55 +0000
Message-ID: <441853.patch.0b1e6c4088b3@nixpkgs.nixlore.dev>
In-Reply-To: <441853@nixpkgs.nixlore.dev>
References: <441853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441853/commits/0b1e6c4088b38f1fc5dd38bbbbe05459d4d005c9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 16f248cd1b20..ce20c3b57230 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -154,6 +154,7 @@ rec {
   makeOverridable =
     f:
     let
+      fargs = functionArgs f;
       # Creates a functor with the same arguments as f
       mirrorArgs = mirrorFunctionArgs f;
     in
@@ -178,11 +179,21 @@ rec {
         );
         # Change the result of the function call by applying g to it
         overrideResult = g: makeOverridable (mirrorArgs (args: g (f args))) origArgs;
+
+        overrideResultAndArgs = g: newArgs: makeOverridable (mirrorArgs (args: g (f args))) (overrideWith newArgs);
       in
       if isAttrs result then
         result
         // {
-          override = overrideArgs;
+          override = newArgs:
+            if result ? override then
+              let
+                outerArgs = intersectAttrs fargs newArgs;
+                innerArgs = removeAttrs newArgs (attrNames fargs);
+              in
+              overrideResultAndArgs (x: x.override innerArgs) outerArgs
+            else
+              overrideArgs newArgs;
           overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
           ${if result ? overrideAttrs then "overrideAttrs" else null} =
             /**
