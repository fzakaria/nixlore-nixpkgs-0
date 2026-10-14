From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Wed, 14 Oct 2026 04:26:20 +0000
Message-ID: <570621.rc4266763250@nixpkgs.nixlore.dev>
In-Reply-To: <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev> <570621.patch.85831189d6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#discussion_r4266763250
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -18,25 +25,66 @@ let
> [...]
> +          else if origArgs' ? disabled then
> +            handleDisabledArg origArgs'
> +          else
> +            origArgs';
>          result = f origArgs;
>          overrideWith =
>            if lib.isFunction origArgs then
>              newArgs: lib.extends (lib.toExtension newArgs) origArgs

When I add chained-override tests:
```diff
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index 7df787a551e7..8fbffb925b13 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -650,6 +650,8 @@ let
           packageStubs = {
             unsupportedPython = package-stub-unsupportedPython;
             disabled = package-stub-disabled;
+            overriddenUnsupportedPython = package-stub-unsupportedPython.overridePythonAttrs (_: _: { });
+            overriddenDisabled = package-stub-disabled.overridePythonAttrs (_: _: { });
           };
           newArgsCandidates = rec {
             plainAttrs = {
@@ -676,6 +678,12 @@ let
             disabled-plainAttrs = true;
             disabled-plainFunction = true;
             disabled-extension = true;
+            overriddenUnsupportedPython-plainAttrs = true;
+            overriddenUnsupportedPython-plainFunction = true;
+            overriddenUnsupportedPython-extension = true;
+            overriddenDisabled-plainAttrs = true;
+            overriddenDisabled-plainFunction = true;
+            overriddenDisabled-extension = true;
           };
         };
```
I see:
```console
$ nix-build -A tests.overriding
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'test-overriding'
         whose name attribute is located at /home/matt/nixpkgs/pythonattrs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'test-overriding'
         at /home/matt/nixpkgs/pythonattrs/pkgs/test/overriding.nix:741:3:
          740|   testResults = lib.mapAttrs (testName: test: test.expr == test.expected) finalAttrs.passthru.tests;
          741|   buildCommand = ''
             |   ^
          742|     touch $out

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: python-package-stub: { disabled = false; } conflicts with the presence of meta.problems.unsupportedPython
```
Here `origArgs` is a fixpoint function (because an override was already applied earlier in the chain) we hit this branch and short-circuit all the `buildPythonPackage-internal-disabled` logic below. I suspect we'd run into this if the original call used a fixpoint-arg instead of plain attrs, too?

---

This is resolved by wrapping all handling within the extension fixpoint (manually instead of using `lib.extends`):
```diff
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 7300b5e13a2a..3dbad3f75b86 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -50,41 +50,17 @@ let
             origArgs';
         result = f origArgs;
         overrideWith =
-          if lib.isFunction origArgs then
-            newArgs: lib.extends (lib.toExtension newArgs) origArgs
+          newArgs:
+          # Manually implement lib.extends, to handle overlays that define the deprecated `disabled` attr
+          final:
+          let
+            prev = if lib.isFunction origArgs then origArgs final else origArgs;
+            update = if lib.isFunction newArgs then lib.toExtension newArgs final prev else newArgs;
+          in
+          if update ? disabled then
+            recursiveUpdate (prev // removeAttrs update boilerplateDisabledAttrNames) boilerplateProblems
           else
-            newArgs:
-            # Add the `buildPythonPackage-internal-disabled` problem whenever `disabled` appears in newArgs
-
-            # origAttrs is a plain set here.
-            # Only build a fixed-point when newArgs is an extension
-            # to reduce allocation/GC.
-            if !(lib.isFunction newArgs) then
-              if newArgs ? disabled then
-                recursiveUpdate (origArgs // removeAttrs newArgs boilerplateDisabledAttrNames) boilerplateProblems
-              else
-                origArgs // newArgs
-            else if !(lib.isFunction (newArgs origArgs)) then
-              let
-                fixedNewArgs = newArgs origArgs;
-              in
-              if fixedNewArgs ? disabled then
-                recursiveUpdate (
-                  origArgs // removeAttrs fixedNewArgs boilerplateDisabledAttrNames
-                ) boilerplateProblems
-              else
-                origArgs // fixedNewArgs
-            else
-              finalAttrs:
-              let
-                fixedNewArgs = newArgs finalAttrs origArgs;
-              in
-              if fixedNewArgs ? disabled then
-                recursiveUpdate (
-                  origArgs // removeAttrs fixedNewArgs boilerplateDisabledAttrNames
-                ) boilerplateProblems
-              else
-                origArgs // fixedNewArgs;
+            prev // update;
       in
       if lib.isAttrs result then
         result
```
This also ends up much simpler and shouldn't have _much_ performance impact IIUC.

(It'd also allow inlining some of those 'boilerplates' too, unless we need the wider binding for performance?)

Note

`if lib.isFunction newArgs then lib.toExtension newArgs final prev else newArgs;`

Is semantically the same as just:

`lib.toExtension newArgs final prev`

because `toExtension` does its own `isFunction` check internally.

I didn't benchmark, but I _assume_ we want to avoid the uneccessary wrap&apply in the newArgs-is-plan-attrs scenario, hence why I pulled out an explicit `isFunction` branch.
