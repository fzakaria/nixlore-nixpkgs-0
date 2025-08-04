From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_stdenv.mkDerivation:_support_`mainProgram`_as_a_top?= =?utf-8?q?=E2=80=90level_attribute?=
Date: Mon, 04 Aug 2025 02:43:06 +0000
Message-ID: <430810.patch.8e872ab26723@nixpkgs.nixlore.dev>
In-Reply-To: <430810@nixpkgs.nixlore.dev>
References: <430810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430810/commits/8e872ab267234b3cf5cb7819a2591ab249005085
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix                             |  6 +++---
 lib/tests/misc.nix                       | 10 ++++++++++
 pkgs/by-name/ve/versionCheckHook/hook.sh | 12 ++++++------
 pkgs/stdenv/generic/check-meta.nix       |  8 ++++++++
 pkgs/stdenv/generic/make-derivation.nix  |  9 +++------
 5 files changed, 30 insertions(+), 15 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index ee234d94489b..767ece262394 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -402,7 +402,7 @@ rec {
     licstr: default: lowercaseLicenses.${lib.toLower licstr} or default;
 
   /**
-    Get the path to the main program of a package based on meta.mainProgram
+    Get the path to the main program of a package based on `mainProgram`.
 
     # Inputs
 
@@ -432,12 +432,12 @@ rec {
   getExe =
     x:
     getExe' x (
-      x.meta.mainProgram or (
+      x.mainProgram or x.meta.mainProgram or (
         # This could be turned into an error when 23.05 is at end of life
         lib.warn
           "getExe: Package ${
             lib.strings.escapeNixIdentifier x.meta.name or x.pname or x.name
-          } does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo \"bar\"."
+          } does not have the mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo \"bar\"."
           lib.getName
           x
       )
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d9a72b29f2f4..7d90d439bdde 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -4082,6 +4082,16 @@ runTests {
   };
 
   testGetExeOutput = {
+    expr = getExe {
+      type = "derivation";
+      out = "somelonghash";
+      bin = "somelonghash";
+      mainProgram = "mainProgram";
+    };
+    expected = "somelonghash/bin/mainProgram";
+  };
+
+  testGetExeOutputMeta = {
     expr = getExe {
       type = "derivation";
       out = "somelonghash";
diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
index 4a977fe7a888..e77bc188accb 100644
--- a/pkgs/by-name/ve/versionCheckHook/hook.sh
+++ b/pkgs/by-name/ve/versionCheckHook/hook.sh
@@ -40,19 +40,19 @@ versionCheckHook(){
     local cmdProgram cmdArg echoPrefix
     if [[ ! -z "${versionCheckProgram-}" ]]; then
         cmdProgram="$versionCheckProgram"
-    elif [[ ! -z "${NIX_MAIN_PROGRAM-}" ]]; then
-        cmdProgram="${!outputBin}/bin/${NIX_MAIN_PROGRAM}"
+    elif [[ ! -z "${mainProgram-}" ]]; then
+        cmdProgram="${!outputBin}/bin/${mainProgram}"
     elif [[ ! -z "${pname-}" ]]; then
-        echo "versionCheckHook: Package \`${pname}\` does not have the \`meta.mainProgram\` attribute." \
+        echo "versionCheckHook: Package \`${pname}\` does not have the \`mainProgram\` attribute." \
             "We'll assume that the main program has the same name for now, but this behavior is deprecated," \
             "because it leads to surprising errors when the assumption does not hold." \
-            "If the package has a main program, please set \`meta.mainProgram\` in its definition to make this warning go away." \
+            "If the package has a main program, please set \`mainProgram\` in its definition to make this warning go away." \
             "Should the binary that outputs the intended version differ from \`meta.mainProgram\`, consider setting \`versionCheckProgram\` instead." >&2
         cmdProgram="${!outputBin}/bin/${pname}"
     else
-        echo "versionCheckHook: \$NIX_MAIN_PROGRAM, \$versionCheckProgram and \$pname are all empty, so" \
+        echo "versionCheckHook: \$mainProgram, \$versionCheckProgram and \$pname are all empty, so" \
             "we don't know how to run the versionCheckPhase." \
-            "To fix this, set one of \`meta.mainProgram\` or \`versionCheckProgram\`." >&2
+            "To fix this, set one of \`mainProgram\` or \`versionCheckProgram\`." >&2
         exit 2
     fi
 
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index b1433dac99b6..3d59ea812dc0 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -605,6 +605,14 @@ let
       ]
       ++ optional (hasOutput "man") "man";
     }
+    // optionalAttrs (attrs ? mainProgram) {
+      # This is used within derivations, but is also useful metadata
+      # for external consumers.
+      #
+      # TODO: Phase out setting this in `meta` (but still keep
+      # inheriting it here).
+      inherit (attrs) mainProgram;
+    }
     // (filterAttrs (_: v: v != null) {
       # CI scripts look at these to determine pings. Note that we should filter nulls out of this,
       # or nix-env complains: https://github.com/NixOS/nix/blob/2.18.8/src/nix-env/nix-env.cc#L963
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index f453e61510c3..93bbbf4f7d5d 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -747,9 +747,6 @@ let
       );
 
     let
-      mainProgram = meta.mainProgram or null;
-      env' = env // lib.optionalAttrs (mainProgram != null) { NIX_MAIN_PROGRAM = mainProgram; };
-
       derivationArg = makeDerivationArgument (
         removeAttrs attrs ([
           "meta"
@@ -776,11 +773,11 @@ let
 
       checkedEnv =
         let
-          overlappingNames = attrNames (builtins.intersectAttrs env' derivationArg);
+          overlappingNames = attrNames (builtins.intersectAttrs env derivationArg);
           prettyPrint = lib.generators.toPretty { };
           makeError =
             name:
-            "  - ${name}: in `env`: ${prettyPrint env'.${name}}; in derivation arguments: ${
+            "  - ${name}: in `env`: ${prettyPrint env.${name}}; in derivation arguments: ${
                 prettyPrint derivationArg.${name}
               }";
           errors = lib.concatMapStringsSep "\n" makeError overlappingNames;
@@ -794,7 +791,7 @@ let
           assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             "The `env` attribute set can only contain derivation, string, boolean or integer attributes. The `${n}` attribute is of type ${builtins.typeOf v}.";
           v
-        ) env';
+        ) env;
 
       # Fixed-output derivations may not reference other paths, which means that
       # for a fixed-output derivation, the corresponding inputDerivation should
