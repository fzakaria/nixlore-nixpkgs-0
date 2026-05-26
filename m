From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/modular-services: move systemd integration into `systemd/lib.nix`
Date: Tue, 26 May 2026 17:22:22 +0000
Message-ID: <524517.patch.aeb0d4dab166@nixpkgs.nixlore.dev>
In-Reply-To: <524517@nixpkgs.nixlore.dev>
References: <524517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524517/commits/aeb0d4dab1665540a79b2e78111899e997c3735b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factor out reusable bits of `systemd/system.nix` to `systemd/lib.nix`, for
reuse between system and user services. These functions are not tied to NixOS.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/modules/system/service/README.md        |  10 +-
 .../service/systemd/config-data-path.nix      |   6 +-
 nixos/modules/system/service/systemd/lib.nix  | 183 ++++++++++++++++++
 .../modules/system/service/systemd/system.nix |  88 ++-------
 4 files changed, 204 insertions(+), 83 deletions(-)
 create mode 100644 nixos/modules/system/service/systemd/lib.nix

diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index d2124cbb1ec6..7fab9cc52960 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -45,11 +45,11 @@ Many services implement automatic reloading or reloading on e.g. `SIGUSR1`, but
 
 - **Portable base**: The `configData` interface is declared in `lib/services/config-data.nix`, making it available to all service manager implementations.
 
-- **Systemd integration**: The systemd implementation (`systemd/system.nix`) maps `configData` entries to `environment.etc` entries under `/etc/system-services/`.
+- **Systemd integration**: The functions in `systemd/lib.nix` collect the `configData` entries of the services. `systemd/system.nix` maps them to `environment.etc` entries under `/etc/system-services/`.
 
 - **Path computation**: `systemd/config-data-path.nix` recursively computes unique paths for services and sub-services (e.g., `/etc/system-services/webserver/` vs `/etc/system-services/webserver-api/`).
-  Fun fact: for the module system it is a completely normal module, despite its recursive definition.
-  If we parameterize `/etc/system-services`, it will have to become an `importApply` style module nonetheless (function returning module).
+  It is an `importApply` style module: a function that takes the base path, such as `/etc/system-services`, and returns the module.
+  Fun fact: for the module system the returned module is a completely normal module, despite its recursive definition.
 
 - **Simple attribute structure**: Unlike `environment.etc`, `configData` uses a simpler structure with just `enable`, `name`, `text`, `source`, and `path` attributes. Complex ownership options were omitted for simplicity and portability.
   Per-service user creation is still TBD.
@@ -68,9 +68,9 @@ The modular service infrastructure avoids exposing `pkgs` as a module argument t
 
 - **Portable layer**: Service modules in `lib/services/` do not receive `pkgs` as a module argument. Any required derivations must be provided by the caller.
 
-- **Systemd integration**: The `systemd/system.nix` module imports `config-data.nix` as a function, providing `pkgs` in lexical closure:
+- **Portable integration**: `lib/services/service.nix` imports `config-data.nix` as a function, with the `pkgs` that `systemd/lib.nix` gives to `lib.services.configure`. This provides `pkgs` in lexical closure:
   ```nix
-  (import lib/services/config-data.nix { inherit pkgs; })
+  (lib.modules.importApply ./config-data.nix { inherit pkgs; })
   ```
 
 - **Service modules**:
diff --git a/nixos/modules/system/service/systemd/config-data-path.nix b/nixos/modules/system/service/systemd/config-data-path.nix
index 05c4a2961fa0..26310a62b341 100644
--- a/nixos/modules/system/service/systemd/config-data-path.nix
+++ b/nixos/modules/system/service/systemd/config-data-path.nix
@@ -1,5 +1,7 @@
 # Tests in: ../../tests/modular-service-etc/test.nix
-# This module sets the path for configData entries in systemd services
+# This module sets the path for configData entries in systemd services.
+# It takes the base directory as argument, for example `"/etc/system-services"`.
+basePath:
 let
   setPathsModule =
     prefix:
@@ -18,7 +20,7 @@ let
               { config, ... }:
               {
                 config = {
-                  path = lib.mkDefault "/etc/system-services/${servicePrefix}/${config.name}";
+                  path = lib.mkDefault "${basePath}/${servicePrefix}/${config.name}";
                 };
               }
             )
diff --git a/nixos/modules/system/service/systemd/lib.nix b/nixos/modules/system/service/systemd/lib.nix
new file mode 100644
index 000000000000..7def64fbfae0
--- /dev/null
+++ b/nixos/modules/system/service/systemd/lib.nix
@@ -0,0 +1,183 @@
+# Functions for using modular services with systemd.
+#
+# Callers:
+# - ./system.nix: `system.services`, system units
+{ lib }:
+
+let
+  inherit (lib)
+    concatLists
+    concatMapAttrs
+    mapAttrsToList
+    ;
+
+  portable-lib = lib.services;
+in
+rec {
+  /**
+    Delimit unit name segments with dashes. Ignores empty segments.
+
+    # Inputs
+
+    `before`
+    : The first segment of the name.
+
+    `after`
+    : The second segment of the name.
+  */
+  dash =
+    before: after:
+    if after == "" then
+      before
+    else if before == "" then
+      after
+    else
+      "${before}-${after}";
+
+  /**
+    Make a modular service configuration for systemd.
+
+    # Inputs
+
+    `pkgs`
+    : The package set of the service manager.
+
+    `configDataPath`
+    : The path with the `configData` files, e.g. `"/etc/system-services"`.
+      Services write their files to `<configDataPath>/<unit name>/<file name>`.
+
+    `systemdPackage`
+    : The systemd package.
+
+    `extraModules`
+    : Modules for the top-level services.
+  */
+  configure =
+    {
+      pkgs,
+      configDataPath,
+      systemdPackage ? pkgs.systemd,
+      extraModules ? [ ],
+    }:
+    portable-lib.configure {
+      serviceManagerPkgs = pkgs;
+      extraRootModules = [
+        ./service.nix
+        (import ./config-data-path.nix configDataPath)
+      ]
+      ++ extraModules;
+      extraRootSpecialArgs = {
+        inherit systemdPackage;
+      };
+    };
+
+  /**
+    Get the units of one type from a service and its sub-services.
+
+    Returns an attribute set from unit name to unit module. Units of
+    sub-services are prefixed by the parent's name, joined with a dash.
+
+    # Inputs
+
+    `unitType`
+    : The `service.systemd` attribute, like `"services"` or `"sockets"`.
+
+    `prefix`
+    : The service unit name.
+
+    `service`
+    : The service configuration.
+  */
+  makeUnits =
+    unitType: prefix: service:
+    concatMapAttrs (unitName: unitModule: {
+      "${dash prefix unitName}" =
+        { ... }:
+        {
+          imports = [ unitModule ];
+        };
+    }) service.systemd.${unitType}
+    // concatMapAttrs (
+      subServiceName: subService: makeUnits unitType (dash prefix subServiceName) subService
+    ) service.services;
+
+  /**
+    Get the `configData` entries for a service and its sub-services.
+
+    Returns a list of `configData` entries, shaped `{ enable, path, source }`.
+  */
+  makeConfigData =
+    service:
+    lib.attrValues (service.configData or { })
+    ++ concatLists (mapAttrsToList (_: makeConfigData) service.services);
+
+  /**
+    Make `configData` path entries relative to a directory.
+
+    Returns an attribute set from relative path to `{ enable, source }`.
+
+    # Inputs
+
+    `dir`
+    : The directory that paths must be in, like `"/etc"`.
+
+    `configData`
+    : A list of `configData` entries, as returned by `makeConfigData`.
+  */
+  relativeConfigData =
+    dir: configData:
+    lib.listToAttrs (
+      map (cfg: {
+        name =
+          assert lib.assertMsg (lib.hasPrefix "${dir}/" cfg.path)
+            "configData path ${cfg.path} is not in ${dir}";
+          lib.removePrefix "${dir}/" cfg.path;
+        value = {
+          inherit (cfg) enable source;
+        };
+      }) configData
+    );
+
+  /**
+    Get the units and `configData` entries for an attribute set of services.
+
+    Returns `{ services, sockets, configData }`. `services` and `sockets` are
+    attribute sets from unit name to unit module, as definitions of systemd
+    service/socket options. `configData` is a list returned by `makeConfigData`.
+  */
+  toSystemd = services: {
+    services = concatMapAttrs (makeUnits "services") services;
+    sockets = concatMapAttrs (makeUnits "sockets") services;
+    configData = concatLists (mapAttrsToList (_: makeConfigData) services);
+  };
+
+  /**
+    Get the assertions of an attribute set of services.
+
+    # Inputs
+
+    `loc`
+    : The option location of the attribute set, for example `options.system.services.loc`.
+
+    `services`
+    : The attribute set of service configurations.
+  */
+  getAssertions =
+    loc: services:
+    concatLists (mapAttrsToList (name: portable-lib.getAssertions (loc ++ [ name ])) services);
+
+  /**
+    Get the warnings of an attribute set of services.
+
+    # Inputs
+
+    `loc`
+    : The option location of the attribute set, for example `options.system.services.loc`.
+
+    `services`
+    : The attribute set of service configurations.
+  */
+  getWarnings =
+    loc: services:
+    concatLists (mapAttrsToList (name: portable-lib.getWarnings (loc ++ [ name ])) services);
+}
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index b0b49b98e500..bd3b964b73ed 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -8,68 +8,19 @@
 
 let
   inherit (lib)
-    concatMapAttrs
     mkOption
     types
-    concatLists
-    mapAttrsToList
     ;
 
-  portable-lib = lib.services;
+  systemd-lib = import ./lib.nix { inherit lib; };
 
-  dash =
-    before: after:
-    if after == "" then
-      before
-    else if before == "" then
-      after
-    else
-      "${before}-${after}";
-
-  makeNixosEtcFiles =
-    prefix: service:
-    let
-      # Convert configData entries to environment.etc entries
-      serviceConfigData = lib.mapAttrs' (name: cfg: {
-        name =
-          # cfg.path is read only and prefixed with unique service name; see ./config-data-path.nix
-          assert lib.hasPrefix "/etc/system-services" cfg.path;
-          lib.removePrefix "/etc/" cfg.path;
-        value = {
-          inherit (cfg) enable source;
-        };
-      }) (service.configData or { });
-
-      # Recursively process sub-services
-      subServiceConfigData = concatMapAttrs (
-        subServiceName: subService: makeNixosEtcFiles (dash prefix subServiceName) subService
-      ) service.services;
-    in
-    serviceConfigData // subServiceConfigData;
-
-  makeUnits =
-    unitType: prefix: service:
-    concatMapAttrs (unitName: unitModule: {
-      "${dash prefix unitName}" =
-        { ... }:
-        {
-          imports = [ unitModule ];
-        };
-    }) service.systemd.${unitType}
-    // concatMapAttrs (
-      subServiceName: subService: makeUnits unitType (dash prefix subServiceName) subService
-    ) service.services;
-
-  modularServiceConfiguration = portable-lib.configure {
-    serviceManagerPkgs = pkgs;
-    extraRootModules = [
-      ./service.nix
-      ./config-data-path.nix
-    ];
-    extraRootSpecialArgs = {
-      systemdPackage = config.systemd.package;
-    };
+  modularServiceConfiguration = systemd-lib.configure {
+    inherit pkgs;
+    systemdPackage = config.systemd.package;
+    configDataPath = "/etc/system-services";
   };
+
+  units = systemd-lib.toSystemd config.system.services;
 in
 {
   _class = "nixos";
@@ -88,29 +39,14 @@ in
 
   # Second half of the magic: siphon units that were defined in isolation to the system
   config = {
+    assertions = systemd-lib.getAssertions options.system.services.loc config.system.services;
 
-    assertions = concatLists (
-      mapAttrsToList (
-        name: cfg: portable-lib.getAssertions (options.system.services.loc ++ [ name ]) cfg
-      ) config.system.services
-    );
-
-    warnings = concatLists (
-      mapAttrsToList (
-        name: cfg: portable-lib.getWarnings (options.system.services.loc ++ [ name ]) cfg
-      ) config.system.services
-    );
+    warnings = systemd-lib.getWarnings options.system.services.loc config.system.services;
 
-    systemd.services = concatMapAttrs (
-      serviceName: topLevelService: makeUnits "services" serviceName topLevelService
-    ) config.system.services;
+    systemd.services = units.services;
 
-    systemd.sockets = concatMapAttrs (
-      serviceName: topLevelService: makeUnits "sockets" serviceName topLevelService
-    ) config.system.services;
+    systemd.sockets = units.sockets;
 
-    environment.etc = concatMapAttrs (
-      serviceName: topLevelService: makeNixosEtcFiles serviceName topLevelService
-    ) config.system.services;
+    environment.etc = systemd-lib.relativeConfigData "/etc" units.configData;
   };
 }
