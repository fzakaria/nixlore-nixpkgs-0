From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] stdenv.mkDerivation: invert conditions, move stdenv check upwards
Date: Mon, 27 Apr 2026 04:06:51 +0000
Message-ID: <513858.patch.efa31b9d8b44@nixpkgs.nixlore.dev>
In-Reply-To: <513858@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858/commits/efa31b9d8b442e92afc0609827816110638d0b50
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 32 +++++++++++++------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index f7c935168852..d4493b9aaf4f 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -229,7 +229,9 @@ let
   canExecuteHostOnBuild = buildPlatform.canExecute hostPlatform;
   defaultHardeningFlags =
     (if stdenvHasCC then stdenv.cc else { }).defaultHardeningFlags or knownHardeningFlags;
-  stdenvHostSuffix = optionalString (hostPlatform != buildPlatform) "-${hostPlatform.config}";
+  stdenvHostSuffix = optionalString (
+    hostPlatform != buildPlatform && stdenvHasCC
+  ) "-${hostPlatform.config}";
   stdenvStaticMarker = optionalString isStatic "-static";
   userHook = config.stdenv.userHook or null;
 
@@ -398,19 +400,6 @@ let
           actualValue;
       outputs' = outputs ++ optional separateDebugInfo' "debug";
 
-      noNonNativeDeps =
-        (
-          depsBuildTarget
-          ++ depsBuildTargetPropagated
-          ++ depsHostHost
-          ++ depsHostHostPropagated
-          ++ buildInputs
-          ++ propagatedBuildInputs
-          ++ depsTargetTarget
-          ++ depsTargetTargetPropagated
-        ) == [ ];
-      dontAddHostSuffix = attrs ? outputHash && !noNonNativeDeps || !stdenvHasCC;
-
       concretizeFlagImplications =
         flag: impliesFlags: list:
         if elem flag list then (list ++ impliesFlags) else list;
@@ -539,7 +528,20 @@ let
               # suffix. But we have some weird ones with run-time deps that are
               # just used for their side-affects. Those might as well since the
               # hash can't be the same. See #32986.
-              hostSuffix = optionalString (!dontAddHostSuffix) stdenvHostSuffix;
+              hostSuffix = optionalString (
+                !(attrs ? outputHash)
+                ||
+                  (
+                    depsBuildTarget
+                    ++ depsBuildTargetPropagated
+                    ++ depsHostHost
+                    ++ depsHostHostPropagated
+                    ++ buildInputs
+                    ++ propagatedBuildInputs
+                    ++ depsTargetTarget
+                    ++ depsTargetTargetPropagated
+                  ) == [ ]
+              ) stdenvHostSuffix;
 
               # Disambiguate statically built packages. This was originally
               # introduce as a means to prevent nix-env to get confused between
