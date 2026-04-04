From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/services: move portable service infrastructure out of nixos/
Date: Sat, 04 Apr 2026 06:48:19 +0000
Message-ID: <506519.patch.a338deb8a1d1@nixpkgs.nixlore.dev>
In-Reply-To: <506519@nixpkgs.nixlore.dev>
References: <506519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506519/commits/a338deb8a1d11ead60c3d20b03f466b745514c38
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the portable modular service base from
nixos/modules/system/service/portable/ to lib/services/, making it
importable by any module system (home-manager, nix-darwin) without
reaching into the nixos/ tree.

Moved files: service.nix, lib.nix, config-data.nix, config-data-item.nix,
test.nix. All external references updated (systemd/system.nix,
doc/manual/default.nix, assertions.nix, README.md).

No functional changes - only import paths differ.
---
 lib/services/config-data-item.nix             |  65 ++++++
 lib/services/config-data.nix                  |  47 +++++
 lib/services/lib.nix                          |  77 +++++++
 lib/services/service.nix                      |  54 +++++
 lib/services/test.nix                         | 190 ++++++++++++++++++
 nixos/doc/manual/default.nix                  |   2 +-
 nixos/modules/misc/assertions.nix             |   2 +-
 nixos/modules/system/service/README.md        |   6 +-
 .../service/portable/config-data-item.nix     |  65 ------
 .../system/service/portable/config-data.nix   |  47 -----
 nixos/modules/system/service/portable/lib.nix |  77 -------
 .../system/service/portable/service.nix       |  54 -----
 .../modules/system/service/portable/test.nix  | 190 ------------------
 .../modules/system/service/systemd/system.nix |   2 +-
 14 files changed, 439 insertions(+), 439 deletions(-)
 create mode 100644 lib/services/config-data-item.nix
 create mode 100644 lib/services/config-data.nix
 create mode 100644 lib/services/lib.nix
 create mode 100644 lib/services/service.nix
 create mode 100644 lib/services/test.nix
 delete mode 100644 nixos/modules/system/service/portable/config-data-item.nix
 delete mode 100644 nixos/modules/system/service/portable/config-data.nix
 delete mode 100644 nixos/modules/system/service/portable/lib.nix
 delete mode 100644 nixos/modules/system/service/portable/service.nix
 delete mode 100644 nixos/modules/system/service/portable/test.nix

diff --git a/lib/services/config-data-item.nix b/lib/services/config-data-item.nix
new file mode 100644
index 000000000000..44671b704d8d
--- /dev/null
+++ b/lib/services/config-data-item.nix
@@ -0,0 +1,65 @@
+# Tests in: ../../nixos/tests/modular-service-etc/test.nix
+# This file is a function that returns a module.
+pkgs:
+{
+  lib,
+  name,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options = {
+    enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether this configuration file should be generated.
+        This option allows specific configuration files to be disabled.
+      '';
+    };
+
+    name = mkOption {
+      type = types.str;
+      description = ''
+        Name of the configuration file (relative to the service's configuration directory). Defaults to the attribute name.
+      '';
+    };
+
+    path = mkOption {
+      type = types.str;
+      readOnly = true;
+      description = ''
+        The actual path where this configuration file will be available.
+        This is determined by the service manager implementation.
+
+        On NixOS it is an absolute path.
+        Other service managers may provide a relative path, in order to be unprivileged and/or relocatable.
+      '';
+    };
+
+    text = mkOption {
+      default = null;
+      type = types.nullOr types.lines;
+      description = "Text content of the configuration file.";
+    };
+
+    source = mkOption {
+      type = types.path;
+      description = "Path of the source file.";
+    };
+  };
+
+  config = {
+    name = lib.mkDefault name;
+    source = lib.mkIf (config.text != null) (
+      let
+        name' = "service-configdata-" + lib.replaceStrings [ "/" ] [ "-" ] name;
+      in
+      lib.mkDerivedConfig options.text (pkgs.writeText name')
+    );
+  };
+}
diff --git a/lib/services/config-data.nix b/lib/services/config-data.nix
new file mode 100644
index 000000000000..953574b8a04d
--- /dev/null
+++ b/lib/services/config-data.nix
@@ -0,0 +1,47 @@
+# Tests in: ../../nixos/tests/modular-service-etc/test.nix
+
+# Non-modular context provided by the modular services integration.
+{ pkgs }:
+
+# Configuration data support for portable services
+# This module provides configData for services, enabling configuration reloading
+# without terminating and restarting the service process.
+{
+  lib,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  inherit (lib.modules) importApply;
+in
+{
+  options = {
+    configData = mkOption {
+      default = { };
+      example = lib.literalExpression ''
+        {
+          "server.conf" = {
+            text = '''
+              port = 8080
+              workers = 4
+            ''';
+          };
+          "ssl/cert.pem" = {
+            source = ./cert.pem;
+          };
+        }
+      '';
+      description = ''
+        Configuration data files for the service
+
+        These files are made available to the service and can be updated without restarting the service process, enabling configuration reloading.
+        The service manager implementation determines how these files are exposed to the service (e.g., via a specific directory path).
+        This path is available in the `path` sub-option for each `configData.<name>` entry.
+
+        This is particularly useful for services that support configuration reloading via signals (e.g., SIGHUP) or which pick up changes automatically, so that no downtime is required in order to reload the service.
+      '';
+
+      type = types.lazyAttrsOf (types.submodule (importApply ./config-data-item.nix pkgs));
+    };
+  };
+}
diff --git a/lib/services/lib.nix b/lib/services/lib.nix
new file mode 100644
index 000000000000..88db80f91494
--- /dev/null
+++ b/lib/services/lib.nix
@@ -0,0 +1,77 @@
+{ lib, ... }:
+let
+  inherit (lib)
+    concatLists
+    mapAttrsToList
+    showOption
+    types
+    ;
+in
+rec {
+  flattenMapServicesConfigToList =
+    f: loc: config:
+    f loc config
+    ++ concatLists (
+      mapAttrsToList (
+        k: v:
+        flattenMapServicesConfigToList f (
+          loc
+          ++ [
+            "services"
+            k
+          ]
+        ) v
+      ) config.services
+    );
+
+  getWarnings = flattenMapServicesConfigToList (
+    loc: config: map (msg: "in ${showOption loc}: ${msg}") config.warnings
+  );
+
+  getAssertions = flattenMapServicesConfigToList (
+    loc: config:
+    map (ass: {
+      message = "in ${showOption loc}: ${ass.message}";
+      assertion = ass.assertion;
+    }) config.assertions
+  );
+
+  /**
+    This is the entrypoint for the portable part of modular services.
+
+    It provides the various options that are consumed by service manager implementations.
+
+    # Inputs
+
+    `serviceManagerPkgs`: A Nixpkgs instance which will be used for built-in logic such as converting `configData.<path>.text` to a store path.
+
+    `extraRootModules`: Modules to be loaded into the "root" service submodule, but not into its sub-`services`. That's the modules' own responsibility.
+
+    `extraRootSpecialArgs`: Fixed module arguments that are provided in a similar manner to `extraRootModules`.
+
+    # Output
+
+    An attribute set.
+
+    `serviceSubmodule`: a Module System option type which is a `submodule` with the portable modules and this function's inputs loaded into it.
+  */
+  configure =
+    {
+      serviceManagerPkgs,
+      extraRootModules ? [ ],
+      extraRootSpecialArgs ? { },
+    }:
+    let
+      modules = [
+        (lib.modules.importApply ./service.nix { pkgs = serviceManagerPkgs; })
+      ];
+      serviceSubmodule = types.submoduleWith {
+        class = "service";
+        modules = modules ++ extraRootModules;
+        specialArgs = extraRootSpecialArgs;
+      };
+    in
+    {
+      inherit serviceSubmodule;
+    };
+}
diff --git a/lib/services/service.nix b/lib/services/service.nix
new file mode 100644
index 000000000000..1bcf0845f0d7
--- /dev/null
+++ b/lib/services/service.nix
@@ -0,0 +1,54 @@
+# Non-module arguments
+# These are separate from the module arguments to avoid implicit dependencies.
+# This makes service modules self-contains, allowing mixing of Nixpkgs versions.
+{ pkgs }:
+
+# The module
+{
+  lib,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+  pathOrStr = types.coercedTo types.path (x: "${x}") types.str;
+in
+{
+  # https://nixos.org/manual/nixos/unstable/#modular-services
+  _class = "service";
+  imports = [
+    ../../modules/generic/meta-maintainers.nix
+    ../../nixos/modules/misc/assertions.nix
+    (lib.modules.importApply ./config-data.nix { inherit pkgs; })
+  ];
+  options = {
+    services = mkOption {
+      type = types.attrsOf (
+        types.submoduleWith {
+          modules = [
+            (lib.modules.importApply ./service.nix { inherit pkgs; })
+          ];
+        }
+      );
+      description = ''
+        A collection of [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured in one go.
+
+        You could consider the sub-service relationship to be an ownership relation.
+        It **does not** automatically create any other relationship between services (e.g. systemd slices), unless perhaps such a behavior is explicitly defined and enabled in another option.
+      '';
+      default = { };
+      visible = "shallow";
+    };
+    process = {
+      argv = lib.mkOption {
+        type = types.listOf pathOrStr;
+        example = lib.literalExpression ''[ (lib.getExe config.package) "--nobackground" ]'';
+        description = ''
+          Command filename and arguments for starting this service.
+          This is a raw command-line that should not contain any shell escaping.
+          If expansion of environmental variables is required then use
+          a shell script or `importas` from `pkgs.execline`.
+        '';
+      };
+    };
+  };
+}
diff --git a/lib/services/test.nix b/lib/services/test.nix
new file mode 100644
index 000000000000..65d05ceb39e9
--- /dev/null
+++ b/lib/services/test.nix
@@ -0,0 +1,190 @@
+# Run:
+#   nix-instantiate --eval lib/services/test.nix
+let
+  lib = import ../.;
+
+  inherit (lib) mkOption types;
+
+  portable-lib = import ./lib.nix { inherit lib; };
+
+  configured = portable-lib.configure {
+    serviceManagerPkgs = throw "do not use pkgs in this test";
+    extraRootModules = [ ];
+    extraRootSpecialArgs = { };
+  };
+
+  dummyPkg =
+    name:
+    derivation {
+      system = "dummy";
+      name = name;
+      builder = "/bin/false";
+    };
+
+  exampleConfig = {
+    services = {
+      service1 = {
+        process = {
+          argv = [
+            "/usr/bin/echo" # *giggles*
+            "hello"
+          ];
+        };
+        assertions = [
+          {
+            assertion = false;
+            message = "you can't enable this for that reason";
+          }
+        ];
+        warnings = [
+          "The `foo' service is deprecated and will go away soon!"
+        ];
+      };
+      service2 = {
+        process = {
+          # No meta.mainProgram, because it's supposedly an executable script _file_,
+          # not a directory with a bin directory containing the main program.
+          argv = [
+            (dummyPkg "cowsay.sh")
+            "world"
+          ];
+        };
+      };
+      service3 = {
+        process = {
+          argv = [ "/bin/false" ];
+        };
+        services.exclacow = {
+          process = {
+            argv = [
+              (lib.getExe (
+                dummyPkg "cowsay-ng"
+                // {
+                  meta.mainProgram = "cowsay";
+                }
+              ))
+              "!"
+            ];
+          };
+          assertions = [
+            {
+              assertion = false;
+              message = "you can't enable this for such reason";
+            }
+          ];
+          warnings = [
+            "The `bar' service is deprecated and will go away soon!"
+          ];
+        };
+      };
+    };
+  };
+
+  exampleEval = lib.evalModules {
+    modules = [
+      {
+        options.services = mkOption {
+          type = types.attrsOf configured.serviceSubmodule;
+        };
+      }
+      exampleConfig
+    ];
+  };
+
+  filterEval =
+    config:
+    lib.optionalAttrs (config ? process) {
+      inherit (config) assertions warnings process;
+    }
+    // {
+      services = lib.mapAttrs (k: filterEval) config.services;
+    };
+
+  test =
+    assert
+      filterEval exampleEval.config == {
+        services = {
+          service1 = {
+            process = {
+              argv = [
+                "/usr/bin/echo"
+                "hello"
+              ];
+            };
+            services = { };
+            assertions = [
+              {
+                assertion = false;
+                message = "you can't enable this for that reason";
+              }
+            ];
+            warnings = [
+              "The `foo' service is deprecated and will go away soon!"
+            ];
+          };
+          service2 = {
+            process = {
+              argv = [
+                "${dummyPkg "cowsay.sh"}"
+                "world"
+              ];
+            };
+            services = { };
+            assertions = [ ];
+            warnings = [ ];
+          };
+          service3 = {
+            process = {
+              argv = [ "/bin/false" ];
+            };
+            services.exclacow = {
+              process = {
+                argv = [
+                  "${dummyPkg "cowsay-ng"}/bin/cowsay"
+                  "!"
+                ];
+              };
+              services = { };
+              assertions = [
+                {
+                  assertion = false;
+                  message = "you can't enable this for such reason";
+                }
+              ];
+              warnings = [ "The `bar' service is deprecated and will go away soon!" ];
+            };
+            assertions = [ ];
+            warnings = [ ];
+          };
+        };
+      };
+
+    assert
+      portable-lib.getWarnings [ "service1" ] exampleEval.config.services.service1 == [
+        "in service1: The `foo' service is deprecated and will go away soon!"
+      ];
+
+    assert
+      portable-lib.getAssertions [ "service1" ] exampleEval.config.services.service1 == [
+        {
+          message = "in service1: you can't enable this for that reason";
+          assertion = false;
+        }
+      ];
+
+    assert
+      portable-lib.getWarnings [ "service3" ] exampleEval.config.services.service3 == [
+        "in service3.services.exclacow: The `bar' service is deprecated and will go away soon!"
+      ];
+    assert
+      portable-lib.getAssertions [ "service3" ] exampleEval.config.services.service3 == [
+        {
+          message = "in service3.services.exclacow: you can't enable this for such reason";
+          assertion = false;
+        }
+      ];
+
+    "ok";
+
+in
+test
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index bdede559d1df..137010637f09 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -134,7 +134,7 @@ let
     inherit
       (evalModules {
         modules = [
-          (modules.importApply ../../modules/system/service/portable/service.nix {
+          (modules.importApply ../../../lib/services/service.nix {
             pkgs = throw "nixos docs / portableServiceOptions: Do not reference pkgs in docs";
           })
         ];
diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
index ae8fa710b2b8..e3adc2dcac46 100644
--- a/nixos/modules/misc/assertions.nix
+++ b/nixos/modules/misc/assertions.nix
@@ -34,5 +34,5 @@
   };
   # impl of assertions is in
   # - <nixpkgs/nixos/modules/system/activation/top-level.nix>
-  # - <nixpkgs/nixos/modules/system/service/portable/lib.nix>
+  # - <nixpkgs/lib/services/lib.nix>
 }
diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index 70c08e706577..d2124cbb1ec6 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -43,7 +43,7 @@ Many services implement automatic reloading or reloading on e.g. `SIGUSR1`, but
 
 ### Service Manager Integration
 
-- **Portable base**: The `configData` interface is declared in `portable/config-data.nix`, making it available to all service manager implementations.
+- **Portable base**: The `configData` interface is declared in `lib/services/config-data.nix`, making it available to all service manager implementations.
 
 - **Systemd integration**: The systemd implementation (`systemd/system.nix`) maps `configData` entries to `environment.etc` entries under `/etc/system-services/`.
 
@@ -66,11 +66,11 @@ The modular service infrastructure avoids exposing `pkgs` as a module argument t
 
 ### Implementation
 
-- **Portable layer**: Service modules in `portable/` do not receive `pkgs` as a module argument. Any required derivations must be provided by the caller.
+- **Portable layer**: Service modules in `lib/services/` do not receive `pkgs` as a module argument. Any required derivations must be provided by the caller.
 
 - **Systemd integration**: The `systemd/system.nix` module imports `config-data.nix` as a function, providing `pkgs` in lexical closure:
   ```nix
-  (import ../portable/config-data.nix { inherit pkgs; })
+  (import lib/services/config-data.nix { inherit pkgs; })
   ```
 
 - **Service modules**:
diff --git a/nixos/modules/system/service/portable/config-data-item.nix b/nixos/modules/system/service/portable/config-data-item.nix
deleted file mode 100644
index 90fae10068e7..000000000000
--- a/nixos/modules/system/service/portable/config-data-item.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-# Tests in: ../../../../tests/modular-service-etc/test.nix
-# This file is a function that returns a module.
-pkgs:
-{
-  lib,
-  name,
-  config,
-  options,
-  ...
-}:
-let
-  inherit (lib) mkOption types;
-in
-{
-  options = {
-    enable = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether this configuration file should be generated.
-        This option allows specific configuration files to be disabled.
-      '';
-    };
-
-    name = mkOption {
-      type = types.str;
-      description = ''
-        Name of the configuration file (relative to the service's configuration directory). Defaults to the attribute name.
-      '';
-    };
-
-    path = mkOption {
-      type = types.str;
-      readOnly = true;
-      description = ''
-        The actual path where this configuration file will be available.
-        This is determined by the service manager implementation.
-
-        On NixOS it is an absolute path.
-        Other service managers may provide a relative path, in order to be unprivileged and/or relocatable.
-      '';
-    };
-
-    text = mkOption {
-      default = null;
-      type = types.nullOr types.lines;
-      description = "Text content of the configuration file.";
-    };
-
-    source = mkOption {
-      type = types.path;
-      description = "Path of the source file.";
-    };
-  };
-
-  config = {
-    name = lib.mkDefault name;
-    source = lib.mkIf (config.text != null) (
-      let
-        name' = "service-configdata-" + lib.replaceStrings [ "/" ] [ "-" ] name;
-      in
-      lib.mkDerivedConfig options.text (pkgs.writeText name')
-    );
-  };
-}
diff --git a/nixos/modules/system/service/portable/config-data.nix b/nixos/modules/system/service/portable/config-data.nix
deleted file mode 100644
index 63f570140b55..000000000000
--- a/nixos/modules/system/service/portable/config-data.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-# Tests in: ../../../../tests/modular-service-etc/test.nix
-
-# Non-modular context provided by the modular services integration.
-{ pkgs }:
-
-# Configuration data support for portable services
-# This module provides configData for services, enabling configuration reloading
-# without terminating and restarting the service process.
-{
-  lib,
-  ...
-}:
-let
-  inherit (lib) mkOption types;
-  inherit (lib.modules) importApply;
-in
-{
-  options = {
-    configData = mkOption {
-      default = { };
-      example = lib.literalExpression ''
-        {
-          "server.conf" = {
-            text = '''
-              port = 8080
-              workers = 4
-            ''';
-          };
-          "ssl/cert.pem" = {
-            source = ./cert.pem;
-          };
-        }
-      '';
-      description = ''
-        Configuration data files for the service
-
-        These files are made available to the service and can be updated without restarting the service process, enabling configuration reloading.
-        The service manager implementation determines how these files are exposed to the service (e.g., via a specific directory path).
-        This path is available in the `path` sub-option for each `configData.<name>` entry.
-
-        This is particularly useful for services that support configuration reloading via signals (e.g., SIGHUP) or which pick up changes automatically, so that no downtime is required in order to reload the service.
-      '';
-
-      type = types.lazyAttrsOf (types.submodule (importApply ./config-data-item.nix pkgs));
-    };
-  };
-}
diff --git a/nixos/modules/system/service/portable/lib.nix b/nixos/modules/system/service/portable/lib.nix
deleted file mode 100644
index 88db80f91494..000000000000
--- a/nixos/modules/system/service/portable/lib.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib, ... }:
-let
-  inherit (lib)
-    concatLists
-    mapAttrsToList
-    showOption
-    types
-    ;
-in
-rec {
-  flattenMapServicesConfigToList =
-    f: loc: config:
-    f loc config
-    ++ concatLists (
-      mapAttrsToList (
-        k: v:
-        flattenMapServicesConfigToList f (
-          loc
-          ++ [
-            "services"
-            k
-          ]
-        ) v
-      ) config.services
-    );
-
-  getWarnings = flattenMapServicesConfigToList (
-    loc: config: map (msg: "in ${showOption loc}: ${msg}") config.warnings
-  );
-
-  getAssertions = flattenMapServicesConfigToList (
-    loc: config:
-    map (ass: {
-      message = "in ${showOption loc}: ${ass.message}";
-      assertion = ass.assertion;
-    }) config.assertions
-  );
-
-  /**
-    This is the entrypoint for the portable part of modular services.
-
-    It provides the various options that are consumed by service manager implementations.
-
-    # Inputs
-
-    `serviceManagerPkgs`: A Nixpkgs instance which will be used for built-in logic such as converting `configData.<path>.text` to a store path.
-
-    `extraRootModules`: Modules to be loaded into the "root" service submodule, but not into its sub-`services`. That's the modules' own responsibility.
-
-    `extraRootSpecialArgs`: Fixed module arguments that are provided in a similar manner to `extraRootModules`.
-
-    # Output
-
-    An attribute set.
-
-    `serviceSubmodule`: a Module System option type which is a `submodule` with the portable modules and this function's inputs loaded into it.
-  */
-  configure =
-    {
-      serviceManagerPkgs,
-      extraRootModules ? [ ],
-      extraRootSpecialArgs ? { },
-    }:
-    let
-      modules = [
-        (lib.modules.importApply ./service.nix { pkgs = serviceManagerPkgs; })
-      ];
-      serviceSubmodule = types.submoduleWith {
-        class = "service";
-        modules = modules ++ extraRootModules;
-        specialArgs = extraRootSpecialArgs;
-      };
-    in
-    {
-      inherit serviceSubmodule;
-    };
-}
diff --git a/nixos/modules/system/service/portable/service.nix b/nixos/modules/system/service/portable/service.nix
deleted file mode 100644
index 77befdfb63d6..000000000000
--- a/nixos/modules/system/service/portable/service.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-# Non-module arguments
-# These are separate from the module arguments to avoid implicit dependencies.
-# This makes service modules self-contains, allowing mixing of Nixpkgs versions.
-{ pkgs }:
-
-# The module
-{
-  lib,
-  ...
-}:
-let
-  inherit (lib) mkOption types;
-  pathOrStr = types.coercedTo types.path (x: "${x}") types.str;
-in
-{
-  # https://nixos.org/manual/nixos/unstable/#modular-services
-  _class = "service";
-  imports = [
-    ../../../../../modules/generic/meta-maintainers.nix
-    ../../../misc/assertions.nix
-    (lib.modules.importApply ./config-data.nix { inherit pkgs; })
-  ];
-  options = {
-    services = mkOption {
-      type = types.attrsOf (
-        types.submoduleWith {
-          modules = [
-            (lib.modules.importApply ./service.nix { inherit pkgs; })
-          ];
-        }
-      );
-      description = ''
-        A collection of [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured in one go.
-
-        You could consider the sub-service relationship to be an ownership relation.
-        It **does not** automatically create any other relationship between services (e.g. systemd slices), unless perhaps such a behavior is explicitly defined and enabled in another option.
-      '';
-      default = { };
-      visible = "shallow";
-    };
-    process = {
-      argv = lib.mkOption {
-        type = types.listOf pathOrStr;
-        example = lib.literalExpression ''[ (lib.getExe config.package) "--nobackground" ]'';
-        description = ''
-          Command filename and arguments for starting this service.
-          This is a raw command-line that should not contain any shell escaping.
-          If expansion of environmental variables is required then use
-          a shell script or `importas` from `pkgs.execline`.
-        '';
-      };
-    };
-  };
-}
diff --git a/nixos/modules/system/service/portable/test.nix b/nixos/modules/system/service/portable/test.nix
deleted file mode 100644
index acc07742dfcb..000000000000
--- a/nixos/modules/system/service/portable/test.nix
+++ /dev/null
@@ -1,190 +0,0 @@
-# Run:
-#   nix-instantiate --eval nixos/modules/system/service/portable/test.nix
-let
-  lib = import ../../../../../lib;
-
-  inherit (lib) mkOption types;
-
-  portable-lib = import ./lib.nix { inherit lib; };
-
-  configured = portable-lib.configure {
-    serviceManagerPkgs = throw "do not use pkgs in this test";
-    extraRootModules = [ ];
-    extraRootSpecialArgs = { };
-  };
-
-  dummyPkg =
-    name:
-    derivation {
-      system = "dummy";
-      name = name;
-      builder = "/bin/false";
-    };
-
-  exampleConfig = {
-    services = {
-      service1 = {
-        process = {
-          argv = [
-            "/usr/bin/echo" # *giggles*
-            "hello"
-          ];
-        };
-        assertions = [
-          {
-            assertion = false;
-            message = "you can't enable this for that reason";
-          }
-        ];
-        warnings = [
-          "The `foo' service is deprecated and will go away soon!"
-        ];
-      };
-      service2 = {
-        process = {
-          # No meta.mainProgram, because it's supposedly an executable script _file_,
-          # not a directory with a bin directory containing the main program.
-          argv = [
-            (dummyPkg "cowsay.sh")
-            "world"
-          ];
-        };
-      };
-      service3 = {
-        process = {
-          argv = [ "/bin/false" ];
-        };
-        services.exclacow = {
-          process = {
-            argv = [
-              (lib.getExe (
-                dummyPkg "cowsay-ng"
-                // {
-                  meta.mainProgram = "cowsay";
-                }
-              ))
-              "!"
-            ];
-          };
-          assertions = [
-            {
-              assertion = false;
-              message = "you can't enable this for such reason";
-            }
-          ];
-          warnings = [
-            "The `bar' service is deprecated and will go away soon!"
-          ];
-        };
-      };
-    };
-  };
-
-  exampleEval = lib.evalModules {
-    modules = [
-      {
-        options.services = mkOption {
-          type = types.attrsOf configured.serviceSubmodule;
-        };
-      }
-      exampleConfig
-    ];
-  };
-
-  filterEval =
-    config:
-    lib.optionalAttrs (config ? process) {
-      inherit (config) assertions warnings process;
-    }
-    // {
-      services = lib.mapAttrs (k: filterEval) config.services;
-    };
-
-  test =
-    assert
-      filterEval exampleEval.config == {
-        services = {
-          service1 = {
-            process = {
-              argv = [
-                "/usr/bin/echo"
-                "hello"
-              ];
-            };
-            services = { };
-            assertions = [
-              {
-                assertion = false;
-                message = "you can't enable this for that reason";
-              }
-            ];
-            warnings = [
-              "The `foo' service is deprecated and will go away soon!"
-            ];
-          };
-          service2 = {
-            process = {
-              argv = [
-                "${dummyPkg "cowsay.sh"}"
-                "world"
-              ];
-            };
-            services = { };
-            assertions = [ ];
-            warnings = [ ];
-          };
-          service3 = {
-            process = {
-              argv = [ "/bin/false" ];
-            };
-            services.exclacow = {
-              process = {
-                argv = [
-                  "${dummyPkg "cowsay-ng"}/bin/cowsay"
-                  "!"
-                ];
-              };
-              services = { };
-              assertions = [
-                {
-                  assertion = false;
-                  message = "you can't enable this for such reason";
-                }
-              ];
-              warnings = [ "The `bar' service is deprecated and will go away soon!" ];
-            };
-            assertions = [ ];
-            warnings = [ ];
-          };
-        };
-      };
-
-    assert
-      portable-lib.getWarnings [ "service1" ] exampleEval.config.services.service1 == [
-        "in service1: The `foo' service is deprecated and will go away soon!"
-      ];
-
-    assert
-      portable-lib.getAssertions [ "service1" ] exampleEval.config.services.service1 == [
-        {
-          message = "in service1: you can't enable this for that reason";
-          assertion = false;
-        }
-      ];
-
-    assert
-      portable-lib.getWarnings [ "service3" ] exampleEval.config.services.service3 == [
-        "in service3.services.exclacow: The `bar' service is deprecated and will go away soon!"
-      ];
-    assert
-      portable-lib.getAssertions [ "service3" ] exampleEval.config.services.service3 == [
-        {
-          message = "in service3.services.exclacow: you can't enable this for such reason";
-          assertion = false;
-        }
-      ];
-
-    "ok";
-
-in
-test
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index 3405072089e1..b1ae25b85118 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -15,7 +15,7 @@ let
     mapAttrsToList
     ;
 
-  portable-lib = import ../portable/lib.nix { inherit lib; };
+  portable-lib = import ../../../../../lib/services/lib.nix { inherit lib; };
 
   dash =
     before: after:
