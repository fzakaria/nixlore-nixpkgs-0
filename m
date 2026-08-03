From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] makeSetupHook: support `__structuredAttrs`
Date: Mon, 03 Aug 2026 07:57:11 +0000
Message-ID: <548713.patch.f767b4276c52@nixpkgs.nixlore.dev>
In-Reply-To: <548713@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713/commits/f767b4276c52f982bcba93a13f2a345462a216af
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  4 +++
 .../trivial-builders/default.nix              | 34 +++++++++++--------
 2 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 33cdf427dd32..7b333053ea4c 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -136,6 +136,8 @@
   [pnpm `fetcherVersion` section](#javascript-pnpm-fetcherVersion) of the manual
   for details.
 
+- `pkgs.makeSetupHook` does no longer allow you to rely on substitutions outside those listed in the `substitutions` argument (see [](#sec-pkgs.makeSetupHook) for usage details).
+
 - `rebuilderd` has been updated to 0.27.0 introducing breaking changes. See upstream changelog for details: [0.26.0](https://github.com/kpcyrd/rebuilderd/releases/tag/v0.26.0), [0.27.0](https://github.com/kpcyrd/rebuilderd/releases/tag/v0.27.0)
 
 - Starting with v14, `flameshot` will primarily utilise xdg-desktop-portal calls for screenshotting. This will directly affect users on X11 window managers due to the lack of a compatible portal with Screenshot feature. See [upstream changelog](https://github.com/flameshot-org/flameshot/releases/tag/v14.0.0) or [NixOS Flameshot](https://wiki.nixos.org/wiki/Flameshot) wiki page for workarounds.
@@ -163,6 +165,8 @@
 
 - The fwts efi-runtime kernel module was removed.
 
+- `pkgs.makeSetupHook` now allows for hook derivations to be created with `__structuredAttrs` enabled. Note that this does not affect the consumers of the hook.
+
 - Emacs loads the `early-default` library after `early-init.el`.
   Users can add `early-init.el` via `emacs.pkgs.withPackages`
   by packaging `early-init.el` into a library named `early-default`.
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index b33f75e34676..626ded41b902 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -740,14 +740,11 @@ rec {
     script:
     runCommand name
       (
-        substitutions
+        (if __structuredAttrs then { inherit substitutions; } else substitutions)
         // {
           # Make the position of the derivation accurate.
           # Since not having `name` is deprecated, this should be fairly accurate.
           pos = lib.unsafeGetAttrPos "name" args;
-          # TODO(@Artturin:) substitutions should be inside the env attrset
-          # but users are likely passing non-substitution arguments through substitutions
-          # turn off __structuredAttrs to unbreak substituteAll
           inherit __structuredAttrs;
           pname = name;
           version = "26.05pre-git";
@@ -764,16 +761,25 @@ rec {
             );
         }
       )
-      (
-        ''
-          mkdir -p $out/nix-support
-          cp ${script} $out/nix-support/setup-hook
-          recordPropagatedDependencies
-        ''
-        + lib.optionalString (substitutions != { }) ''
-          substituteAll ${script} $out/nix-support/setup-hook
-        ''
-      );
+
+      ''
+        mkdir -p $out/nix-support
+        cp ${script} $out/nix-support/setup-hook
+        recordPropagatedDependencies
+
+        declare -a setupHookSubstArgs=(
+          --subst-var name
+          --subst-var pname
+          --subst-var version
+          --subst-var system
+        )
+        declare setupHookSubstKey
+        ${lib.optionalString (!__structuredAttrs) (lib.toShellVar "substitutions" substitutions)}
+        for setupHookSubstKey in "''${!substitutions[@]}"; do
+          setupHookSubstArgs+=(--subst-var-by "$setupHookSubstKey" "''${substitutions["$setupHookSubstKey"]}")
+        done
+        substitute ${script} $out/nix-support/setup-hook "''${setupHookSubstArgs[@]}"
+      '';
 
   # Docs in doc/build-helpers/trivial-build-helpers.chapter.md
   # See https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeClosure
