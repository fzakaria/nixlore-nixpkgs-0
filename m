From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/services: make the portable service module self-contained
Date: Sun, 05 Apr 2026 20:17:45 +0000
Message-ID: <507052.patch.aca42ac26a43@nixpkgs.nixlore.dev>
In-Reply-To: <507052@nixpkgs.nixlore.dev>
References: <507052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507052/commits/aca42ac26a43a165e7ad4f692a0ad128d678a564
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib/services/service.nix` reached outside of `lib/` for two class-agnostic
module fragments: `modules/generic/meta-maintainers.nix` and
`nixos/modules/misc/assertions.nix`. That prevents `lib/` from being used as a
standalone tree, which is exactly how `nixos/modules/misc/documentation.nix`
consumes it when building `lazy-options.json`.

Host both fragments in `lib/` and expose them as `lib.genericModules`, so that
consumers outside `lib/` reach them through the `lib` module argument instead of
a filesystem-relative import. The old locations become re-exports, keeping
`modules/generic/meta-maintainers.nix` importable as documented in
`modules/README.md` and `nixos/modules/misc/assertions.nix` usable from
`nixos/modules/module-list.nix`.

`lib` now shares the `filteredModules` tree in `documentation.nix`, so that
`declarations` pointing into it are stripped like the ones pointing into
`modules` and `nixos`, rather than leaving a disallowed store path reference in
`lazy-options.json`.

Assisted-by: Claude:claude-opus-5
---
 lib/default.nix                           |  6 +++
 lib/modules/generic/assertions.nix        | 39 +++++++++++++++
 lib/modules/generic/meta-maintainers.nix  | 59 +++++++++++++++++++++++
 lib/services/service.nix                  |  4 +-
 modules/generic/meta-maintainers.nix      | 58 ++--------------------
 modules/generic/meta-maintainers/test.nix |  2 +-
 nixos/modules/misc/assertions.nix         | 39 ++-------------
 nixos/modules/misc/documentation.nix      | 10 ++--
 8 files changed, 118 insertions(+), 99 deletions(-)
 create mode 100644 lib/modules/generic/assertions.nix
 create mode 100644 lib/modules/generic/meta-maintainers.nix

diff --git a/lib/default.nix b/lib/default.nix
index 751738a98965..b324c248def1 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -90,6 +90,12 @@ let
       # domain-specific
       fetchers = callLibs ./fetchers.nix;
 
+      # Modules that are not specific to a module class
+      genericModules = {
+        meta-maintainers = ./modules/generic/meta-maintainers.nix;
+        assertions = ./modules/generic/assertions.nix;
+      };
+
       # Eval-time filesystem handling
       path = callLibs ./path;
       filesystem = callLibs ./filesystem.nix;
diff --git a/lib/modules/generic/assertions.nix b/lib/modules/generic/assertions.nix
new file mode 100644
index 000000000000..2f455d51cbc1
--- /dev/null
+++ b/lib/modules/generic/assertions.nix
@@ -0,0 +1,39 @@
+{ lib, ... }:
+{
+  _class = null; # not specific to NixOS
+
+  options = {
+
+    assertions = lib.mkOption {
+      type = lib.types.listOf lib.types.unspecified;
+      internal = true;
+      default = [ ];
+      example = [
+        {
+          assertion = false;
+          message = "you can't enable this for that reason";
+        }
+      ];
+      description = ''
+        This option allows modules to express conditions that must
+        hold for the evaluation of the system configuration to
+        succeed, along with associated error messages for the user.
+      '';
+    };
+
+    warnings = lib.mkOption {
+      internal = true;
+      default = [ ];
+      type = lib.types.listOf lib.types.str;
+      example = [ "The `foo' service is deprecated and will go away soon!" ];
+      description = ''
+        This option allows modules to show warnings to users during
+        the evaluation of the system configuration.
+      '';
+    };
+
+  };
+  # impl of assertions is in
+  # - <nixpkgs/nixos/modules/system/activation/top-level.nix>
+  # - <nixpkgs/lib/services/lib.nix>
+}
diff --git a/lib/modules/generic/meta-maintainers.nix b/lib/modules/generic/meta-maintainers.nix
new file mode 100644
index 000000000000..4c8e0bf5fb5b
--- /dev/null
+++ b/lib/modules/generic/meta-maintainers.nix
@@ -0,0 +1,59 @@
+# Test:
+#   ../../../modules/generic/meta-maintainers/test.nix
+{ lib, ... }:
+let
+  inherit (lib)
+    mkOption
+    types
+    ;
+
+  # The resulting value of this type shows where all values were defined
+  sourceList = types.listOf types.raw // {
+    merge = loc: defs: lib.listToAttrs (lib.map ({ file, value }: lib.nameValuePair file value) defs);
+  };
+in
+{
+  _class = null; # not specific to NixOS
+  options = {
+    meta = {
+      maintainers = mkOption {
+        type =
+          let
+            allMaintainers = lib.attrValues lib.maintainers;
+          in
+          lib.types.addCheck sourceList (lib.all (v: lib.elem v allMaintainers))
+          // {
+            description = "list of lib.maintainers";
+          };
+        default = [ ];
+        example = lib.literalExpression "[ lib.maintainers.alice lib.maintainers.bob ]";
+        description = ''
+          List of maintainers of each module.
+          This option should be defined at most once per module.
+
+          The option value is not a list of maintainers, but an attribute set that maps module file names to lists of maintainers.
+        '';
+      };
+      teams = mkOption {
+        type =
+          let
+            allTeams = lib.attrValues lib.teams;
+          in
+          lib.types.addCheck sourceList (lib.all (v: lib.elem v allTeams))
+          // {
+            description = "list of lib.teams";
+          };
+        default = [ ];
+        example = lib.literalExpression "[ lib.teams.acme lib.teams.haskell ]";
+        description = ''
+          List of team maintainers of each module.
+          This option should be defined at most once per module.
+        '';
+      };
+    };
+  };
+  meta.maintainers = with lib.maintainers; [
+    pierron
+    roberth
+  ];
+}
diff --git a/lib/services/service.nix b/lib/services/service.nix
index 20d74e1793b2..b344075e4c33 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -42,8 +42,8 @@ in
   # https://nixos.org/manual/nixos/unstable/#modular-services
   _class = "service";
   imports = [
-    ../../modules/generic/meta-maintainers.nix
-    ../../nixos/modules/misc/assertions.nix
+    ../modules/generic/meta-maintainers.nix
+    ../modules/generic/assertions.nix
     (lib.modules.importApply ./config-data.nix { inherit pkgs; })
   ];
   options = {
diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
index ce37dae03db6..0c99929eea1a 100644
--- a/modules/generic/meta-maintainers.nix
+++ b/modules/generic/meta-maintainers.nix
@@ -1,59 +1,7 @@
 # Test:
 #   ./meta-maintainers/test.nix
-{ lib, ... }:
-let
-  inherit (lib)
-    mkOption
-    types
-    ;
-
-  # The resulting value of this type shows where all values were defined
-  sourceList = types.listOf types.raw // {
-    merge = loc: defs: lib.listToAttrs (lib.map ({ file, value }: lib.nameValuePair file value) defs);
-  };
-in
 {
-  _class = null; # not specific to NixOS
-  options = {
-    meta = {
-      maintainers = mkOption {
-        type =
-          let
-            allMaintainers = lib.attrValues lib.maintainers;
-          in
-          lib.types.addCheck sourceList (lib.all (v: lib.elem v allMaintainers))
-          // {
-            description = "list of lib.maintainers";
-          };
-        default = [ ];
-        example = lib.literalExpression "[ lib.maintainers.alice lib.maintainers.bob ]";
-        description = ''
-          List of maintainers of each module.
-          This option should be defined at most once per module.
-
-          The option value is not a list of maintainers, but an attribute set that maps module file names to lists of maintainers.
-        '';
-      };
-      teams = mkOption {
-        type =
-          let
-            allTeams = lib.attrValues lib.teams;
-          in
-          lib.types.addCheck sourceList (lib.all (v: lib.elem v allTeams))
-          // {
-            description = "list of lib.teams";
-          };
-        default = [ ];
-        example = lib.literalExpression "[ lib.teams.acme lib.teams.haskell ]";
-        description = ''
-          List of team maintainers of each module.
-          This option should be defined at most once per module.
-        '';
-      };
-    };
-  };
-  meta.maintainers = with lib.maintainers; [
-    pierron
-    roberth
-  ];
+  # Not `lib.genericModules.meta-maintainers`: the `lib` module argument may come
+  # from a different Nixpkgs version than this file.
+  imports = [ ../../lib/modules/generic/meta-maintainers.nix ];
 }
diff --git a/modules/generic/meta-maintainers/test.nix b/modules/generic/meta-maintainers/test.nix
index a9859a6ee2dc..aff61454f4c6 100644
--- a/modules/generic/meta-maintainers/test.nix
+++ b/modules/generic/meta-maintainers/test.nix
@@ -37,7 +37,7 @@ rec {
   test =
     assert
       example.config.meta.maintainers == {
-        ${toString ../meta-maintainers.nix} = [
+        ${toString ../../../lib/modules/generic/meta-maintainers.nix} = [
           lib.maintainers.pierron
           lib.maintainers.roberth
         ];
diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
index e3adc2dcac46..d009ed2520b9 100644
--- a/nixos/modules/misc/assertions.nix
+++ b/nixos/modules/misc/assertions.nix
@@ -1,38 +1,5 @@
-{ lib, ... }:
 {
-
-  options = {
-
-    assertions = lib.mkOption {
-      type = lib.types.listOf lib.types.unspecified;
-      internal = true;
-      default = [ ];
-      example = [
-        {
-          assertion = false;
-          message = "you can't enable this for that reason";
-        }
-      ];
-      description = ''
-        This option allows modules to express conditions that must
-        hold for the evaluation of the system configuration to
-        succeed, along with associated error messages for the user.
-      '';
-    };
-
-    warnings = lib.mkOption {
-      internal = true;
-      default = [ ];
-      type = lib.types.listOf lib.types.str;
-      example = [ "The `foo' service is deprecated and will go away soon!" ];
-      description = ''
-        This option allows modules to show warnings to users during
-        the evaluation of the system configuration.
-      '';
-    };
-
-  };
-  # impl of assertions is in
-  # - <nixpkgs/nixos/modules/system/activation/top-level.nix>
-  # - <nixpkgs/lib/services/lib.nix>
+  # Not `lib.genericModules.assertions`: the `lib` module argument may come from a
+  # different Nixpkgs version than this file.
+  imports = [ ../../../lib/modules/generic/assertions.nix ];
 }
diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index 3fd6e126cc1c..d0017d57e868 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -116,9 +116,7 @@ let
           && (t == "file" -> hasSuffix ".nix" n)
         );
         prefixRegex =
-          "^"
-          + lib.strings.escapeRegex (toString pkgs.path)
-          + "($|/(modules|nixos|lib/services)($|/.*)|/lib)";
+          "^" + lib.strings.escapeRegex (toString pkgs.path) + "($|/(modules|nixos|lib)($|/.*))";
         filteredModules = builtins.path {
           name = "source";
           inherit (pkgs) path;
@@ -132,7 +130,10 @@ let
       in
       pkgs.runCommand "lazy-options.json"
         rec {
-          libPath = filter (pkgs.path + "/lib");
+          # `lib` shares the `filteredModules` tree, so that `declarations` pointing
+          # into it are stripped by the `extraSources` of `../../doc/manual`, just
+          # like the ones pointing into `modules` and `nixos`.
+          libPath = filteredModules + "/lib";
           pkgsLibPath = filter (pkgs.path + "/pkgs/pkgs-lib");
           nixosPath = filteredModules + "/nixos";
           env.NIX_ABORT_ON_WARN = warningsAreErrors;
@@ -142,7 +143,6 @@ let
             + " ]";
           disallowedReferences = [
             filteredModules
-            libPath
             pkgsLibPath
           ];
           __structuredAttrs = true;
