From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/traefik: add documentation chapter
Date: Mon, 16 Feb 2026 10:01:44 +0000
Message-ID: <490985.patch.d849b27b2de7@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985/commits/d849b27b2de74dcf955496e98a8e3473d78f3eb7
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/doc/manual/redirects.json               |  24 ++++
 nixos/modules/services/web-servers/traefik.md | 119 ++++++++++++++++++
 .../modules/services/web-servers/traefik.nix  |  11 +-
 3 files changed, 150 insertions(+), 4 deletions(-)
 create mode 100644 nixos/modules/services/web-servers/traefik.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 6e8a587f02c4..e271b3f455e5 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -250,6 +250,30 @@
   "sec-nixos-test-vms-vs-containers": [
     "index.html#sec-nixos-test-vms-vs-containers"
   ],
+  "module-services-traefik": [
+    "index.html#module-services-traefik"
+  ],
+  "module-services-traefik-environment": [
+    "index.html#module-services-traefik-environment"
+  ],
+  "module-services-traefik-plugins": [
+    "index.html#module-services-traefik-plugins"
+  ],
+  "module-services-traefik-plugins-custom": [
+    "index.html#module-services-traefik-plugins-custom"
+  ],
+  "module-services-traefik-usage": [
+    "index.html#module-services-traefik-usage"
+  ],
+  "module-services-traefik-usage-dynamic": [
+    "index.html#module-services-traefik-usage-routing"
+  ],
+  "module-services-traefik-usage-static": [
+    "index.html#module-services-traefik-usage-install"
+  ],
+  "module-services-traefik-migrating-to-26.11": [
+    "index.html#module-services-traefik-migrating-to-26.11"
+  ],
   "sec-override-nixos-test": [
     "index.html#sec-override-nixos-test"
   ],
diff --git a/nixos/modules/services/web-servers/traefik.md b/nixos/modules/services/web-servers/traefik.md
new file mode 100644
index 000000000000..1ce5c68c2eff
--- /dev/null
+++ b/nixos/modules/services/web-servers/traefik.md
@@ -0,0 +1,119 @@
+# Traefik {#module-services-traefik}
+
+[Traefik][upstream-1] is an open-source, cloud-native reverse proxy that
+can be configured in NixOS using the {option}`services.traefik` option set.
+
+## Basic Usage {#module-services-traefik-usage}
+
+A key feature of Traefik is that the reverse proxy configuration is split into
+two: a **install configuration** that requires Traefik to be restarted in order
+to update it, and a **routing configuration** that can change without a need to
+restart the server. The [upstream documentation][upstream-2] has a detailed
+overview on the difference between both configuration types.
+
+### install Configuration {#module-services-traefik-usage-install}
+
+The install configuration is controlled by the {option}`services.traefik.install`
+option set.
+
+- The {option}`services.traefik.install.file` option allows you to pass a path to
+  a file containing a Traefik configuration.
+
+- The {option}`services.traefik.install.settings` option instead allows you to
+  declare the Traefik configuration directly in the NixOS configuration, using
+  the usual Nix syntax.
+
+### routing Configuration {#module-services-traefik-usage-routing}
+
+The routing configuration has a similar option set to the install configuration,
+but it also has the {option}`services.traefik.routing.dir` option, which allows
+you to define a directory containing several Traefik routing configuration files.
+
+## Plugins {#module-services-traefik-plugins}
+
+When using the structured `settings` configuration options, the Traefik module
+supports [plugins][upstream-3]. Plugins in Traefik are an additional routing
+configuration source and can programatically set up routes and proxies.
+
+The {option}`services.traefik.plugins` option takes in a list of derivations
+that contain Traefik plugins. Some plugins are available in the package set, and
+can be called directly from `pkgs`. The example below sets up `geoblock`, a
+Traefik plugin that blocks connections from a given list of countries based on
+the client's IP address, to block all connections not coming from the Netherlands.
+
+```nix
+{
+  services.traefik = {
+    plugins = with pkgs; [ geoblock ];
+    install.settings.entryPoints.websecure.http.middlewares = "my-geoblock";
+    routing.settings.http.middlewares.my-geoblock.plugin.geoblock.countries = [ "NL" ];
+  };
+}
+```
+
+### Custom Plugins {#module-services-traefik-plugins-custom}
+
+Plugins that are not currently packaged in Nixpkgs can also be added to the
+{option}`services.traefik.plugins` option after being built with the
+`fetchTraefikPlugin` builder. See the [Nixpkgs manual section on
+`fetchTraefikPlugin`][fetcher] for more information on the available options.
+
+```nix
+{
+  services.traefik.plugins = [
+    (pkgs.fetchTraefikPlugin {
+      plugin = "example";
+      owner = "example-author";
+      version = "1.0.0";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    })
+  ];
+}
+```
+
+For plugins not found in `plugins.traefik.io`, simply use the
+[`lib.fileset.toSource` library function][fileset] to build a derivation from a path to a
+local plugin. The module will generate a warning mentioning that the local plugin
+may be misconfigured, but it can be safely ignored, or removed by updating the
+derivation to include the `_isTraefikPlugin` attribute.
+
+```nix
+{
+  services.traefik.plugins = [
+    (
+      (lib.fileset.toSource {
+        root = ./my-plugin;
+        fileset = ./my-plugin;
+      })
+      # Supress Traefik module warning.
+      # Don't forget to ensure that ./my-plugin has an appropriate
+      # directory structure as expected by Traefik.
+      // {
+        _isTraefikPlugin = true;
+      }
+    )
+  ];
+}
+```
+
+## Environment Files {#module-services-traefik-environment}
+
+Although the Traefik module offers the {option}`services.traefik.environmentFiles`
+option to set up environment files for the running server, *it is not recommended
+to use them as install configuration sources*. The environment files are intended
+to provision secrets for ACME/Let's Encrypt and other certificate setups.
+
+See the [upstream documentation][upstream-4] for more information on passing
+ACME secrets for setting up DNS-01 challenges.
+
+
+[fetcher]: https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-fetchers-fetchtraefikplugin
+[fileset]: https://nixos.org/manual/nixpkgs/stable/#function-library-lib.fileset.toSource
+[upstream-1]: https://traefik.io
+[upstream-2]: https://doc.traefik.io/traefik/getting-started/configuration-overview
+[upstream-3]: https://plugins.traefik.io/plugins
+[upstream-4]: https://doc.traefik.io/traefik/https/acme/#providers
+
+## Migrating to 26.11 {#module-services-traefik-migrating-to-26.11}
+
+The Traefik module now features new ways to deploy the routing and install configuration files. Move your existing declarative install and routing configurations to `services.traefik.install.settings` and `services.traefik.routing.files."my-application".settings` respectively. The `services.traefik.routing.settings` option is available for a simpler migration without needing to define a filename like `my-application`, but this option will be removed in NixOS 27.05. The option to use `EnvSubst` to substitute environment variables has been removed, as using environment variables to store secrets is already supported by the {option}`services.traefik.environmentFiles`.
diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 6c2cfa123a67..11ced78856fc 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -555,8 +555,11 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [
-    jackr
-    therealgramdalf
-  ];
+  meta = {
+    maintainers = with lib.maintainers; [
+      jackr
+      therealgramdalf
+    ];
+    doc = ./traefik.md;
+  };
 }
