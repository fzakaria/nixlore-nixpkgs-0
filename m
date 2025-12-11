From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] overridePythonAttrs: take both checkPhase and installCheckPhase and pass the latter
Date: Thu, 11 Dec 2025 04:05:38 +0000
Message-ID: <469804.patch.9f064482cc82@nixpkgs.nixlore.dev>
In-Reply-To: <469804@nixpkgs.nixlore.dev>
References: <469804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469804/commits/9f064482cc8271f933b02ff73d64f2d907a00605
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/mk-python-derivation.nix           | 43 ++++------
 .../python/python-packages-base.nix           | 80 ++++++++++++++++++-
 2 files changed, 94 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 87f8052df712..56b8e54e30d1 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -107,7 +107,6 @@ let
     "checkInputs"
     "nativeCheckInputs"
     "doCheck"
-    "doInstallCheck"
     "pyproject"
     "format"
     "stdenv"
@@ -125,10 +124,10 @@ in
   # Run-time dependencies for the package
   buildInputs ? [ ],
 
-  # Dependencies needed for running the checkPhase.
-  # These are added to buildInputs when doCheck = true.
-  checkInputs ? [ ],
-  nativeCheckInputs ? [ ],
+  # Dependencies needed for running the installCheckPhase.
+  # These are added to buildInputs when doInstallCheck = true.
+  installCheckInputs ? [ ],
+  nativeInstallCheckInputs ? [ ],
 
   # propagate build dependencies so in case we have A -> B -> C,
   # C can import package A propagated by B
@@ -194,7 +193,7 @@ in
 
   meta ? { },
 
-  doCheck ? true,
+  doInstallCheck ? true,
 
   ...
 }@attrs:
@@ -360,7 +359,7 @@ let
         )
       ]
       ++ optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-        # This is a test, however, it should be ran independent of the checkPhase and checkInputs
+        # This is a test, however, it should be ran independent of the installCheckPhase and installCheckInputs
         pythonImportsCheckHook
       ]
       ++ optionals (python.pythonAtLeast "3.3") [
@@ -390,11 +389,11 @@ let
 
       LANG = "${if python.stdenv.hostPlatform.isDarwin then "en_US" else "C"}.UTF-8";
 
-      # Python packages don't have a checkPhase, only an installCheckPhase
+      # Python packages don't have a installCheckPhase, only an installCheckPhase
       doCheck = false;
-      doInstallCheck = attrs.doCheck or true;
-      nativeInstallCheckInputs = nativeCheckInputs ++ attrs.nativeInstallCheckInputs or [ ];
-      installCheckInputs = checkInputs ++ attrs.installCheckInputs or [ ];
+      inherit doInstallCheck;
+      inherit nativeInstallCheckInputs;
+      inherit installCheckInputs;
 
       inherit dontWrapPythonPrograms;
 
@@ -432,21 +431,13 @@ let
       }
       // meta;
     }
-    // optionalAttrs (attrs ? checkPhase) {
-      # If given use the specified checkPhase, otherwise use the setup hook.
-      # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
-      installCheckPhase =
-        lib.replaceStrings
-          [ "runHook preCheck\n" "runHook postCheck\n" ]
-          [ "runHook preInstallCheck\n" "runHook postInstallCheck\n" ]
-          attrs.checkPhase;
-    }
-    // optionalAttrs (attrs ? preCheck) {
-      preInstallCheck = attrs.preInstallCheck or attrs.preCheck;
-    }
-    // optionalAttrs (attrs ? postCheck) {
-      postInstallCheck = attrs.postInstallCheck or attrs.postCheck;
-    }
+    # If given use the specified installCheckPhase, otherwise use the setup hook.
+    # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
+    // getOptionalAttrs [
+      "installCheckPhase"
+      "preInstallCheck"
+      "postInstallCheck"
+    ] attrs
     //
       lib.mapAttrs
         (
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 97ec3f5076f2..757afdd4d4a9 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -5,6 +5,76 @@
   python,
 }:
 
+let
+  getOptionalAttrs =
+    names: attrs: lib.getAttrs (lib.intersectLists names (lib.attrNames attrs)) attrs;
+
+  getInstallCheckPhaseArgs =
+    args:
+    lib.mapAttrs'
+      (name: value: {
+        name = lib.replaceString "Check" "InstallCheck" name;
+        inherit value;
+      })
+      (
+        getOptionalAttrs [
+          "doCheck"
+          "preCheck"
+          "postCheck"
+        ] args
+      )
+    // getOptionalAttrs [
+      "doInstallCheck"
+      "preInstallCheck"
+      "postInstallCheck"
+    ] args
+    // {
+      nativeInstallCheckInputs = args.nativeCheckInputs or [ ] ++ args.nativeInstallCheckInputs or [ ];
+      installCheckInputs = args.checkInputs or [ ] ++ args.installCheckInputs or [ ];
+    }
+    // lib.optionalAttrs (args ? installCheckPhase || args ? checkPhase) {
+      installCheckPhase =
+        lib.replaceStrings
+          [ "runHook preCheck\n" "runHook postCheck\n" ]
+          [ "runHook preInstallCheck\n" "runHook postInstallCheck\n" ]
+          (args.installCheckPhase or args.checkPhase);
+    };
+
+  getCheckPhaseArgs =
+    args:
+    lib.mapAttrs'
+      (name: value: {
+        name = lib.replaceString "Install" "" name;
+        inherit value;
+      })
+      (
+        getOptionalAttrs [
+          "doInstallCheck"
+          "nativeInstallCheckInputs"
+          "preInstallCheck"
+          "postInstallCheck"
+        ] args
+      )
+    // lib.optionalAttrs (args ? installCheckInputs) {
+      checkInputs = args.installCheckInputs;
+    }
+    // lib.optionalAttrs (args ? installCheckPhase) {
+      checkPhase =
+        lib.replaceStrings
+          [ "runHook preInstallCheck\n" "runHook postInstallCheck\n" ]
+          [ "runHook preCheck\n" "runHook postCheck\n" ]
+          args.installCheckPhase;
+    };
+
+  getOutArgs =
+    args:
+    let
+      outArgsInstallCheck = getInstallCheckPhaseArgs args;
+      outArgsCheck = getCheckPhaseArgs outArgsInstallCheck;
+    in
+    removeAttrs args (lib.attrNames outArgsCheck) // outArgsInstallCheck;
+in
+
 self:
 
 let
@@ -22,15 +92,19 @@ let
     lib.mirrorFunctionArgs f (
       origArgs:
       let
-        result = f origArgs;
-        overrideWith = newArgs: origArgs // lib.toFunction newArgs origArgs;
+        installCheckPhaseArgsOrig = getInstallCheckPhaseArgs origArgs;
+        checkPhaseArgsOrig = getCheckPhaseArgs installCheckPhaseArgsOrig;
+        inArgs = origArgs // checkPhaseArgsOrig // installCheckPhaseArgsOrig;
+
+        result = f (getOutArgs origArgs);
+        overrideWith = newArgs: getOutArgs origArgs // getOutArgs (lib.toFunction newArgs inArgs);
       in
       if lib.isAttrs result then
         result
         // {
           overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
           overrideAttrs =
-            newArgs: makeOverridablePythonPackage (args: (f args).overrideAttrs newArgs) origArgs;
+            newArgs: makeOverridablePythonPackage (args: (f (getOutArgs args)).overrideAttrs newArgs) origArgs;
         }
       else
         result
