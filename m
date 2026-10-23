From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] pkgs.configFiles: keep the modules in the directory of the package
Date: Fri, 23 Oct 2026 14:13:20 +0000
Message-ID: <577887.patch.126525368651@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/1265253686513e34d9964706c181f8659db9b1f8
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The modules of a package are in `pkgs/by-name`, next to `package.nix`. Thus all files of a package are in one directory, and the package does not need the `path` argument of `callPackage`.

The sandbox that builds the option documentation does not have `pkgs/by-name`. The `configFilesPackages` list in `nixos/modules/misc/documentation.nix` names the package directories that the sandbox gets.

Remove the section of the Nixpkgs manual about `modules/generic/pkgs`, because no module uses that location.

Assisted-by: Claude:claude-opus-5-5
---
 doc/modules/generic.chapter.md                | 44 ------------
 doc/redirects.json                            |  9 ---
 .../pkgs/by-name/la/lact/config-files.nix     |  6 --
 .../pkgs/by-name/la/lact/config-module.nix    | 42 -----------
 .../pkgs/by-name/li/litellm/config-files.nix  |  6 --
 .../pkgs/by-name/li/litellm/config-module.nix | 72 -------------------
 nixos/modules/misc/documentation.nix          | 38 +++++++++-
 nixos/modules/services/hardware/lact.nix      |  2 +-
 nixos/modules/services/misc/litellm.nix       |  3 +-
 pkgs/by-name/la/lact/config-files.nix         |  6 ++
 pkgs/by-name/la/lact/config-module.nix        | 42 +++++++++++
 pkgs/by-name/la/lact/package.nix              | 11 +--
 pkgs/by-name/li/litellm/config-files.nix      |  6 ++
 pkgs/by-name/li/litellm/config-module.nix     | 72 +++++++++++++++++++
 pkgs/by-name/li/litellm/package.nix           | 12 +---
 pkgs/pkgs-lib/config-files.nix                | 37 +++++-----
 16 files changed, 184 insertions(+), 224 deletions(-)
 delete mode 100644 modules/generic/pkgs/by-name/la/lact/config-files.nix
 delete mode 100644 modules/generic/pkgs/by-name/la/lact/config-module.nix
 delete mode 100644 modules/generic/pkgs/by-name/li/litellm/config-files.nix
 delete mode 100644 modules/generic/pkgs/by-name/li/litellm/config-module.nix
 create mode 100644 pkgs/by-name/la/lact/config-files.nix
 create mode 100644 pkgs/by-name/la/lact/config-module.nix
 create mode 100644 pkgs/by-name/li/litellm/config-files.nix
 create mode 100644 pkgs/by-name/li/litellm/config-module.nix

diff --git a/doc/modules/generic.chapter.md b/doc/modules/generic.chapter.md
index 04e92918f803..2a14812160e0 100644
--- a/doc/modules/generic.chapter.md
+++ b/doc/modules/generic.chapter.md
@@ -13,48 +13,4 @@ list-id: configuration-variable-list
 source: ../options-modules-generic-meta-maintainers.json
 ```
 
-## Modules of a package {#modules-generic-pkgs}
-
-`modules/generic/pkgs/by-name/<shard>/<package>` has the generic modules of a package.
-Thus NixOS, modular services and systems outside of Nixpkgs can share them, and the sandbox that builds the NixOS manual contains them.
-
-A file in `pkgs/by-name` must not refer to a path outside of its package directory (`nixpkgs-vet` check NPV-123).
-Thus a package gets its modules from the `path` argument of `callPackage`:
-
-```nix
-path + "/modules/generic/pkgs/by-name/my/my-program"
-```
-
-### Configuration files {#modules-generic-pkgs-config-files}
-
-`config-files.nix` has the inputs of `pkgs.configFiles`, and refers to `config-module.nix`, which has the options of the program.
-`pkgs.configFiles` evaluates these modules. `portable.files` has the configuration files, and `portable.directory` is a directory that holds them.
-The package exposes the result as `passthru.configFiles`, and the file of the program as `passthru.configModule`.
-
-`config-module.nix` must work where no `pkgs` module argument exists, for example in a modular service.
-Thus it is a function that takes the packages that it needs and returns a module, as `service.nix` of a modular service is:
-
-```nix
-{ formats }:
-
-{ config, lib, ... }:
-let
-  format = formats.ini { };
-in
-{
-  # ...
-}
-```
-
-`config-files.nix` puts this file in `moduleFiles`, and `pkgs.configFiles` gets the arguments from `pkgs`.
-
-A NixOS module imports `config-files.nix` by path, not from the attribute of the package, because the sandbox that builds the option documentation has no packages.
-For example, `nixos/modules/services/hardware/lact.nix` imports `la/lact/config-files.nix`.
-See `pkgs.configFiles` in `pkgs/pkgs-lib/config-files.nix`.
-
-### `settings` {#modules-generic-pkgs-settings}
-
-As [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) specifies, an option named `settings` has the contents of a configuration file.
-For example, `services.lact.settings` has the contents of the configuration file of `lact`.
-
 [class]: https://nixos.org/manual/nixpkgs/unstable/#module-system-lib-evalModules-param-class
diff --git a/doc/redirects.json b/doc/redirects.json
index 3f3068e3c7b1..198b530e723a 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -269,15 +269,6 @@
   "modules-generic-meta-maintainers": [
     "index.html#modules-generic-meta-maintainers"
   ],
-  "modules-generic-pkgs": [
-    "index.html#modules-generic-pkgs"
-  ],
-  "modules-generic-pkgs-config-files": [
-    "index.html#modules-generic-pkgs-config-files"
-  ],
-  "modules-generic-pkgs-settings": [
-    "index.html#modules-generic-pkgs-settings"
-  ],
   "neovim": [
     "index.html#neovim"
   ],
diff --git a/modules/generic/pkgs/by-name/la/lact/config-files.nix b/modules/generic/pkgs/by-name/la/lact/config-files.nix
deleted file mode 100644
index 4eaf012d10f0..000000000000
--- a/modules/generic/pkgs/by-name/la/lact/config-files.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-# The inputs of `pkgs.configFiles`. `nixos/modules/services/hardware/lact.nix`
-# imports this file by path.
-{
-  name = "lact";
-  moduleFiles = [ ./config-module.nix ];
-}
diff --git a/modules/generic/pkgs/by-name/la/lact/config-module.nix b/modules/generic/pkgs/by-name/la/lact/config-module.nix
deleted file mode 100644
index aa58a71809b0..000000000000
--- a/modules/generic/pkgs/by-name/la/lact/config-module.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-# Configuration of LACT, as a module that maps the options to the files that
-# LACT reads. `pkgs.lact.configFiles` exposes it, so that a system that does not
-# use NixOS can also evaluate it. `pkgs.lact.configModule` exposes this file, to
-# use it in a different `pkgs.configFiles` call.
-# Non-module dependencies. `pkgs.configFiles` gives them.
-{ formats }:
-
-{
-  config,
-  lib,
-  ...
-}:
-let
-  format = formats.yaml { };
-in
-{
-  options.settings = lib.mkOption {
-    default = { };
-    type = lib.types.submodule {
-      freeformType = format.type;
-    };
-
-    description = ''
-      Settings for LACT.
-
-      The easiest method of acquiring the settings is to delete
-      {file}`/etc/lact/config.yaml`, enter your settings and look
-      at the file.
-
-      ::: {.note}
-      When `settings` is populated, the config file will be a symbolic link
-      and thus LACT daemon will not be able to modify it through the GUI.
-      :::
-    '';
-  };
-
-  config.portable.files."config.yaml" = {
-    enable = config.settings != { };
-    inherit format;
-    value = config.settings;
-  };
-}
diff --git a/modules/generic/pkgs/by-name/li/litellm/config-files.nix b/modules/generic/pkgs/by-name/li/litellm/config-files.nix
deleted file mode 100644
index e9e1f3c90dd2..000000000000
--- a/modules/generic/pkgs/by-name/li/litellm/config-files.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-# The inputs of `pkgs.configFiles`. `nixos/modules/services/misc/litellm.nix`
-# imports this file by path.
-{
-  name = "litellm";
-  moduleFiles = [ ./config-module.nix ];
-}
diff --git a/modules/generic/pkgs/by-name/li/litellm/config-module.nix b/modules/generic/pkgs/by-name/li/litellm/config-module.nix
deleted file mode 100644
index 8c23afd4a5cc..000000000000
--- a/modules/generic/pkgs/by-name/li/litellm/config-module.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-# Configuration of LiteLLM, as a module that maps the options to the file that
-# LiteLLM reads. `pkgs.litellm.configFiles` exposes it, so that a system that
-# does not use NixOS can also evaluate it. `pkgs.litellm.configModule` exposes
-# this file, to use it in a different `pkgs.configFiles` call.
-# Non-module dependencies. `pkgs.configFiles` gives them.
-{ formats }:
-
-{
-  config,
-  lib,
-  ...
-}:
-let
-  format = formats.yaml { };
-in
-{
-  options.settings = lib.mkOption {
-    type = lib.types.submodule {
-      freeformType = format.type;
-      options = {
-        model_list = lib.mkOption {
-          type = format.type;
-          description = ''
-            List of supported models on the server, with model-specific configs.
-          '';
-          default = [ ];
-        };
-        router_settings = lib.mkOption {
-          type = format.type;
-          description = ''
-            LiteLLM Router settings
-          '';
-          default = { };
-        };
-
-        litellm_settings = lib.mkOption {
-          type = format.type;
-          description = ''
-            LiteLLM Module settings
-          '';
-          default = { };
-        };
-
-        general_settings = lib.mkOption {
-          type = format.type;
-          description = ''
-            LiteLLM Server settings
-          '';
-          default = { };
-        };
-
-        environment_variables = lib.mkOption {
-          type = format.type;
-          description = ''
-            Environment variables to pass to the Lite
-          '';
-          default = { };
-        };
-      };
-    };
-    default = { };
-    description = ''
-      Configuration for LiteLLM.
-      See <https://docs.litellm.ai/docs/proxy/configs> for more.
-    '';
-  };
-
-  config.portable.files."config.yaml" = {
-    inherit format;
-    value = config.settings;
-  };
-}
diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index d0017d57e868..fb930accdbd1 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -115,14 +115,42 @@ let
           && (t == "directory" -> baseNameOf n != "tests")
           && (t == "file" -> hasSuffix ".nix" n)
         );
-        prefixRegex =
-          "^" + lib.strings.escapeRegex (toString pkgs.path) + "($|/(modules|nixos|lib)($|/.*))";
+        # Package directories, relative to `pkgs/by-name`, that hold modules
+        # of `pkgs.configFiles` that NixOS modules import by path. The
+        # sandbox gets only the directories that this list names, because a
+        # copy of all of `pkgs/by-name` costs too much evaluation time.
+        configFilesPackages = [
+          "la/lact"
+          "li/litellm"
+        ];
+        root = toString pkgs.path;
+        prefixRegex = "^" + lib.strings.escapeRegex root + "($|/(modules|nixos|lib)($|/.*))";
+        # Set lookups, and not a regex alternation, keep the cost for each
+        # entry constant when the list is long.
+        byNamePackages = lib.genAttrs configFilesPackages (_: null);
+        byNameShards = lib.genAttrs (map (p: lib.head (lib.splitString "/" p)) configFilesPackages) (
+          _: null
+        );
+        byNameRegex = "^" + lib.strings.escapeRegex root + "/pkgs(/by-name(/([^/]+)(/([^/]+)(/.*)?)?)?)?";
+        inByName =
+          n:
+          let
+            m = builtins.match byNameRegex n;
+            shard = lib.elemAt m 2;
+            package = lib.elemAt m 4;
+          in
+          configFilesPackages != [ ]
+          && m != null
+          && (
+            shard == null
+            || byNameShards ? ${shard} && (package == null || byNamePackages ? "${shard}/${package}")
+          );
         filteredModules = builtins.path {
           name = "source";
           inherit (pkgs) path;
           filter =
             n: t:
-            builtins.match prefixRegex n != null
+            (builtins.match prefixRegex n != null || inByName n)
             && cleanSourceFilter n t
             && (t == "directory" -> baseNameOf n != "tests")
             && (t == "file" -> hasSuffix ".nix" n);
@@ -173,6 +201,10 @@ let
                 'location. Remove the references to restricted arguments (eg by escaping' \
                 'their antiquotations or adding a `defaultText`) or disable the sandboxed' \
                 'build for the failing module by setting `meta.buildDocsInSandbox = false`.'
+              echo
+              echo 'If a module imports a file from `pkgs/by-name`, and the file is not' \
+                'found, add the directory of the package to `configFilesPackages` in' \
+                '`nixos/modules/misc/documentation.nix`.'
               echo -en "\e[0m"
               exit 1
             } >&2
diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
index 451db8e7aed0..5dd1047a0f28 100644
--- a/nixos/modules/services/hardware/lact.nix
+++ b/nixos/modules/services/hardware/lact.nix
@@ -22,7 +22,7 @@ in
     # The import by path does not evaluate the package, see `pkgs.configFiles`.
     type = lib.types.submoduleWith {
       modules = [
-        (pkgs.configFiles (import ../../../../modules/generic/pkgs/by-name/la/lact/config-files.nix)).module
+        (pkgs.configFiles (import ../../../../pkgs/by-name/la/lact/config-files.nix)).module
         {
           options = {
             enable = lib.mkEnableOption null // {
diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
index 12faf27c2e59..6a5196e5e67e 100644
--- a/nixos/modules/services/misc/litellm.nix
+++ b/nixos/modules/services/misc/litellm.nix
@@ -51,8 +51,7 @@ in
     # The import by path does not evaluate the package, see `pkgs.configFiles`.
     type = types.submoduleWith {
       modules = [
-        (pkgs.configFiles (import ../../../../modules/generic/pkgs/by-name/li/litellm/config-files.nix))
-        .module
+        (pkgs.configFiles (import ../../../../pkgs/by-name/li/litellm/config-files.nix)).module
         {
           options = {
             enable = lib.mkEnableOption "LiteLLM server";
diff --git a/pkgs/by-name/la/lact/config-files.nix b/pkgs/by-name/la/lact/config-files.nix
new file mode 100644
index 000000000000..4eaf012d10f0
--- /dev/null
+++ b/pkgs/by-name/la/lact/config-files.nix
@@ -0,0 +1,6 @@
+# The inputs of `pkgs.configFiles`. `nixos/modules/services/hardware/lact.nix`
+# imports this file by path.
+{
+  name = "lact";
+  moduleFiles = [ ./config-module.nix ];
+}
diff --git a/pkgs/by-name/la/lact/config-module.nix b/pkgs/by-name/la/lact/config-module.nix
new file mode 100644
index 000000000000..aa58a71809b0
--- /dev/null
+++ b/pkgs/by-name/la/lact/config-module.nix
@@ -0,0 +1,42 @@
+# Configuration of LACT, as a module that maps the options to the files that
+# LACT reads. `pkgs.lact.configFiles` exposes it, so that a system that does not
+# use NixOS can also evaluate it. `pkgs.lact.configModule` exposes this file, to
+# use it in a different `pkgs.configFiles` call.
+# Non-module dependencies. `pkgs.configFiles` gives them.
+{ formats }:
+
+{
+  config,
+  lib,
+  ...
+}:
+let
+  format = formats.yaml { };
+in
+{
+  options.settings = lib.mkOption {
+    default = { };
+    type = lib.types.submodule {
+      freeformType = format.type;
+    };
+
+    description = ''
+      Settings for LACT.
+
+      The easiest method of acquiring the settings is to delete
+      {file}`/etc/lact/config.yaml`, enter your settings and look
+      at the file.
+
+      ::: {.note}
+      When `settings` is populated, the config file will be a symbolic link
+      and thus LACT daemon will not be able to modify it through the GUI.
+      :::
+    '';
+  };
+
+  config.portable.files."config.yaml" = {
+    enable = config.settings != { };
+    inherit format;
+    value = config.settings;
+  };
+}
diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index daa74fb91da8..40657454b5f6 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -23,15 +23,8 @@
   fuse3,
   autoAddDriverRunpath,
   configFiles,
-  path,
 }:
 
-let
-  # In `modules`, not in this directory, so that the sandbox that builds the
-  # option documentation contains it. See "Modules of a package" in the Nixpkgs
-  # manual.
-  genericModules = path + "/modules/generic/pkgs/by-name/la/lact";
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lact";
   version = "0.10.1";
@@ -140,8 +133,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     }
   '';
 
-  passthru.configFiles = configFiles (import (genericModules + "/config-files.nix"));
-  passthru.configModule = genericModules + "/config-module.nix";
+  passthru.configFiles = configFiles (import ./config-files.nix);
+  passthru.configModule = ./config-module.nix;
   passthru.updateScript = nix-update-script { };
   passthru.tests = {
     inherit (nixosTests) lact;
diff --git a/pkgs/by-name/li/litellm/config-files.nix b/pkgs/by-name/li/litellm/config-files.nix
new file mode 100644
index 000000000000..e9e1f3c90dd2
--- /dev/null
+++ b/pkgs/by-name/li/litellm/config-files.nix
@@ -0,0 +1,6 @@
+# The inputs of `pkgs.configFiles`. `nixos/modules/services/misc/litellm.nix`
+# imports this file by path.
+{
+  name = "litellm";
+  moduleFiles = [ ./config-module.nix ];
+}
diff --git a/pkgs/by-name/li/litellm/config-module.nix b/pkgs/by-name/li/litellm/config-module.nix
new file mode 100644
index 000000000000..8c23afd4a5cc
--- /dev/null
+++ b/pkgs/by-name/li/litellm/config-module.nix
@@ -0,0 +1,72 @@
+# Configuration of LiteLLM, as a module that maps the options to the file that
+# LiteLLM reads. `pkgs.litellm.configFiles` exposes it, so that a system that
+# does not use NixOS can also evaluate it. `pkgs.litellm.configModule` exposes
+# this file, to use it in a different `pkgs.configFiles` call.
+# Non-module dependencies. `pkgs.configFiles` gives them.
+{ formats }:
+
+{
+  config,
+  lib,
+  ...
+}:
+let
+  format = formats.yaml { };
+in
+{
+  options.settings = lib.mkOption {
+    type = lib.types.submodule {
+      freeformType = format.type;
+      options = {
+        model_list = lib.mkOption {
+          type = format.type;
+          description = ''
+            List of supported models on the server, with model-specific configs.
+          '';
+          default = [ ];
+        };
+        router_settings = lib.mkOption {
+          type = format.type;
+          description = ''
+            LiteLLM Router settings
+          '';
+          default = { };
+        };
+
+        litellm_settings = lib.mkOption {
+          type = format.type;
+          description = ''
+            LiteLLM Module settings
+          '';
+          default = { };
+        };
+
+        general_settings = lib.mkOption {
+          type = format.type;
+          description = ''
+            LiteLLM Server settings
+          '';
+          default = { };
+        };
+
+        environment_variables = lib.mkOption {
+          type = format.type;
+          description = ''
+            Environment variables to pass to the Lite
+          '';
+          default = { };
+        };
+      };
+    };
+    default = { };
+    description = ''
+      Configuration for LiteLLM.
+      See <https://docs.litellm.ai/docs/proxy/configs> for more.
+    '';
+  };
+
+  config.portable.files."config.yaml" = {
+    inherit format;
+    value = config.settings;
+  };
+}
diff --git a/pkgs/by-name/li/litellm/package.nix b/pkgs/by-name/li/litellm/package.nix
index 6169406e93f0..24e29ccf720f 100644
--- a/pkgs/by-name/li/litellm/package.nix
+++ b/pkgs/by-name/li/litellm/package.nix
@@ -1,17 +1,9 @@
 {
   lib,
   configFiles,
-  path,
   python3Packages,
 }:
 
-let
-  # In `modules`, not in this directory, so that the sandbox that builds the
-  # option documentation contains it. See "Modules of a package" in the Nixpkgs
-  # manual.
-  genericModules = path + "/modules/generic/pkgs/by-name/li/litellm";
-in
-
 python3Packages.toPythonApplication (
   python3Packages.litellm.overridePythonAttrs (oldAttrs: {
     dependencies =
@@ -25,8 +17,8 @@ python3Packages.toPythonApplication (
       );
 
     passthru = (oldAttrs.passthru or { }) // {
-      configFiles = configFiles (import (genericModules + "/config-files.nix"));
-      configModule = genericModules + "/config-module.nix";
+      configFiles = configFiles (import ./config-files.nix);
+      configModule = ./config-module.nix;
     };
   })
 )
diff --git a/pkgs/pkgs-lib/config-files.nix b/pkgs/pkgs-lib/config-files.nix
index 4a31f86f0fab..4749b1e709e5 100644
--- a/pkgs/pkgs-lib/config-files.nix
+++ b/pkgs/pkgs-lib/config-files.nix
@@ -10,21 +10,21 @@
   together, and they do not depend on NixOS. This function puts that pair in a
   module that any system is able to evaluate.
 
-  Write the inputs of this function in a `config-files.nix` file in
-  `modules/generic/pkgs/by-name/<shard>/<package>`, and the modules in more
-  files next to it. The package gets this directory from the `path` argument of
-  `callPackage`, see "Modules of a package" in the Nixpkgs manual. The package
-  exposes the result as `passthru.configFiles`, and the file of the program as
-  `passthru.configModule`. A NixOS module imports `config-files.nix` by path,
-  puts `module` next to the options that only NixOS has, and does not repeat the
-  declarations. A system that is not NixOS calls `eval` and gets the same files.
+  Write the inputs of this function in a `config-files.nix` file in the
+  directory of the package, and the modules in more files next to it. The
+  package exposes the result as `passthru.configFiles`, and the file of the
+  program as `passthru.configModule`. A NixOS module imports `config-files.nix`
+  by path, puts `module` next to the options that only NixOS has, and does not
+  repeat the declarations. A system that is not NixOS calls `eval` and gets the
+  same files.
 
   The NixOS module does not use the attribute of the package, because NixOS
   evaluates the types of all options, also when the service is not enabled,
   and the sandbox that builds the option documentation has no packages. Thus
   an overlay that changes `passthru.configFiles` of the package does not
-  change the NixOS options. The sandbox has the files, because it has
-  `modules`.
+  change the NixOS options. The sandbox has the files only if
+  `configFilesPackages` in `nixos/modules/misc/documentation.nix` has the
+  directory of the package.
 
   The evaluation does not give a `pkgs` module argument, because a modular
   service must not get the complete package set from the modules that it
@@ -115,10 +115,10 @@
   :::{.example}
   ## `pkgs.configFiles` usage example
 
-  The inputs and the module are in `modules/generic/pkgs`:
+  The inputs and the module are in the directory of the package:
 
   ```nix
-  # modules/generic/pkgs/by-name/my/my-program/config-files.nix
+  # pkgs/by-name/my/my-program/config-files.nix
   {
     name = "my-program";
     moduleFiles = [ ./config-module.nix ];
@@ -126,7 +126,7 @@
   ```
 
   ```nix
-  # modules/generic/pkgs/by-name/my/my-program/config-module.nix
+  # pkgs/by-name/my/my-program/config-module.nix
   { formats }:
 
   { lib, config, ... }:
@@ -151,13 +151,10 @@
 
   ```nix
   # pkgs/by-name/my/my-program/package.nix
-  { configFiles, path, stdenv }:
-  let
-    modules = path + "/modules/generic/pkgs/by-name/my/my-program";
-  in
+  { configFiles, stdenv }:
   stdenv.mkDerivation {
-    passthru.configFiles = configFiles (import (modules + "/config-files.nix"));
-    passthru.configModule = modules + "/config-module.nix";
+    passthru.configFiles = configFiles (import ./config-files.nix);
+    passthru.configModule = ./config-module.nix;
   }
   ```
 
@@ -171,7 +168,7 @@
       description = "my-program, a program.";
       type = lib.types.submoduleWith {
         modules = [
-          (pkgs.configFiles (import ../../../../modules/generic/pkgs/by-name/my/my-program/config-files.nix)).module
+          (pkgs.configFiles (import ../../../../pkgs/by-name/my/my-program/config-files.nix)).module
           { options.enable = lib.mkEnableOption "my-program"; }
         ];
       };
