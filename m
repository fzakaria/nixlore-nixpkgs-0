From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/traefik: update and revamp module
Date: Sat, 15 Aug 2026 20:30:52 +0000
Message-ID: <553100.patch.3090d63a0441@nixpkgs.nixlore.dev>
In-Reply-To: <553100@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100/commits/3090d63a0441c44538b5473a0fda8aec3a468acd
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  36 ++
 .../manual/release-notes/rl-2611.section.md   |   4 +
 nixos/modules/services/web-servers/traefik.md | 196 +++++++
 .../modules/services/web-servers/traefik.nix  | 550 +++++++++++++++---
 nixos/tests/traefik.nix                       | 252 +++++---
 5 files changed, 881 insertions(+), 157 deletions(-)
 create mode 100644 nixos/modules/services/web-servers/traefik.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 9901e543a346..82a7aee37f36 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -250,6 +250,42 @@
   "sec-nixos-test-vms-vs-containers": [
     "index.html#sec-nixos-test-vms-vs-containers"
   ],
+  "module-services-traefik": [
+    "index.html#module-services-traefik"
+  ],
+  "module-services-traefik-environment": [
+    "index.html#module-services-traefik-environment"
+  ],
+  "module-services-traefik-usage": [
+    "index.html#module-services-traefik-usage"
+  ],
+  "module-services-traefik-usage-install": [
+    "index.html#module-services-traefik-usage-install"
+  ],
+  "module-services-traefik-usage-install-file": [
+    "index.html#module-services-traefik-usage-install-file"
+  ],
+  "module-services-traefik-usage-install-settings": [
+    "index.html#module-services-traefik-usage-install-settings"
+  ],
+  "module-services-traefik-usage-routing": [
+    "index.html#module-services-traefik-usage-routing"
+  ],
+  "module-services-traefik-usage-routing-dir": [
+    "index.html#module-services-traefik-usage-routing-dir"
+  ],
+  "module-services-traefik-usage-routing-extrafiles": [
+    "index.html#module-services-traefik-usage-routing-extrafiles"
+  ],
+  "module-services-traefik-usage-routing-file": [
+    "index.html#module-services-traefik-usage-routing-file"
+  ],
+  "module-services-traefik-usage-routing-settings": [
+    "index.html#module-services-traefik-usage-routing-settings"
+  ],
+  "module-services-traefik-migrating-to-26.11": [
+    "index.html#module-services-traefik-migrating-to-26.11"
+  ],
   "sec-override-nixos-test": [
     "index.html#sec-override-nixos-test"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 09593bc37dca..96b278965c35 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -138,6 +138,8 @@
 
 - The `extraArgs` and `check` arguments to `nixos/lib/eval-config.nix` (and therefore to `lib.nixosSystem`) have been removed after being deprecated with a warning since 2021. Passing them is now an evaluation error. Instead of `extraArgs`, set `config._module.args`; instead of `check = false`, set `config._module.check = false`. The `extraArgs` attribute on the resulting configuration has been removed as well.
 
+- `services.traefik.useEnvSubst` has been removed, as using environment variables to store secrets is already supported by the {option}`services.traefik.environmentFiles`. See the [manual](#module-services-traefik-environment) for more information.
+
 - Rustical migrates from `settings.http.host` and `settings.http.port` to `settings.http.bind` to support UNIX domain sockets as well as TCP sockets in one setting.
 
 - The `jetty_11` package has been removed as it reached end of life. Use `jetty_12` instead.
@@ -248,6 +250,8 @@
 
 - `services.nginx.virtualHosts.<name>.locations.<name>` gained a new `useGrpcErrorPages` option. If enabled, it sets up error pages that are valid gRPC messages. This is useful if you proxy gRPC and want to emit errors from nginx, for example when adding authentication on top.
 
+- The `services.traefik` module has been revamped. More NixOS tests have been added, structured settings options have been improved, and the new option [`services.traefik.routing.extraFiles`](#opt-services.traefik.routing.extraFiles) has been introduced. See the [manual](#module-services-traefik-migrating-to-26.11) for migration instructions.
+
 - `security.polkit.settings` added for RFC42 style configuration of the polkitd daemon.
 
 - `boot.supportedFilesystems.ntfs` installs `ntfsprogs-plus` instead of `ntfs3g` on kernel version 7.1 and later, unless `boot.supportedFilesystems.ntfs-3g` is explicitly enabled.
diff --git a/nixos/modules/services/web-servers/traefik.md b/nixos/modules/services/web-servers/traefik.md
new file mode 100644
index 000000000000..75f1211c5dbc
--- /dev/null
+++ b/nixos/modules/services/web-servers/traefik.md
@@ -0,0 +1,196 @@
+# Traefik {#module-services-traefik}
+
+[Traefik][upstream-1] is an open-source, cloud-native reverse proxy configured using the {option}`services.traefik` option set.
+
+## Basic Usage {#module-services-traefik-usage}
+
+A key feature of Traefik is that the reverse proxy configuration is split into two:
+1. [**Install configuration**](#module-services-traefik-usage-install), previously "static" configuration
+2. [**Routing configuration**](#module-services-traefik-usage-routing), previously "dynamic" configuration
+
+The [upstream documentation][upstream-2] has a detailed overview on the difference between both configuration types.
+
+## Install Configuration {#module-services-traefik-usage-install}
+
+::: {.note}
+This was formerly known as the "static" configuration
+:::
+
+Install configuration is controlled by the {option}`services.traefik.install` option set.
+This defines parameters that require Traefik to restart when changed, including:
+- Entry points
+- Providers
+- API/dashboard settings
+- Logging levels
+
+
+### Install Configuration: file {#module-services-traefik-usage-install-file}
+
+{option}`services.traefik.install.file` allows you to pass a path to a file containing a Traefik configuration:
+
+```nix
+{
+  services.traefik.install.file = "/etc/traefik/install.yml";
+}
+```
+
+By default, this is set to a JSON file generated from {option}`services.traefik.install.settings`.
+
+### Install Configuration: settings {#module-services-traefik-usage-install-settings}
+
+{option}`services.traefik.install.settings` allows you to declare the install configuration directly in Nix syntax:
+
+```nix
+{
+  services.traefik.install.settings = {
+    log.level = "DEBUG";
+    global.checkNewVersion = false;
+    entryPoints."web" = {
+      address = ":80";
+      asDefault = true;
+    };
+  };
+}
+```
+
+## Routing Configuration {#module-services-traefik-usage-routing}
+
+::: {.note}
+This was formerly known as the "dynamic" configuration
+:::
+
+Routing configuration is controlled by the {option}`services.traefik.routing` option set.
+
+This involves elements that can be updated without restarting Traefik, such as:
+- Routers
+- Services
+- Middlewares
+
+### Routing Configuration: file {#module-services-traefik-usage-routing-file}
+
+{option}`services.traefik.routing.file` allows you to pass a path to a file containing routing configuration:
+
+```nix
+{
+  services.traefik.routing.file = "/etc/traefik/routing.yml";
+}
+```
+
+By default, this is set to the JSON file stored in {option}`services.traefik.routing.settingsDrv`
+
+### Routing Configuration: settings {#module-services-traefik-usage-routing-settings}
+
+{option}`services.traefik.routing.settings` allows you to declare routing configuration directly in Nix syntax:
+```nix
+{
+  services.traefik.routing.settings = {
+    http.routers."dashboard" = {
+      service = "api@internal";
+      rule = "Host(`traefik.example.com`)";
+    };
+  };
+}
+```
+
+### Routing Configuration: dir {#module-services-traefik-usage-routing-dir}
+
+::: {.warning}
+Files in this directory matching the glob `__nixos-*` (reserved for Nix-managed routing configurations) will be deleted as part of
+`systemd-tmpfiles-resetup.service`, _**regardless of their origin.**_
+:::
+
+{option}`services.traefik.routing.dir` allows you to set a directory containing multiple routing configuration files:
+
+```nix
+{
+  services.traefik.routing.dir = "/etc/traefik/routing";
+}
+```
+
+These can include imperative and [declaratively configured](#module-services-traefik-usage-routing-extrafiles) files.
+
+### Routing Configuration: extraFiles {#module-services-traefik-usage-routing-extrafiles}
+
+{option}`services.traefik.routing.extraFiles.<name>.settings` option allows you to create multiple named configuration submodules:
+
+```nix
+{
+  services.traefik.routing.extraFiles = {
+    "dashboard".settings = {
+      http.routers."dashboard" = {
+        service = "api@internal";
+        rule = "Host(`traefik.example.com`)";
+        middlewares = [ "private-only" ];
+      };
+    };
+    "middlewares".settings = {
+      http.middlewares."private-only".ipallowlist.sourcerange = [
+        "192.168.0.0/16"
+        "10.0.0.0/8"
+        "172.16.0.0/12"
+        "127.0.0.0/8"
+      ];
+    };
+  };
+}
+```
+
+These accept the same options as {option}`services.traefik.routing.settings`.
+
+::: {.note}
+- If {option}`services.traefik.routing.dir` **_is_** set:
+  - A JSON file will be generated from each submodule and symlinked there
+- If {option}`services.traefik.routing.dir` is **_not_** set, and {option}`services.traefik.routing.settings` **_is_**:
+  - all `settings` sets will be merged to form {option}`services.traefik.routing.settingsDrv`
+    - This is to allow NixOS modules to create `traefik.enable` options compatible with both `routing.extraFiles` and `routing.settings`
+:::
+
+{option}`services.traefik.routing.extraFiles` has a number of benefits compared to {option}`services.traefik.routing.settings`:
+- `extraFiles` allows mixing imperative and declarative routing configuration seamlessly
+- Since `extraFiles` are loaded from {option}`services.traefik.routing.dir` continually, the Traefik daemon does not need to be restarted for configuration changes to apply
+  - This allows long lived connections (such as VPN traffic) to remain uninterrupted
+- `extraFiles` can be manipulated at runtime without the need to rebuild the system. Applications could include:
+  - Taking down a bad service by deleting the symlink in {option}`services.traefik.routing.dir`
+    - Due to a [limitation in traefik][routing-limit], an error in *any* routing configuration will cause the entire `directory` provider to be ignored
+      - _The bad configuration symlink can be removed to restore service until the system can be rebuilt_
+  - Taking a service down for security reasons
+    - _Deleting a configuration symlink is often quicker than rebuilding the system_
+  - Editing service configurations for rapid iteration
+    - _Copy the file from the nix store and replace the symlink with it_
+  - Making temporary changes to the routing configuration that will be discarded upon the next system activation
+    - _Ensure any files involved have the prefix `__nixos-`. These will be deleted before the new configurations are linked_
+
+
+## Environment Files {#module-services-traefik-environment}
+
+Environment files can be used to provision secrets for ACME/Let's Encrypt and other certificate setups.
+See the [upstream documentation][upstream-4] for more information on passing ACME secrets for DNS-01 challenges.
+
+Although the Traefik module offers the {option}`services.traefik.environmentFiles`
+option to set up environment variables for the running server, *it is not recommended to use them as the install configuration source.*
+The configuration methods are mutually exclusive, and evaluated in the following order:
+
+- In a configuration file
+- In the command-line arguments
+- As environment variables
+
+
+
+## Migrating to 26.11 {#module-services-traefik-migrating-to-26.11}
+
+The Traefik module now features new ways to deploy the routing and install configuration, which were previously called dynamic and static configuration. For a simple migration, move your existing static and dynamic configurations to `services.traefik.install` and `services.traefik.routing` respectively:
+
+- `services.traefik.staticConfigFile` -> `services.traefik.install.file`
+- `services.traefik.staticConfigOptions` -> `services.traefik.install.settings`
+- `services.traefik.dynamicConfigFile` -> `services.traefik.routing.file`
+- `services.traefik.dynamicConfigOptions` -> `services.traefik.routing.settings`
+
+The option `useEnvSubst` has been removed, as using environment variables to store secrets is already supported by the {option}`services.traefik.environmentFiles`. Please open an issue if this incompatible with your setup.
+
+A new option submodule, `services.traefik.routing.extraFiles.<name>`, is now available. In conjunction with {option}`services.traefik.routing.dir`, this allows you to group settings into files that are linked to Traefik's `providers.file.directory`. This allows you to mix declarative and imperative configuration, and means that changes in the routing configuration can occur without restarting the Traefik daemon. Please see the [usage](#module-services-traefik-usage) section for a thorough description of the new options.
+
+[upstream-1]: https://traefik.io/traefik
+[upstream-2]: https://doc.traefik.io/traefik/getting-started/configuration-overview
+[upstream-3]: https://plugins.traefik.io/plugins
+[routing-limit]: https://github.com/traefik/traefik/issues/10890
+[upstream-4]: https://doc.traefik.io/traefik/https/acme/#providers
diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index e1f1f73a15e8..f30e1c6b2daf 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -5,162 +5,532 @@
   ...
 }:
 
-with lib;
-
 let
+  inherit (lib.types)
+    attrsOf
+    listOf
+    nullOr
+    path
+    str
+    submodule
+    ;
+  inherit (lib)
+    converge
+    filterAttrsRecursive
+    getExe
+    literalExpression
+    mapAttrs'
+    mkDefault
+    mkIf
+    mkMerge
+    mkOption
+    mkRemovedOptionModule
+    mkRenamedOptionModule
+    nameValuePair
+    optional
+    recursiveUpdate
+    types
+    ;
+
   cfg = config.services.traefik;
+  # Traefik accepts JSON as a valid YAML subset
+  json = pkgs.formats.json { };
+in
+{
+  imports = [
+    (mkRemovedOptionModule
+      [
+        "services"
+        "traefik"
+        "useEnvSubst"
+      ]
+      "Use `services.traefik.environmentFiles` instead, see https://nixos.org/manual/nixos/stable/#module-services-traefik-environment"
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "staticConfigFile"
+      ]
+      [
+        "services"
+        "traefik"
+        "install"
+        "file"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "staticConfigOptions"
+      ]
+      [
+        "services"
+        "traefik"
+        "install"
+        "settings"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "dynamicConfigFile"
+      ]
+      [
+        "services"
+        "traefik"
+        "routing"
+        "file"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "dynamicConfigOptions"
+      ]
+      [
+        "services"
+        "traefik"
+        "routing"
+        "settings"
+      ]
+    )
+  ];
+  options.services.traefik = {
+    enable = lib.mkEnableOption "Traefik, an open-source, cloud-native reverse proxy";
+    package = lib.mkPackageOption pkgs "traefik" { };
 
-  format = pkgs.formats.toml { };
+    install = {
+      file = mkOption {
+        default = json.generate "install_config.json" (
+          # converge is needed to fully remove entire trees of empty attribute sets
+          converge (
+            # remove `null` (used for comparisons of unset values)
+            # and `{}` or `[]`, which is left behind by type checked submodule options
+            filterAttrsRecursive (_: val: val != null && val != { } && val != [ ])
+          ) cfg.install.settings
+        );
+        defaultText = literalExpression ''
+          (pkgs.formats.json { }).generate "install_config.json" (
+            # converge is needed to fully remove entire trees of empty attribute sets
+            converge (
+              # remove `null` (used for comparisons of unset values)
+              # and `{}` or `[]`, which is left behind by type checked submodule options
+              filterAttrsRecursive (_: val: val != null && val != { } && val != [ ])
+            ) config.services.traefik.install.settings
+          );
+        '';
+        example = literalExpression "/path/to/install_config.yml";
+        type = path;
+        description = ''
+          Path to Traefik's install configuration file, passed to the daemon with the `--configfile` flag
+        '';
+      };
+      settings = mkOption {
+        description = ''
+          Install configuration for Traefik, written in Nix.
 
-  dynamicConfigFile =
-    if cfg.dynamicConfigFile == null then
-      format.generate "config.toml" cfg.dynamicConfigOptions
-    else
-      cfg.dynamicConfigFile;
+          A full list of available options can be found in the [Traefik docs](https://doc.traefik.io/traefik/reference/install-configuration/configuration-options/)
 
-  staticConfigFile =
-    if cfg.staticConfigFile == null then
-      format.generate "config.toml" (
-        recursiveUpdate cfg.staticConfigOptions {
-          providers.file.filename = "${dynamicConfigFile}";
-        }
-      )
-    else
-      cfg.staticConfigFile;
+          ::: {.warning}
+          Empty values (`{}`, `[]`, and `null`) are filtered out by default, since they are used to represent
+          unset values in option defaults.
+          Instead of declaring empty but present attributes as `attr = {}`, declare them as `attr = true`.
+          To see exactly how this is handled, see the default value of `services.traefik.install.settings`
+          :::
 
-  finalStaticConfigFile =
-    if cfg.environmentFiles == [ ] then staticConfigFile else "/run/traefik/config.toml";
-in
-{
-  options.services.traefik = {
-    enable = mkEnableOption "Traefik web server";
+          ::: {.note}
+          This will be serialized to JSON (which Traefik accepts JSON as a valid YAML subset) at build, and passed to Traefik with `--configfile`.
+          :::
+        '';
+        type = types.submodule {
+          freeformType = json.type;
+          options = {
+            providers = {
+              file = {
+                filename = mkOption {
+                  default = cfg.routing.file;
+                  defaultText = literalExpression "config.services.traefik.routing.file";
+                  description = "Load routing configuration from a file.";
+                };
+                directory = mkOption {
+                  default = cfg.routing.dir;
+                  defaultText = literalExpression "config.services.traefik.routing.dir";
+                  description = "Load routing configuration from one or more .yml or .toml files in a directory";
+                };
+              };
+            };
+          };
+        };
+        default = { };
+        example = {
+          entryPoints = {
+            "web" = {
+              address = ":80";
+              http.redirections.entryPoint = {
+                permanent = true;
+                scheme = "https";
+                to = "websecure";
+              };
+            };
+            "websecure" = {
+              address = ":443";
+              asDefault = true;
+            };
+          };
+        };
+      };
 
-    staticConfigFile = mkOption {
-      default = null;
-      example = literalExpression "/path/to/static_config.toml";
-      type = types.nullOr types.path;
-      description = ''
-        Path to traefik's static configuration to use.
-        (Using that option has precedence over `staticConfigOptions` and `dynamicConfigOptions`)
-      '';
     };
 
-    staticConfigOptions = mkOption {
-      description = ''
-        Static configuration for Traefik.
-      '';
-      type = format.type;
-      default = {
-        entryPoints.http.address = ":80";
+    routing = {
+      file = mkOption {
+        default = cfg.routing.settingsDrv;
+        defaultText = literalExpression "config.services.traefik.routing.settingsDrv";
+        example = literalExpression "/path/to/routing_config.yml";
+        type = nullOr path;
+        description = ''
+          Path to Traefik's routing configuration file.
+        '';
       };
-      example = {
-        entryPoints.web.address = ":8080";
-        entryPoints.http.address = ":80";
+      dir = mkOption {
+        default = null;
+        example = literalExpression "/etc/traefik/routing";
+        type = nullOr path;
+        description = ''
+          Path to the directory Traefik should watch for configuration files.
 
-        api = { };
+          ::: {.warning}
+          Files in this directory matching the glob `__nixos-*` (reserved for Nix-managed routing configurations) will be deleted as part of
+          `systemd-tmpfiles-resetup.service`, _**regardless of their origin.**_.
+          :::
+        '';
       };
-    };
+      extraFiles = mkOption {
+        type = attrsOf (submodule {
+          options.settings = mkOption {
+            type = json.type;
+            description = ''
+              Routing configuration for Traefik, written in Nix.
 
-    dynamicConfigFile = mkOption {
-      default = null;
-      example = literalExpression "/path/to/dynamic_config.toml";
-      type = types.nullOr types.path;
-      description = ''
-        Path to traefik's dynamic configuration to use.
-        (Using that option has precedence over `dynamicConfigOptions`)
-      '';
-    };
+              Available options can be found in the [Traefik docs](https://doc.traefik.io/traefik/reference/routing-configuration/other-providers/file/)
 
-    dynamicConfigOptions = mkOption {
-      description = ''
-        Dynamic configuration for Traefik.
-      '';
-      type = format.type;
-      default = { };
-      example = {
-        http.routers.router1 = {
-          rule = "Host(`localhost`)";
-          service = "service1";
+              ::: {.note}
+              This will be serialized to JSON (which Traefik accepts as a valid YAML subset)
+              at build, and symlinked to `services.traefik.routing.dir` if set
+              :::
+
+              ::: {.note}
+              If `services.traefik.routing.dir` is not defined, these will be merged
+              with `services.traefik.routing.settings` to form `services.traefik.routing.settingsDrv`
+              :::
+            '';
+            example = {
+              http.routers."api" = {
+                service = "api@internal";
+                rule = "Host(`localhost`)";
+              };
+            };
+          };
+        });
+        default = { };
+        example = {
+          "dashboard".settings = {
+            http.routers."api" = {
+              service = "api@internal";
+              rule = "Host(`198.51.100.1`)";
+            };
+          };
         };
+        # TODO validate `extraFiles` and `settingsDrv` by json schema
+        # Traefik does not currently provide a schema, as they are "focused elsewhere"
+        # A third party schema has been created and added to https://schemastore.org, which was generated from the traefik source code:
+        # https://github.com/xunleii/traefik-json-schema
+        # This could be adapted to provide schema validation based on `cfg.package`, which Traefik seems to be open to
+        # https://github.com/traefik/traefik/issues/10889#issuecomment-2222821676
+        description = ''
+          Routing configuration files to write. These are symlinked in `services.traefik.routing.dir` upon activation,
+          allowing configuration to be updated without restarting the primary daemon.
 
-        http.services.service1.loadBalancer.servers = [ { url = "http://localhost:8080"; } ];
+          ::: {.warning}
+          Due to [a limitation in Traefik](https://github.com/traefik/traefik/issues/10890); a syntax error in _**any**_ routing configuration will cause the _**entire file provider**_ to be ignored.
+          This may cause interruption in service, which may include access to the Traefik dashboard, if [enabled and configured](https://doc.traefik.io/traefik/reference/install-configuration/api-dashboard/).
+          :::
+        '';
+      };
+
+      settings = mkOption {
+        type = json.type;
+        description = ''
+          Routing configuration for Traefik, written in Nix.
+
+          Available options can be found in the [Traefik docs](https://doc.traefik.io/traefik/reference/routing-configuration/other-providers/file/)
+        '';
+        default = { };
+        example = {
+          http.routers."api" = {
+            service = "api@internal";
+            rule = "Host(`localhost`)";
+          };
+        };
+      };
+
+      settingsDrv = mkOption {
+        type = nullOr path;
+        readOnly = true;
+        description = ''
+          Final declarative routing configuration. If `services.traefik.routing.settings` is declared, this will contain it.
+          If `services.traefik.routing.extraFiles` is declared but `services.traefik.routing.dir` is not,
+          the contents of `services.traefik.routing.extraFiles.*.settings` will be merged with `services.traefik.routing.settings`.
+          This allows other modules to write `enableTraefik` options which are compatible with both `services.traefik.routing.extraFiles` and `services.traefik.routing.settings`
+
+          ::: {.note}
+          Modules implementing an `enableTraefik` option should list the following in its description, so that users may override values as needed:
+          - The names of any added:
+            - `extraFiles`
+            - `services`
+            - `routers`
+          - Whether they declare a router, service, or both
+          :::
+        '';
+        default =
+          if (cfg.routing.settings != { }) then
+            json.generate "traefik-routing-settings.yml" (
+              recursiveUpdate cfg.routing.settings (
+                lib.optionalAttrs (cfg.routing.extraFiles != { } && cfg.routing.dir == null) lib.foldAttrs (
+                  item: acc: recursiveUpdate item acc
+                ) { } (lib.mapAttrsToList (name: value: value.settings) cfg.routing.extraFiles)
+              )
+            )
+          else
+            null;
+        defaultText = literalExpression ''
+          if (config.services.traefik.routing.settings != { }) then
+            json.generate "traefik-routing-settings.yml" (
+              recursiveUpdate config.services.traefik.routing.settings (
+                lib.optionalAttrs (config.services.traefik.routing.extraFiles != { } && config.services.traefik.routing.dir == null) lib.foldAttrs (
+                  item: acc: recursiveUpdate item acc
+                ) { } (lib.mapAttrsToList (name: value: value.settings) config.services.traefik.routing.extraFiles)
+              )
+            )
+          else
+            null;
+        '';
       };
     };
 
     dataDir = mkOption {
       default = "/var/lib/traefik";
-      type = types.path;
+      type = path;
+      description = ''
+        Location for any persistent data Traefik creates, such as the ACME certificate store.
+
+        ::: {.note}
+        If left as the default value, this directory will automatically be created
+        before the Traefik server starts, otherwise you are responsible for ensuring
+        the directory exists with appropriate ownership and permissions.
+        :::
+      '';
+    };
+
+    user = mkOption {
+      default = "traefik";
+      type = str;
       description = ''
-        Location for any persistent data traefik creates, ie. acme
+        User under which Traefik runs.
+
+        ::: {.note}
+        If left as the default value this user will automatically be created
+        on system activation, otherwise you are responsible for
+        ensuring the user exists before the Traefik service starts.
+        :::
       '';
     };
 
     group = mkOption {
       default = "traefik";
-      type = types.str;
-      example = "docker";
+      type = str;
       description = ''
-        Set the group that traefik runs under.
-        For the docker backend this needs to be set to `docker` instead.
+        Primary group under which Traefik runs.
+        For the Docker backend, use {option}`services.traefik.supplementaryGroups` instead of overriding this option.
+
+        ::: {.note}
+        If left as the default value this group will automatically be created
+        on system activation, otherwise you are responsible for
+        ensuring the group exists before the Traefik service starts.
+        :::
       '';
     };
 
-    package = mkPackageOption pkgs "traefik" { };
+    supplementaryGroups = mkOption {
+      default = [ ];
+      type = listOf str;
+      example = [ "docker" ];
+      description = ''
+        Additional groups under which Traefik runs.
+        This can be used to give additional permissions, such as the group required by the `docker` provider.
+
+        ::: {.note}
+        With the `docker` routing provider, Traefik manages connection to containers via the Docker socket,
+        which requires membership of the `docker` group for write access.
+        :::
+      '';
+    };
 
     environmentFiles = mkOption {
       default = [ ];
-      type = types.listOf types.path;
+      type = listOf path;
       example = [ "/run/secrets/traefik.env" ];
       description = ''
-        Files to load as environment file. Environment variables from this file
-        will be substituted into the static configuration file using envsubst.
+        Files to load as an environment file just before Traefik starts.
+        This can be used to pass secrets such as [DNS challenge API tokens][dns-secrets] or [ENV variables][env-vars].
+
+        ```
+        DESEC_TOKEN=
+        TRAEFIK_CERTIFICATESRESOLVERS_<NAME>_ACME_EAB_HMACENCODED=
+        TRAEFIK_CERTIFICATESRESOLVERS_<NAME>_ACME_EAB_KID=
+        ```
+
+        ::: {.warn}
+        The traefik install configuration methods (env, CLI, and file) are mutually exclusive.
+        It’s crucial to choose one method and stick to it, as mixing different configuration options is not supported and can lead to unexpected behavior.
+        :::
+
+        [dns-secrets]: https://doc.traefik.io/traefik/reference/install-configuration/tls/certificate-resolvers/acme/#providers
+        [env-vars]: https://doc.traefik.io/traefik/reference/install-configuration/boot-environment/#environment-variables
       '';
     };
   };
 
   config = mkIf cfg.enable {
-    systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 traefik traefik - -" ];
+    assertions = [
+      {
+        assertion = cfg.routing.file != null -> cfg.routing.dir == null;
+        message = ''
+          The 'services.traefik.routing.file' and 'services.traefik.routing.dir' options are mutually exclusive.
+          It is recommended to use 'services.traefik.routing.dir' with 'services.traefik.routing.extraFiles'.
+        '';
+      }
+      {
+        assertion = cfg.routing.extraFiles != { } && cfg.routing.settings == { } -> cfg.routing.dir != null;
+        message = ''
+          'services.traefik.routing.extraFiles' requires the routing file provider to be set
+          to a directory. Please set a path for 'services.traefik.routing.dir'.
+        '';
+      }
+      {
+        assertion = cfg.group != "docker";
+        message = ''
+          Setting the primary group to 'docker' will cause files, such as those generated
+          by 'services.traefik.routing.extraFiles', to be owned by the group 'docker', which
+          may be a security risk. Use 'services.traefik.supplementaryGroups' instead.
+        '';
+      }
+      {
+        assertion = (lib.collect (val: val == { })) cfg.install.settings == [ ];
+        message = ''
+          `services.traefik.install.settings` contains empty attribute sets, which are now reserved for filtering unset typed options.
+          Instead of e.g. `services.traefik.install.settings.api = {};`, use `services.traefik.install.settings.api = true;`
+        '';
+      }
+    ];
+
+    warnings =
+      optional (!(builtins.elem "docker" cfg.supplementaryGroups -> config.virtualisation.docker.enable))
+        "'services.traefik.supplementaryGroups' contains the 'docker' group, but 'virtualisation.docker.enable' is not enabled. If this is intentional, please open an issue notifying the Traefik NixOS module maintainers";
+
+    # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
+    boot.kernel.sysctl = {
+      "net.core.rmem_max" = mkDefault 7500000;
+      "net.core.wmem_max" = mkDefault 7500000;
+    };
 
     systemd.services.traefik = {
-      description = "Traefik web server";
+      description = "Traefik reverse proxy";
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       startLimitIntervalSec = 86400;
       startLimitBurst = 5;
+      unitConfig.Documentation = "https://doc.traefik.io/traefik/";
       serviceConfig = {
         EnvironmentFile = cfg.environmentFiles;
-        ExecStartPre = lib.optional (
-          cfg.environmentFiles != [ ]
-        ) "${pkgs.envsubst}/bin/envsubst -i '${staticConfigFile}' -o '${finalStaticConfigFile}'";
-        ExecStart = "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";
-        Type = "simple";
-        User = "traefik";
+        ExecStart = "${getExe cfg.package} --configfile=${cfg.install.file}";
+        Type = "notify";
+        User = cfg.user;
         Group = cfg.group;
-        Restart = "on-failure";
+        SupplementaryGroups = cfg.supplementaryGroups;
+        Restart = "always";
         AmbientCapabilities = "cap_net_bind_service";
         CapabilityBoundingSet = "cap_net_bind_service";
         NoNewPrivileges = true;
-        LimitNPROC = 64;
+        TasksMax = 64;
         LimitNOFILE = 1048576;
         PrivateTmp = true;
         PrivateDevices = true;
         ProtectHome = true;
-        ProtectSystem = "full";
+        ProtectSystem = "strict";
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
         ReadWritePaths = [ cfg.dataDir ];
+        ReadOnlyPaths = optional (cfg.routing.dir != null) cfg.routing.dir;
         RuntimeDirectory = "traefik";
         RuntimeDirectoryMode = "0700";
         WorkingDirectory = cfg.dataDir;
+        WatchdogSec = "1s";
       };
     };
 
-    users.users.traefik = {
-      group = "traefik";
-      home = cfg.dataDir;
-      createHome = true;
-      isSystemUser = true;
+    systemd.tmpfiles.settings."10-traefik" = mkMerge [
+      (mkIf (cfg.user == "traefik" || cfg.group == "traefik") {
+        ${cfg.dataDir}.d = {
+          user = mkIf (cfg.user == "traefik") cfg.user;
+          group = mkIf (cfg.group == "traefik") cfg.group;
+          mode = "0770";
+        };
+      })
+      (mkIf (cfg.routing.dir != null && (cfg.user == "traefik" || cfg.group == "traefik")) {
+        ${cfg.routing.dir}.d = {
+          user = mkIf (cfg.user == "traefik") cfg.user;
+          group = mkIf (cfg.group == "traefik") cfg.group;
+          # Traefik doesn't need write perms on this, only read/execute. Global read isn't a security risk
+          # because the files that are linked within are already in /nix/store
+          mode = "0555";
+        };
+      })
+      (mkIf (cfg.routing.dir != null) (
+        {
+          # Remove previous declarative routing configuration files
+          "${cfg.routing.dir}/__nixos-*".r = { };
+        }
+        // (mapAttrs' (
+          name: value:
+          nameValuePair "${cfg.routing.dir}/__nixos-${name}.yml" {
+            "L+".argument = toString (json.generate name value.settings);
+          }
+        ) cfg.routing.extraFiles)
+      ))
+    ];
+
+    users = {
+      users = mkIf (cfg.user == "traefik") {
+        traefik = {
+          inherit (cfg) group;
+          isSystemUser = true;
+        };
+      };
+      groups = mkIf (cfg.group == "traefik") { traefik = { }; };
     };
+  };
 
-    users.groups.traefik = { };
+  meta = {
+    maintainers = with lib.maintainers; [
+      jackr
+      therealgramdalf
+    ];
+    doc = ./traefik.md;
   };
 }
diff --git a/nixos/tests/traefik.nix b/nixos/tests/traefik.nix
index e647528dae50..fb39f927cbb1 100644
--- a/nixos/tests/traefik.nix
+++ b/nixos/tests/traefik.nix
@@ -1,107 +1,225 @@
 # Test Traefik as a reverse proxy of a local web service
 # and a Docker container.
-{ pkgs, ... }:
+{ lib, ... }:
 {
   name = "traefik";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ joko ];
+  meta = with lib.maintainers; {
+    maintainers = [
+      joko
+      jackr
+      therealgramdalf
+    ];
   };
 
-  nodes = {
-    client =
-      { config, pkgs, ... }:
+  # Debugging
+  # To view the configuration of a container, load nixpkgs into `nix repl` and access
+  # `outputs.legacyPackages.x86_64-linux.nixosTests.traefik.containers.<name>.config`
+
+  # Prevent devnet being enabled automatically by declaring both nodes and containers in the same test
+  # since this feature isn't enabled on nixpkgs infrastructure
+  requiredFeatures.devnet = lib.mkForce false;
+
+  defaults = {
+    services.traefik.install.settings = {
+      global = {
+        checkNewVersion = false;
+        sendAnonymousUsage = false;
+      };
+
+      entryPoints."web".address = ":80";
+    };
+
+    networking.firewall.allowedTCPPorts = [ 80 ];
+  };
+
+  containers = {
+    # Central client
+    # This emulates a network request coming in to the server over the network, rather than
+    # routing everything through localhost. #defenseindepth.
+    "client" =
+      { pkgs, ... }:
       {
         environment.systemPackages = [ pkgs.curl ];
       };
-    traefik =
-      { config, pkgs, ... }:
+
+    # Reusable http server
+    # Note that this doesn't cover the case of proxying a service hosted on the same machine through localhost,
+    # that could be added to the docker test without much overhead
+    "simplehttp" =
+      { pkgs, ... }:
       {
-        virtualisation.oci-containers = {
-          backend = "docker";
-          containers.nginx = {
-            extraOptions = [
-              "-l"
-              "traefik.enable=true"
-              "-l"
-              "traefik.http.routers.nginx.entrypoints=web"
-              "-l"
-              "traefik.http.routers.nginx.rule=Host(`nginx.traefik.test`)"
-            ];
-            image = "nginx-container";
-            imageStream = pkgs.dockerTools.examples.nginxStream;
-          };
+        systemd.services.simplehttp = {
+          script = "${pkgs.python3}/bin/python -m http.server 80";
+          serviceConfig.Type = "simple";
+          wantedBy = [ "multi-user.target" ];
         };
+      };
 
-        networking.firewall.allowedTCPPorts = [ 80 ];
+    # Test objectives:
+    # - Declarative install/routing configuration through routing.settings (is this actually being loaded by traefik?)
+    # - Auto merge of dangling `routing.extraFiles` (has the merge logic been foiled somehow?)
+    #   - Do multiple extraFiles get merged properly (without overwriting eachother)
+    "declare" = {
+      services.traefik = {
+        enable = true;
+        routing.settings = {
+          http.routers."declarativehttp" = {
+            rule = "Host(`declarativehttp.declare`)";
+            entryPoints = [ "web" ];
+            service = "declarativehttp";
+          };
 
-        services.traefik = {
-          enable = true;
+          http.services."declarativehttp".loadBalancer.servers = [
+            {
+              url = "http://simplehttp";
+            }
+          ];
+        };
 
-          dynamicConfigOptions = {
-            http.routers.simplehttp = {
-              rule = "Host(`simplehttp.traefik.test`)";
+        routing.extraFiles = {
+          "extrahttp1".settings = {
+            http.routers."extrahttp1" = {
+              rule = "Host(`extrahttp1.declare`)";
               entryPoints = [ "web" ];
-              service = "simplehttp";
+              service = "extrahttp1";
             };
 
-            http.services.simplehttp = {
-              loadBalancer.servers = [
-                {
-                  url = "http://127.0.0.1:8000";
-                }
-              ];
+            http.services."extrahttp1".loadBalancer.servers = [
+              {
+                url = "http://simplehttp";
+              }
+            ];
+          };
+          "extrahttp2".settings = {
+            http.routers."extrahttp2" = {
+              rule = "Host(`extrahttp2.declare`)";
+              entryPoints = [ "web" ];
+              service = "extrahttp2";
             };
+
+            http.services."extrahttp2".loadBalancer.servers = [
+              {
+                url = "http://simplehttp";
+              }
+            ];
           };
+        };
 
-          staticConfigOptions = {
-            global = {
-              checkNewVersion = false;
-              sendAnonymousUsage = false;
+      };
+    };
+
+    # Test objectives:
+    # - Ensure that `routing.extraFiles` are being:
+    #   - generated
+    #   - loaded by traefik
+    #   - given the correct permissions in the simple case of `user == traefik` and `group == traefik`
+    "extra" = {
+      services.traefik = {
+        enable = true;
+
+        routing = {
+          dir = "/etc/traefik/routing";
+
+          extraFiles."extrahttp".settings = {
+            http.routers."extrahttp" = {
+              rule = "Host(`extrahttp.extra`)";
+              entryPoints = [ "web" ];
+              service = "extrahttp";
             };
 
-            entryPoints.web.address = ":\${HTTP_PORT}";
-
-            providers.docker.exposedByDefault = false;
+            http.services."extrahttp".loadBalancer.servers = [
+              {
+                url = "http://simplehttp";
+              }
+            ];
           };
-          environmentFiles = [
-            (pkgs.writeText "traefik.env" ''
-              HTTP_PORT=80
-            '')
-          ];
         };
+      };
+    };
+  };
 
-        systemd.services.simplehttp = {
-          script = "${pkgs.python3}/bin/python -m http.server 8000";
-          serviceConfig.Type = "simple";
-          wantedBy = [ "multi-user.target" ];
-        };
+  # Test objectives:
+  # - Ensure that `providers.docker` functions as intended in the simplest case:
+  #   - labels are parsed by `traefik`
+  #   - networking between containers and the traefik daemon is functional
+  # - If no `routing` configuration is defined, the default logic of install options do not error
+  # Note that to [@therealgramdalf's] knowledge, this setup relies on containers joining the
+  # default network created by docker. I am unsure if this is the case when traefik is running in a container as well.
+  nodes."docker" =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.curl ];
+
+      services.traefik = {
+        enable = true;
+        supplementaryGroups = [ "docker" ];
+        # Prevent traefik from creating a router automatically based on EXPOSE directives in the docker image
+        install.settings.providers.docker.exposedByDefault = false;
+      };
 
-        users.users.traefik.extraGroups = [ "docker" ];
+      virtualisation.oci-containers = {
+        backend = "docker";
+        containers."nginx" = {
+          labels = {
+            "traefik.enable" = "true";
+            # Service is automatically created
+            "traefik.http.routers.nginx.entrypoints" = "web";
+            "traefik.http.routers.nginx.rule" = "Host(`nginx.docker`)";
+          };
+          image = "nginx-container";
+          imageStream = pkgs.dockerTools.examples.nginxStream;
+        };
       };
-  };
+    };
 
   testScript = ''
     start_all()
 
-    traefik.wait_for_unit("docker-nginx.service")
-    traefik.wait_until_succeeds("docker ps | grep nginx-container")
-    traefik.wait_for_unit("simplehttp.service")
-    traefik.wait_for_unit("traefik.service")
-    traefik.wait_for_open_port(80)
-    traefik.wait_for_unit("multi-user.target")
-
     client.wait_for_unit("multi-user.target")
+    simplehttp.wait_for_unit("simplehttp.service")
+    simplehttp.wait_for_open_port(80)
+    simplehttp.wait_for_unit("multi-user.target")
 
-    client.wait_until_succeeds("curl -sSf -H Host:nginx.traefik.test http://traefik/")
+    declare.wait_for_unit("traefik.service")
+    declare.wait_for_open_port(80)
+    declare.wait_for_unit("multi-user.target")
 
-    with subtest("Check that a container can be reached via Traefik"):
-        assert "Hello from NGINX" in client.succeed(
-            "curl -sSf -H Host:nginx.traefik.test http://traefik/"
+    extra.wait_for_unit("traefik.service")
+    extra.wait_for_open_port(80)
+    extra.wait_for_unit("multi-user.target")
+
+    with subtest("Check that the declarative routing configuration works"):
+        assert "Directory listing for " in client.succeed(
+            "curl -sSf -H Host:declarativehttp.declare http://declare/"
+        )
+
+    with subtest("Check that the first auto merged declarative extraFiles routing configuration works"):
+        assert "Directory listing for " in client.succeed(
+            "curl -sSf -H Host:extrahttp1.declare http://declare/"
+        )
+
+    with subtest("Check that the second auto merged declarative extraFiles routing configuration works"):
+        assert "Directory listing for " in client.succeed(
+            "curl -sSf -H Host:extrahttp2.declare http://declare/"
         )
 
-    with subtest("Check that dynamic configuration works"):
+    with subtest("Check that the declarative extraFiles routing configuration works"):
         assert "Directory listing for " in client.succeed(
-            "curl -sSf -H Host:simplehttp.traefik.test http://traefik/"
+            "curl -sSf -H Host:extrahttp.extra http://extra/"
+        )
+
+    docker.wait_for_unit("traefik.service")
+    docker.wait_for_open_port(80)
+    docker.wait_for_unit("docker-nginx.service")
+    docker.wait_until_succeeds("docker ps | grep nginx-container")
+    docker.wait_for_unit("multi-user.target")
+
+    # Not needed?
+    # client.wait_until_succeeds("curl -sSf -H Host:nginx.docker http://docker/")
+
+    with subtest("Check that a docker container can be reached via Traefik"):
+        assert "Hello from NGINX" in docker.succeed(
+            "curl -sSf -H Host:nginx.docker http://127.0.0.1/"
         )
   '';
 }
