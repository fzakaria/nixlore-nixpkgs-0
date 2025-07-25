From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] BREAKING: nixos: Avoid infinite recursion through environment variables
Date: Fri, 25 Jul 2025 13:24:15 +0000
Message-ID: <428328.patch.027e1595812a@nixpkgs.nixlore.dev>
In-Reply-To: <428328@nixpkgs.nixlore.dev>
References: <428328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428328/commits/027e1595812a146a84db11d147191a5f4c859bab
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`null` values will now occur in the environment variables, and they must
be filtered out by consumers of the value.

Why?
- Without this change, any self-references through these environment variables
  will produce infinite recursions. "Incomprehensible" ones when many steps
  are involved.
- Most code only *sets* environment variables and is not affected by this change.
---
 .../manual/release-notes/rl-2511.section.md   | 18 ++++++++++++++++++
 nixos/modules/config/console.nix              |  2 +-
 nixos/modules/config/shells-environment.nix   | 19 ++++++++++++++-----
 nixos/modules/config/system-environment.nix   |  5 ++++-
 .../gocd-agent/default.nix                    |  5 ++++-
 .../gocd-server/default.nix                   |  5 ++++-
 .../jenkins/default.nix                       |  5 ++++-
 .../services/development/jupyter/default.nix  |  4 +++-
 nixos/modules/services/misc/disnix.nix        |  4 ++--
 nixos/modules/services/x11/xserver.nix        |  2 +-
 nixos/modules/tasks/auto-upgrade.nix          |  4 +++-
 11 files changed, 58 insertions(+), 15 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 41f002bd7fb4..0f5921e84a50 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -80,6 +80,24 @@
 
 Core incompatibilities that may affect any user:
 
+- `null` values now occur in `environment.variables` and `environment.sessionVariables`. This trade-off was made in order to allow self-references in these options, avoiding infinite recursions. This trade-off is documented in [lazyAttrsOf](https://nixos.org/manual/nixos/unstable/#sec-option-types-composed) and [filterAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.attrsets.filterAttrs).
+
+  This change is associated with the error messages such as:
+  ```
+  … while evaluating definitions from `/path/to/some-configuration-aka-module.nix`:
+
+  error: cannot coerce null to a string: null
+  ```
+
+  <details><summary>Resolution</summary>
+
+  It can typically be resolved by handling / filtering the `null` values from the aforementioned options.
+  - Instead of `config.environment.variables ? FOO`, use `config.environment.variables.FOO or null != null`.
+  - Instead of `filterAttrs (n: v: n == "FOO") config.environment.variables`, use `filterAttrs (n: v: n == "FOO" && v != null) config.environment.variables` (in that order).
+  - Instead of `intersectAttrs { FOO = throw "unused"; } config.environment.variables`, use `filterAttrs (n: v: v != null) (intersectAttrs { FOO = null; } config.environment.variables)` (in that order).
+  - Same for `config.environment.sessionVariables`.
+
+  </details>
 
 - The Perl implementation of the `switch-to-configuration` program is removed. All switchable systems now use the Rust rewrite. Any prior usage of `system.switch.enableNg` must now be removed. If you have any outstanding issues with the new implementation, please open an issue on GitHub.
 
diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
index 7c126df4e878..7c30be27ded2 100644
--- a/nixos/modules/config/console.nix
+++ b/nixos/modules/config/console.nix
@@ -145,7 +145,7 @@ in
             '${pkgs.buildPackages.ckbcomp}/bin/ckbcomp' \
               ${
                 lib.optionalString (
-                  config.environment.sessionVariables ? XKB_CONFIG_ROOT
+                  config.environment.sessionVariables.XKB_CONFIG_ROOT or null != null
                 ) "-I${config.environment.sessionVariables.XKB_CONFIG_ROOT}"
               } \
               -model '${xkb.model}' -layout '${xkb.layout}' \
diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index a3ee4d6507f9..f8a6ddf8956a 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -9,6 +9,8 @@
 }:
 let
 
+  inherit (lib) filterAttrs;
+
   cfg = config.environment;
 
   exportedEnvVars =
@@ -27,7 +29,7 @@ let
 
       exportVariables = lib.mapAttrsToList (
         n: v: ''export ${n}="${lib.concatStringsSep ":" v}"''
-      ) allVariables;
+      ) (filterAttrs (k: v: v != null) allVariables);
     in
     lib.concatStringsSep "\n" exportVariables;
 in
@@ -55,7 +57,8 @@ in
       '';
       type =
         with lib.types;
-        attrsOf (
+        # *lazy*-AttrsOf to support self-references https://nixos.org/manual/nixos/unstable/#sec-option-types-composed
+        lazyAttrsOf (
           nullOr (oneOf [
             (listOf (oneOf [
               int
@@ -72,9 +75,15 @@ in
           toStr = v: if lib.isPath v then "${v}" else toString v;
         in
         attrs:
-        lib.mapAttrs (n: v: if lib.isList v then lib.concatMapStringsSep ":" toStr v else toStr v) (
-          lib.filterAttrs (n: v: v != null) attrs
-        );
+        lib.mapAttrs (
+          n: v:
+          if v == null then
+            null
+          else if lib.isList v then
+            lib.concatMapStringsSep ":" toStr v
+          else
+            toStr v
+        ) attrs;
     };
 
     environment.profiles = lib.mkOption {
diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
index aaf5e521350f..bcd84bef58e2 100644
--- a/nixos/modules/config/system-environment.nix
+++ b/nixos/modules/config/system-environment.nix
@@ -9,6 +9,8 @@
 }:
 let
 
+  inherit (lib) filterAttrs;
+
   cfg = config.environment;
 
 in
@@ -42,6 +44,7 @@ in
     };
 
     environment.profileRelativeSessionVariables = lib.mkOption {
+      # TODO: Use lazyAttrsOf and nullOr, like environment.variables
       type = lib.types.attrsOf (lib.types.listOf lib.types.str);
       example = {
         PATH = [ "/bin" ];
@@ -98,7 +101,7 @@ in
               # environment from a shell.
               { PATH = [ config.security.wrapperDir ]; }
 
-              (lib.mapAttrs (n: lib.toList) cfg.sessionVariables)
+              (lib.mapAttrs (n: lib.toList) (filterAttrs (k: v: v != null) cfg.sessionVariables))
               suffixedVariables
             ]
           )
diff --git a/nixos/modules/services/continuous-integration/gocd-agent/default.nix b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
index dd5014542507..d56d89780f4f 100644
--- a/nixos/modules/services/continuous-integration/gocd-agent/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-agent/default.nix
@@ -184,7 +184,10 @@ in
       environment =
         let
           selectedSessionVars = lib.filterAttrs (
-            n: v: builtins.elem n [ "NIX_PATH" ]
+            n: v:
+              builtins.elem n [ "NIX_PATH" ] &&
+                # v last; see filterAttrs docs
+                v != null
           ) config.environment.sessionVariables;
         in
         selectedSessionVars
diff --git a/nixos/modules/services/continuous-integration/gocd-server/default.nix b/nixos/modules/services/continuous-integration/gocd-server/default.nix
index 0c3091f85b49..22349c41e252 100644
--- a/nixos/modules/services/continuous-integration/gocd-server/default.nix
+++ b/nixos/modules/services/continuous-integration/gocd-server/default.nix
@@ -205,7 +205,10 @@ in
       environment =
         let
           selectedSessionVars = lib.filterAttrs (
-            n: v: builtins.elem n [ "NIX_PATH" ]
+            n: v:
+              builtins.elem n [ "NIX_PATH" ] &&
+                # v last; see filterAttrs docs
+                v != null
           ) config.environment.sessionVariables;
         in
         selectedSessionVars
diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index bcd96443a861..475deadf4a0d 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -202,7 +202,10 @@ in
       environment =
         let
           selectedSessionVars = lib.filterAttrs (
-            n: v: builtins.elem n [ "NIX_PATH" ]
+            n: v:
+              builtins.elem n [ "NIX_PATH" ] &&
+                # v last; see filterAttrs docs
+                v != null
           ) config.environment.sessionVariables;
         in
         selectedSessionVars
diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
index 4ed82b1e3d50..00b5db386b95 100644
--- a/nixos/modules/services/development/jupyter/default.nix
+++ b/nixos/modules/services/development/jupyter/default.nix
@@ -7,6 +7,8 @@
 }:
 let
 
+  inherit (lib) filterAttrs;
+
   cfg = config.services.jupyter;
 
   package = pkgs.python3.withPackages (
@@ -203,7 +205,7 @@ in
         environment = {
           JUPYTER_PATH = toString kernels;
         }
-        // cfg.extraEnvironmentVariables;
+        // filterAttrs (k: v: v != null) cfg.extraEnvironmentVariables;
 
         serviceConfig = {
           Restart = "always";
diff --git a/nixos/modules/services/misc/disnix.nix b/nixos/modules/services/misc/disnix.nix
index 18d1023902b5..8dd07782fcb0 100644
--- a/nixos/modules/services/misc/disnix.nix
+++ b/nixos/modules/services/misc/disnix.nix
@@ -97,10 +97,10 @@ in
         environment = {
           HOME = "/root";
         }
-        // (lib.optionalAttrs (config.environment.variables ? DYSNOMIA_CONTAINERS_PATH) {
+        // (lib.optionalAttrs (config.environment.variables.DYSNOMIA_CONTAINERS_PATH or null != null) {
           inherit (config.environment.variables) DYSNOMIA_CONTAINERS_PATH;
         })
-        // (lib.optionalAttrs (config.environment.variables ? DYSNOMIA_MODULES_PATH) {
+        // (lib.optionalAttrs (config.environment.variables.DYSNOMIA_MODULES_PATH or null != null) {
           inherit (config.environment.variables) DYSNOMIA_MODULES_PATH;
         });
 
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 8df96f40106d..cfebe1b74f49 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -915,7 +915,7 @@ in
         }
         ''
           ${optionalString (
-            config.environment.sessionVariables ? XKB_CONFIG_ROOT
+            config.environment.sessionVariables.XKB_CONFIG_ROOT or null != null
           ) "export XKB_CONFIG_ROOT=${config.environment.sessionVariables.XKB_CONFIG_ROOT}"}
           XKB_CONFIG_ROOT="$dir" xkbvalidate "$model" "$layout" "$variant" "$options"
           touch "$out"
diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 4effda9ef4cd..b760a971a554 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -223,8 +223,10 @@ in
 
       environment =
         config.nix.envVars
-        // {
+        // lib.optionalAttrs (config.environment.sessionVariables.NIX_PATH or null != null) {
           inherit (config.environment.sessionVariables) NIX_PATH;
+        }
+        // {
           HOME = "/root";
         }
         // config.networking.proxy.envVars;
