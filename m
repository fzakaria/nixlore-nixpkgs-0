From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: compile platform-match patterns once
Date: Sun, 14 Jun 2026 14:43:05 +0000
Message-ID: <531672.patch.78f7ba8124f6@nixpkgs.nixlore.dev>
In-Reply-To: <531672@nixpkgs.nixlore.dev>
References: <531672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531672/commits/78f7ba8124f63ebccd9353984366016bd5b52cc2
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The platform predicates & doubles were using `lib.matchAttrs` which runs attrNames & re-inspects patterns on every function call.

This "compiles" the pattern predicate only once.
---
 lib/systems/doubles.nix | 17 ++++++++---------
 lib/systems/inspect.nix | 33 ++++++++++++++++++++++++++++++---
 2 files changed, 38 insertions(+), 12 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index e9fa908dfc88..96c645080340 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -2,8 +2,7 @@
 let
   inherit (lib) lists;
   inherit (lib.systems) parse;
-  inherit (lib.systems.inspect) predicates;
-  inherit (lib.attrsets) matchAttrs;
+  inherit (lib.systems.inspect) matchAnyAttrs predicates;
 
   all = [
     # Cygwin
@@ -160,31 +159,31 @@ in
   freebsd = filterDoubles predicates.isFreeBSD;
   # Should be better, but MinGW is unclear.
   gnu =
-    filterDoubles (matchAttrs {
+    filterDoubles (matchAnyAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnu;
     })
-    ++ filterDoubles (matchAttrs {
+    ++ filterDoubles (matchAnyAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnueabi;
     })
-    ++ filterDoubles (matchAttrs {
+    ++ filterDoubles (matchAnyAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnueabihf;
     })
-    ++ filterDoubles (matchAttrs {
+    ++ filterDoubles (matchAnyAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabin32;
     })
-    ++ filterDoubles (matchAttrs {
+    ++ filterDoubles (matchAnyAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabi64;
     })
-    ++ filterDoubles (matchAttrs {
+    ++ filterDoubles (matchAnyAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabielfv1;
     })
-    ++ filterDoubles (matchAttrs {
+    ++ filterDoubles (matchAnyAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabielfv2;
     });
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 36a4036f210a..acaca6357032 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -9,9 +9,11 @@ let
     hasPrefix
     isList
     mapAttrs
-    matchAttrs
     recursiveUpdateUntil
     toList
+    all
+    attrNames
+    isAttrs
     ;
 
   inherit (lib.strings) toJSON;
@@ -490,11 +492,36 @@ rec {
     ) pat1;
 
   matchAnyAttrs =
+    let
+      # Like lib.matchAttrs but with precomputed handlers.
+      # The way matchAnyAttrs is used in lib.systems benefits from partial application.
+      matchAttrs' =
+        pattern:
+        let
+          checks = map (
+            name:
+            let
+              expected = pattern.${name};
+            in
+            if isAttrs expected then
+              let
+                matchSub = matchAttrs' expected;
+              in
+              attrs: attrs ? ${name} && isAttrs attrs.${name} && matchSub attrs.${name}
+            else
+              attrs: attrs ? ${name} && attrs.${name} == expected
+          ) (attrNames pattern);
+        in
+        attrs: all (check: check attrs) checks;
+    in
     patterns:
     if isList patterns then
-      attrs: any (pattern: matchAttrs pattern attrs) patterns
+      let
+        matchers = map matchAttrs' patterns;
+      in
+      attrs: any (matcher: matcher attrs) matchers
     else
-      matchAttrs patterns;
+      matchAttrs' patterns;
 
   predicates = mapAttrs (_: matchAnyAttrs) patterns;
 
