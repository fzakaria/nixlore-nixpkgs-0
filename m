From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] writeTextFile: rename checkPhase as derivationArgs.installCheckPhase
Date: Mon, 27 Apr 2026 15:43:34 +0000
Message-ID: <514080.patch.4f6251c868a3@nixpkgs.nixlore.dev>
In-Reply-To: <514080@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080/commits/4f6251c868a3e8b3b90217b65163413ee28b86ce
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trivial-build-helpers.chapter.md          | 28 ++++++++++++++
 .../trivial-builders/default.nix              | 37 ++++++++++++++++++-
 2 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index aa57779cb1b2..7c9e445d7f0a 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -333,6 +333,9 @@ Write a text file to the Nix store.
 
 : Commands to run after generating the file.
 
+  `checkPhase` is deprecated.
+  Use `installCheckPhase` or `preInstallCheck`/`postInstallCheck` in `derivationArgs` instead.
+
   Default: `""`
 
 `meta` (Attribute set, _optional_)
@@ -367,6 +370,31 @@ Write a text file to the Nix store.
 
   Default: `{}`
 
+  Additionally, the following attributes can be passed to `derivatoinArgs`:
+
+  `preInstall`, `postInstall` (String, _optional_)
+
+  : Commands to run before/after file generation.
+
+    `writeTextFile` places its file generation logic inside `installPhase`, surrounded by `runHook preInstall` and `runHook postInstall`.
+
+  : `installCheckPhase`
+
+    This is typically reserved for build helpers derived from `writeTextFile`.
+    Users can place additional checks inside `postInstallCheck` or `preInstallCheck`.
+
+    Default:
+    ```nix
+    ''
+      runHook preInstallCheck
+      runHook postInstallCheck
+    ''
+    ```
+
+  : `preInstallCheck`, `postInstallCheck`
+
+    Additional check commands to run at the beginning/end of `installCheckPhase`.
+
 The resulting store path will include some variation of the name, and it will be a file unless `destination` is used, in which case it will be a directory.
 
 ::: {.example #ex-writeTextFile}
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 3d94c3f248ea..66daf3c4db7c 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -111,14 +111,36 @@ rec {
         text,
         executable ? false,
         destination ? "",
-        checkPhase ? "",
         meta ? { },
         passthru ? { },
         allowSubstitutes ? false,
         preferLocalBuild ? true,
         derivationArgs ? { },
         pos ? builtins.unsafeGetAttrPos "name" args,
+
+        # Deprecated arguments
+        checkPhase ? "",
       }@args:
+      let
+        getDeprecatedPhase =
+          n: alt:
+          let
+            handle =
+              if lib.oldestSupportedReleaseIsAtLeast 2611 then
+                throw
+              else if lib.oldestSupportedReleaseIsAtLeast 2605 then
+                lib.warn
+              else
+                message: val: val;
+            pos = lib.unsafeGetAttrPos n finalAttrs;
+          in
+          lib.optionalString (finalAttrs ? ${n} && finalAttrs.${n} != "" && finalAttrs.${n} != null) (
+            handle ''
+              writeTextFile: ${name}: Deprecated ${n} found at ${pos.file}:${toString pos.line}
+                Use ${alt} instead.
+            '' finalAttrs.${n}
+          );
+      in
       {
         inherit
           pos
@@ -158,9 +180,20 @@ rec {
           runHook postInstall
         '';
 
+        doInstallCheck = derivationArgs.doInstallCheck or true;
+        installCheckPhase = ''
+          runHook preInstallCheck
+          ${lib.replaceStrings [ "runHook preCheck" "runHook postCheck" ] [ "" "" ] (
+            getDeprecatedPhase "checkPhase" "installCheckPhase"
+          )}
+          runHook postInstallCheck
+        '';
+        preInstallCheck = getDeprecatedPhase "preCheck" "preInstallCheck";
+        postInstallCheck = getDeprecatedPhase "postCheck" "postInstallCheck";
+
         buildCommand = ''
           runPhase installPhase
-          runPhase checkPhase
+          runPhase installCheckPhase
         '';
 
         meta =
