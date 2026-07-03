From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.warnOnInstantiate: only warn when instantiating
Date: Fri, 03 Jul 2026 15:13:08 +0000
Message-ID: <538143.patch.2b75c4a0686d@nixpkgs.nixlore.dev>
In-Reply-To: <538143@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143/commits/2b75c4a0686d0b064e5a5d5dcf748a2bd0860c07
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously all attrs produced a warning other than a select few.
Now, only output path attrs will produce a warning, as implied by
the function's name.
---
 doc/release-notes/rl-2611.section.md |  2 ++
 lib/derivations.nix                  | 35 ++++++++++++++++++----------
 2 files changed, 25 insertions(+), 12 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1d2ebf599f7d..140df7fa7ced 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -38,6 +38,8 @@
   Additionally, the kernel module tree used inside the VM has been split out of the `kernel` argument into a new `kernelModules` argument (defaulting to `kernel`).
   Callers that overrode `kernel` with a module tree (e.g. from `pkgs.aggregateModules`) to make extra modules available must now pass it via `kernelModules` instead, keeping `kernel` pointing at a bootable kernel derivation.
 
+- `lib.warnOnInstantiate` now only warns when evaluating a `drvPath` or output path, like `outPath`.
+
 - The ARMv5 Linux kernel build now uses a standard configuration and generates a standard compressed image instead of the deprecated legacy U‐Boot image format.
   `lib.systems.{examples,platforms}.{sheevaplug,pogoplug4}` have been unified into `lib.systems.examples.armv5tel-multiplatform`.
   Note that there is no official support for ARMv5 and it is not possible to build even a simple NixOS configuration out of the box.
diff --git a/lib/derivations.nix b/lib/derivations.nix
index 15c3495163a8..490bf3ae6241 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -2,10 +2,23 @@
 
 let
   inherit (lib)
-    genAttrs
     isString
-    mapAttrs
-    removeAttrs
+    ;
+
+  inherit (lib.attrsets)
+    genAttrs
+    ;
+
+  inherit (lib.lists)
+    filter
+    ;
+
+  inherit (lib.trivial)
+    warn
+    ;
+
+  inherit (lib.derivations)
+    warnOnInstantiate
     ;
 
   showMaybeAttrPosPre =
@@ -221,9 +234,7 @@ in
   /**
     Wrap a derivation such that instantiating it produces a warning.
 
-    All attributes will be wrapped with `lib.warn` except from `.meta`, `.name`,
-    and `.type` which are used by `nix search`, and `.outputName` which avoids
-    double warnings with `nix-instantiate` and `nix-build`.
+    The `drvPath`, `outPath`, and `shellPath` attributes will be wrapped with `lib.warn` in the derivation and its outputs.
 
     # Inputs
 
@@ -254,15 +265,15 @@ in
   warnOnInstantiate =
     msg: drv:
     let
-      drvToWrap = removeAttrs drv [
-        "meta"
-        "name"
-        "type"
-        "outputName"
+      paths = filter (name: drv ? ${name}) [
+        "drvPath"
+        "outPath"
+        "shellPath"
       ];
     in
     drv
-    // mapAttrs (_: lib.warn msg) drvToWrap
+    // genAttrs paths (name: warn msg drv.${name})
+    // genAttrs (drv.outputs or [ ]) (name: warnOnInstantiate msg drv.${name})
     // (
       if drv ? overrideAttrs && builtins.isFunction drv.overrideAttrs then
         { overrideAttrs = x: lib.derivations.warnOnInstantiate msg (drv.overrideAttrs x); }
