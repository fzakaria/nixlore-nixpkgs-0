From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccacheStdenv: preserve stdenv override interface
Date: Wed, 12 Aug 2026 18:52:50 +0000
Message-ID: <552016.patch.82e92faeb8ce@nixpkgs.nixlore.dev>
In-Reply-To: <552016@nixpkgs.nixlore.dev>
References: <552016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552016/commits/82e92faeb8ce5901971bec746683e1c01b3edf16
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5.6-Sol)
---
 pkgs/by-name/cc/ccache/package.nix |  1 +
 pkgs/stdenv/adapters.nix           |  3 +-
 pkgs/top-level/all-packages.nix    | 99 +++++++++++++++++++++++-------
 3 files changed, 79 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index c836ea06440d..1b9e57701e2a 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -120,6 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
           isClang = unwrappedCC.isClang or false;
           isGNU = unwrappedCC.isGNU or false;
           isCcache = true;
+          inherit unwrappedCC;
         }
         // builtins.intersectAttrs {
           hardeningUnsupportedFlagsByTargetPlatform = null;
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index fb15a93de819..7c002ee5cbe4 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -316,6 +316,7 @@ rec {
       throw "Mold can't be used to emit Mach-O (Darwin) binaries"
     else
       let
+        unwrappedCC = stdenv.cc.cc.unwrappedCC or stdenv.cc.cc;
         bintools = stdenv.cc.bintools.override {
           extraBuildCommands = ''
             pushd $out/bin
@@ -340,7 +341,7 @@ rec {
         }
         //
           lib.optionalAttrs
-            (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12"))
+            (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast unwrappedCC.version "12"))
             {
               mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
                 env = (args.env or { }) // {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d5df6224d23..dad350a073d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4932,27 +4932,49 @@ with pkgs;
   # You can use a different directory, but whichever directory you choose
   # should be owned by user root, group nixbld with permissions 0770.
   ccacheWrapper =
-    makeOverridable
-      (
-        { extraConfig, cc }:
-        cc.override {
-          cc = ccache.links {
-            inherit extraConfig;
-            unwrappedCC = cc.cc;
+    let
+      makeCcacheWrapper =
+        args@{ extraConfig, cc }:
+        let
+          wrapper = cc.override {
+            cc = ccache.links {
+              inherit extraConfig;
+              unwrappedCC = cc.cc;
+            };
           };
-        }
-      )
-      {
-        extraConfig = "";
-        inherit (stdenv) cc;
-      };
+        in
+        wrapper
+        // {
+          override =
+            newArgs:
+            let
+              evaluatedArgs = if builtins.isFunction newArgs then newArgs (wrapper // args) else newArgs;
+            in
+            if evaluatedArgs ? extraConfig then
+              let
+                ccacheArgs = builtins.intersectAttrs { extraConfig = null; } evaluatedArgs;
+                wrapperArgs = removeAttrs evaluatedArgs [ "extraConfig" ];
+                ccacheWrapper = makeCcacheWrapper (args // ccacheArgs);
+              in
+              if wrapperArgs == { } then ccacheWrapper else ccacheWrapper.override wrapperArgs
+            else
+              wrapper.override evaluatedArgs;
+          overrideCcache =
+            newArgs:
+            makeCcacheWrapper (args // (if builtins.isFunction newArgs then newArgs args else newArgs));
+        };
+    in
+    makeCcacheWrapper {
+      extraConfig = "";
+      inherit (stdenv) cc;
+    };
 
-  ccacheStdenv = lowPrio (
-    makeOverridable
-      (
+  ccacheStdenv =
+    let
+      makeCcacheStdenv =
         { stdenv, ... }@extraArgs:
         overrideCC stdenv (
-          buildPackages.ccacheWrapper.override (
+          buildPackages.ccacheWrapper.overrideCcache (
             {
               inherit (stdenv) cc;
             }
@@ -4960,12 +4982,43 @@ with pkgs;
               extraConfig = extraArgs.extraConfig;
             }
           )
-        )
-      )
-      {
-        inherit stdenv;
-      }
-  );
+        );
+
+      makeOverridableCcacheStdenv =
+        args:
+        let
+          ccacheStdenv' = lowPrio (makeCcacheStdenv args);
+        in
+        ccacheStdenv'
+        // {
+          override =
+            newArgs:
+            let
+              evaluatedArgs = if builtins.isFunction newArgs then newArgs (ccacheStdenv' // args) else newArgs;
+            in
+            if evaluatedArgs ? extraConfig || evaluatedArgs ? stdenv then
+              let
+                ccacheArgs = builtins.intersectAttrs {
+                  extraConfig = null;
+                  stdenv = null;
+                } evaluatedArgs;
+                stdenvArgs = removeAttrs evaluatedArgs [
+                  "extraConfig"
+                  "stdenv"
+                ];
+                ccacheStdenv = makeOverridableCcacheStdenv (args // ccacheArgs);
+              in
+              if stdenvArgs == { } then ccacheStdenv else ccacheStdenv.override stdenvArgs
+            else
+              ccacheStdenv'.override evaluatedArgs;
+          overrideCcache =
+            newArgs:
+            makeOverridableCcacheStdenv (
+              args // (if builtins.isFunction newArgs then newArgs args else newArgs)
+            );
+        };
+    in
+    makeOverridableCcacheStdenv { inherit stdenv; };
 
   chromedriver = callPackage ../development/tools/selenium/chromedriver { };
 
