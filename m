From: "Tomasz Feliksik" <tomasz.feliksik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-meta: do not force allowUnfree for every package
Date: Sun, 09 Aug 2026 19:24:16 +0000
Message-ID: <550880.patch.396d3fd199c2@nixpkgs.nixlore.dev>
In-Reply-To: <550880@nixpkgs.nixlore.dev>
References: <550880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550880/commits/396d3fd199c2dc9c44cb637706b49cb8111565cd
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hasDeniedUnfreeLicense read `allowUnfree` before anything else, so every
package forced Nixpkgs `config`. Where `config` is itself a function of
`pkgs` — the form pkgs/test/config-nix-unit.nix covers in
testStandaloneConfigFunctionPkgs — that closes a cycle and evaluation fails
with `infinite recursion`, currently on aarch64-darwin.

The original code tested `hasUnfreeLicense attrs` first, so for a free
package the `&&` short-circuited and `allowUnfree` was never forced; every
package consulted during stdenv bootstrap is free. Restore that ordering
while keeping the predicate selection cached once, which is what
270c9c9792ee set out to do.

Unfree gating is unchanged: `unrar` stays blocked under `{ }` and is allowed
under each of allowUnfree, allowUnfreePredicate and allowUnfreePackages,
identically before and after. tests.config-nix-unit goes 7/8 -> 8/8 on
aarch64-darwin.

Fixes #550879

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/stdenv/generic/check-meta.nix | 43 +++++++++++++++++-------------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 7532a02ffd1c..a3e5180455f9 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -174,26 +174,31 @@ let
   # Defaults to allow all names defined in config.allowUnfreePackages, and all
   # packages that match the unfree predicate function
   hasDeniedUnfreeLicense =
-    if allowUnfree then
-      _: false
-    else
-      let
-        listPredicate = pkg: elem (getName pkg) config.allowUnfreePackages;
-        definedListPredicate = config.allowUnfreePackages or [ ] != [ ];
-
-        explicitPredicate = config.allowUnfreePredicate;
-        # Be robust against misconfigured allowUnfreePredicate values such as null
-        definedExplicitPredicate = isFunction (config.allowUnfreePredicate or null);
-      in
-      if definedListPredicate then
-        if definedExplicitPredicate then
-          attrs: hasUnfreeLicense attrs && !(listPredicate attrs || explicitPredicate attrs)
+    let
+      listPredicate = pkg: elem (getName pkg) config.allowUnfreePackages;
+      definedListPredicate = config.allowUnfreePackages or [ ] != [ ];
+
+      explicitPredicate = config.allowUnfreePredicate;
+      # Be robust against misconfigured allowUnfreePredicate values such as null
+      definedExplicitPredicate = isFunction (config.allowUnfreePredicate or null);
+
+      # Still selected once, rather than per package.
+      deniedByPredicates =
+        if definedListPredicate then
+          if definedExplicitPredicate then
+            attrs: !(listPredicate attrs || explicitPredicate attrs)
+          else
+            attrs: !listPredicate attrs
+        else if definedExplicitPredicate then
+          attrs: !explicitPredicate attrs
         else
-          attrs: hasUnfreeLicense attrs && !listPredicate attrs
-      else if definedExplicitPredicate then
-        attrs: hasUnfreeLicense attrs && !explicitPredicate attrs
-      else
-        hasUnfreeLicense;
+          _: true;
+    in
+    # `hasUnfreeLicense` has to be tested before `allowUnfree`: for a free
+    # package the `&&` short-circuits and `allowUnfree` is never forced. Reading
+    # `allowUnfree` first makes every package force `config`, which is a cycle
+    # whenever `config` is itself a function of `pkgs`.
+    attrs: hasUnfreeLicense attrs && !allowUnfree && deniedByPredicates attrs;
 
   allowInsecure = getEnv "NIXPKGS_ALLOW_INSECURE" == "1";
 
