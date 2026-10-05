From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] buildPythonPackage: makeOverridablePythonPackage: overrideWith: simplify micro-optimisation
Date: Mon, 05 Oct 2026 20:51:08 +0000
Message-ID: <570621.patch.57e4dc25c646@nixpkgs.nixlore.dev>
In-Reply-To: <570621@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621/commits/57e4dc25c6464f87141eef3392e7fc80c92e916b
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/python-packages-base.nix           | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 97c72486de28..92dd6ceb9157 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -5,6 +5,13 @@
   python,
 }:
 
+let
+  inherit (lib)
+    isFunction
+    toExtension
+    ;
+in
+
 self:
 
 let
@@ -24,19 +31,19 @@ let
       let
         result = f origArgs;
         overrideWith =
-          if lib.isFunction origArgs then
-            newArgs: lib.extends (lib.toExtension newArgs) origArgs
+          newArgs:
+          # Only build a fixed-point when origArgs or newArgs are functions
+          # to reduce allocation/GC.
+          if isFunction origArgs || isFunction newArgs then
+            # In-lined `lib.extends`.
+            finalAttrs:
+            let
+              previousArgs = if isFunction origArgs then origArgs finalAttrs else origArgs;
+              updatingArgs = if isFunction newArgs then toExtension newArgs finalAttrs previousArgs else newArgs;
+            in
+            previousArgs // updatingArgs
           else
-            newArgs:
-            # origAttrs is a plain set here.
-            # Only build a fixed-point when newArgs is an extension
-            # to reduce allocation/GC.
-            if !(lib.isFunction newArgs) then
-              origArgs // newArgs
-            else if !(lib.isFunction (newArgs origArgs)) then
-              origArgs // newArgs origArgs
-            else
-              finalAttrs: origArgs // newArgs finalAttrs origArgs;
+            origArgs // newArgs;
       in
       if lib.isAttrs result then
         result
