From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] casdoor: init at 4.27.1, add nixos module
Date: Wed, 04 Nov 2026 04:51:27 +0000
Message-ID: <582989.patch.1027a93202b8@nixpkgs.nixlore.dev>
In-Reply-To: <582989@nixpkgs.nixlore.dev>
References: <582989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582989/commits/1027a93202b8cf21fa7874eac3de4717d1509796
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: AI Special Model IT-ZONE/Abracadabra version 0.0.00000001
---
 maintainers/maintainer-list.nix               |   6 +
 nixos/doc/manual/redirects.json               |  27 +
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/casdoor.md    | 223 ++++++
 nixos/modules/services/web-apps/casdoor.nix   | 649 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/casdoor.nix                       | 187 +++++
 pkgs/by-name/ca/casdoor-cli/package.nix       |  54 ++
 pkgs/by-name/ca/casdoor/package.nix           | 250 +++++++
 10 files changed, 1400 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/casdoor.md
 create mode 100644 nixos/modules/services/web-apps/casdoor.nix
 create mode 100644 nixos/tests/casdoor.nix
 create mode 100644 pkgs/by-name/ca/casdoor-cli/package.nix
 create mode 100644 pkgs/by-name/ca/casdoor/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 464d476a7772..26e9884f4c0a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26877,6 +26877,12 @@
     githubId = 5791019;
     name = "Jiuyang Liu";
   };
+  ser = {
+    email = "nixos-github@random.re";
+    github = "ser";
+    githubId = 231537;
+    name = "ᎠᎡ. Ѕϵrgϵ Ѵictor";
+  };
   Sereja313 = {
     name = "Sergey Gulin";
     github = "Sereja313";
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 43b151b88bbe..3510b9166cc6 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,31 @@
 {
+  "module-services-casdoor": [
+    "index.html#module-services-casdoor"
+  ],
+  "module-services-casdoor-database": [
+    "index.html#module-services-casdoor-database"
+  ],
+  "module-services-casdoor-extra-configuration": [
+    "index.html#module-services-casdoor-extra-configuration"
+  ],
+  "module-services-casdoor-initial-data": [
+    "index.html#module-services-casdoor-initial-data"
+  ],
+  "module-services-casdoor-ldap-radius": [
+    "index.html#module-services-casdoor-ldap-radius"
+  ],
+  "module-services-casdoor-quickstart": [
+    "index.html#module-services-casdoor-quickstart"
+  ],
+  "module-services-casdoor-redis": [
+    "index.html#module-services-casdoor-redis"
+  ],
+  "module-services-casdoor-reverse-proxy": [
+    "index.html#module-services-casdoor-reverse-proxy"
+  ],
+  "module-services-casdoor-web-console": [
+    "index.html#module-services-casdoor-web-console"
+  ],
   "module-services-jellystat": [
     "index.html#module-services-jellystat"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d0d80e9e2ce3..c2c9e3449a49 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -232,6 +232,8 @@
 
 - [Grimmory](https://grimmory.org/), a self-hosted library for your ebooks, comics, and audiobooks. Available as [services.grimmory](#opt-services.grimmory.enable).
 
+- [Casdoor](https://casdoor.org), an open-source identity and access management (IAM) / single-sign-on (SSO) platform. Available as [services.casdoor](#opt-services.casdoor.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8875a29a26dc..31d28317063c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1702,6 +1702,7 @@
   ./services/web-apps/bulwark.nix
   ./services/web-apps/c2fmzq-server.nix
   ./services/web-apps/calibre-web.nix
+  ./services/web-apps/casdoor.nix
   ./services/web-apps/changedetection-io.nix
   ./services/web-apps/chhoto-url.nix
   ./services/web-apps/cloudlog.nix
diff --git a/nixos/modules/services/web-apps/casdoor.md b/nixos/modules/services/web-apps/casdoor.md
new file mode 100644
index 000000000000..30945d8cb945
--- /dev/null
+++ b/nixos/modules/services/web-apps/casdoor.md
@@ -0,0 +1,223 @@
+# Casdoor {#module-services-casdoor}
+
+Casdoor is an open-source identity and access management (IAM) / single
+sign-on server. It speaks OAuth 2.0, OIDC, SAML 2.0, CAS, LDAP, SCIM 2.0 and
+WebAuthn, and it ships a web console for managing organizations, applications,
+users, providers and permissions.
+
+## Quickstart {#module-services-casdoor-quickstart}
+
+The following configuration starts Casdoor on port 8000, backed by a SQLite
+database in the service's state directory:
+
+```nix
+{
+  services.casdoor = {
+    enable = true;
+    settings.origin = "http://localhost:8000";
+  };
+}
+```
+
+The configuration of the server itself lives under
+{option}`services.casdoor.settings`, which mirrors the keys of the upstream
+configuration file. The options that control the module rather than the
+server, such as {option}`services.casdoor.port`,
+{option}`services.casdoor.package` or
+{option}`services.casdoor.environmentFile`, stay at the top level.
+
+Casdoor always listens on all interfaces and has no option to bind only to
+localhost. The firewall is closed by default, so only local clients can reach
+the service until the port is opened or a reverse proxy is put in front of it.
+
+The built-in account is `admin` in the `built-in` organization. If no password
+is configured, Casdoor starts with an empty password for that account and the
+first visitor to the welcome page can set it. Either set the password
+explicitly or complete the welcome flow immediately after the first start:
+
+```nix
+{
+  services.casdoor.settings.initAdminPassword = "a-long-passphrase";
+}
+```
+
+The value of {option}`services.casdoor.settings.initAdminPassword` is passed
+through systemd's environment, so it is visible in the Nix store and to local
+users. In production, put `initAdminPassword=...` in a root-readable
+environment file and set {option}`services.casdoor.environmentFile` instead:
+
+```nix
+{
+  services.casdoor.environmentFile = "/run/secrets/casdoor.env";
+}
+```
+
+Casdoor derives the URLs in its OAuth and OIDC responses from the `Host`
+header of the request. When the instance is reachable under a public name,
+that name has to be given in {option}`services.casdoor.settings.origin`, and
+the instance has to be served over HTTPS.
+
+## Behind a reverse proxy {#module-services-casdoor-reverse-proxy}
+
+When the console is served through nginx, the proxy has to pass the original
+`Host` header along, otherwise Casdoor builds URLs pointing at the internal
+address:
+
+```nix
+{
+  services.casdoor = {
+    enable = true;
+    settings.origin = "https://casdoor.example.com";
+  };
+
+  services.nginx = {
+    enable = true;
+    virtualHosts."casdoor.example.com" = {
+      serverName = "casdoor.example.com";
+      locations."/" = {
+        proxyPass = "http://127.0.0.1:8000";
+        extraConfig = ''
+          proxy_set_header Host $host;
+          proxy_set_header X-Forwarded-Proto $scheme;
+        '';
+      };
+    };
+  };
+}
+```
+
+## Using an external database {#module-services-casdoor-database}
+
+SQLite is convenient, but it only supports a single instance. For a setup
+with MySQL, PostgreSQL or Microsoft SQL Server, set the driver and the
+connection string:
+
+```nix
+{
+  services.casdoor = {
+    enable = true;
+    createDatabase = true;
+    settings = {
+      driverName = "postgres";
+      dataSourceName = "user=casdoor host=localhost dbname=casdoor";
+      dbName = "casdoor";
+    };
+  };
+}
+```
+
+`dataSourceName` is required for every driver except SQLite. For SQL Server,
+use the driver name `mssql`. The `createDatabase` option is only supported by
+the MySQL and PostgreSQL drivers. If the connection string contains a
+password, put it in {option}`services.casdoor.environmentFile` rather than in
+`dataSourceName`, because option values are stored in the Nix store. When
+{option}`services.casdoor.environmentFile` is set, it satisfies the
+`dataSourceName` requirement on its own, because the file can provide the
+`dataSourceName` variable:
+
+```nix
+{
+  services.casdoor = {
+    enable = true;
+    settings = {
+      driverName = "postgres";
+      dbName = "casdoor";
+    };
+    environmentFile = "/run/secrets/casdoor.env";
+  };
+}
+```
+
+The environment file then holds the connection string:
+
+```bash
+dataSourceName=user=casdoor password=secret host=localhost dbname=casdoor
+```
+
+Casdoor reads its configuration from the environment first and only falls
+back to its configuration file, so the connection string in the environment
+file takes precedence over the `dataSourceName` option. The module accepts
+either way of setting it, so no placeholder has to be put into the option.
+
+## Running more than one instance {#module-services-casdoor-redis}
+
+Casdoor stores sessions in files below its working directory when no Redis
+server is configured, which does not work with more than one replica. Point
+{option}`services.casdoor.settings.redisEndpoint` at a Redis server in that
+case.
+
+## Initial data {#module-services-casdoor-initial-data}
+
+{option}`services.casdoor.settings.initDataFile` can point at a JSON or YAML
+file with initial objects. The file has to be readable by the Casdoor user and
+is not modified by Casdoor. It is applied on startup and, when
+{option}`services.casdoor.settings.initDataWatchInterval` is greater than zero,
+checked periodically for changes.
+
+By default, existing objects are deleted and recreated from the file. With
+{option}`services.casdoor.settings.initDataMerge` enabled, existing objects
+are merged with the data from the file instead, and masked secrets are
+preserved.
+
+## LDAP and RADIUS listeners {#module-services-casdoor-ldap-radius}
+
+Besides the HTTP API, Casdoor starts an LDAP listener on port 389, an LDAPS
+listener on port 636 and a RADIUS listener on port 1812. All of them listen on
+all interfaces. {option}`services.casdoor.openFirewall` only opens the HTTP
+port, not these additional ports.
+
+Set {option}`services.casdoor.settings.ldapServerPort` or
+{option}`services.casdoor.settings.ldapsServerPort` to zero if the
+corresponding listener is not needed. The RADIUS listener cannot be disabled:
+setting {option}`services.casdoor.settings.radiusServerPort` to zero makes it
+bind an ephemeral port instead. Change
+{option}`services.casdoor.settings.radiusSecret` from its default before
+exposing the RADIUS listener.
+
+## Customising the web console {#module-services-casdoor-web-console}
+
+The web console is pre-built and shipped as part of the Casdoor package. Two
+options change what it contains.
+
+{option}`services.casdoor.customFooter` replaces the "Powered by Casdoor" line
+at the bottom of the console with an HTML fragment:
+
+```nix
+{
+  services.casdoor.customFooter = "<span>Powered by <a href=\"https://example.com\">Example</a></span>";
+}
+```
+
+The value is inserted as markup, not as text, so it can contain links and
+other HTML. Do not put untrusted input into it.
+
+{option}`services.casdoor.showCloudPromotion` controls whether the links to
+Casdoor Cloud are shown in the console. It defaults to `false`.
+
+Both options are compiled into the package, so changing them replaces the
+whole Casdoor package in the store. The backend can override
+`showCloudPromotion` at runtime through its global settings, in which case the
+runtime value wins over the one set here.
+
+## Additional configuration {#module-services-casdoor-extra-configuration}
+
+Every key that Casdoor reads through its configuration loader can be set
+through {option}`services.casdoor.extraConfig`. Values are passed as strings
+and are applied before the options under
+{option}`services.casdoor.settings`, so those options take precedence.
+Secrets placed here are visible in the Nix store; prefer
+{option}`services.casdoor.environmentFile` for those.
+For example, to configure WebAuthn:
+
+```nix
+{
+  services.casdoor.extraConfig = {
+    webAuthnRpId = "casdoor.example.com";
+    webAuthnRpOrigins = "https://casdoor.example.com";
+  };
+}
+```
+
+Settings that are left empty are not passed to the server at all, so the
+values from the upstream configuration file stay in effect. A setting that is
+set, even to an empty string, replaces the value from the file.
diff --git a/nixos/modules/services/web-apps/casdoor.nix b/nixos/modules/services/web-apps/casdoor.nix
new file mode 100644
index 000000000000..969c92877c89
--- /dev/null
+++ b/nixos/modules/services/web-apps/casdoor.nix
@@ -0,0 +1,649 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.casdoor;
+
+  defaultUser = "casdoor";
+  defaultGroup = "casdoor";
+
+  settings = cfg.settings;
+
+  # Casdoor only knows how to create a database with "CREATE DATABASE", which
+  # SQLite and SQL Server do not support. Passing the flag with those drivers
+  # makes the server panic on startup, so it is only passed where it works.
+  createDatabase =
+    cfg.createDatabase
+    && lib.elem settings.driverName [
+      "mysql"
+      "postgres"
+    ];
+
+  # The settings of the web console are compiled into the package, so they are
+  # applied by building the package with different attributes.
+  package = cfg.package.overrideAttrs (prev: {
+    customFooter = cfg.customFooter;
+    showCloudPromotion = cfg.showCloudPromotion;
+  });
+
+  # Casdoor reads its configuration from the environment first and only falls
+  # back to its configuration file, so all settings are passed as environment
+  # variables. The values have to be strings, so the typed options are
+  # converted here.
+  #
+  # Two details matter:
+  #
+  #   - Booleans need special care. Casdoor only reads a setting as true when
+  #     the string is exactly "true", so "1" and "yes" are not accepted.
+  #
+  #   - Settings that are empty are left out of the environment entirely.
+  #     Casdoor uses the environment value even when it is empty, so passing
+  #     "originFrontend=" would override the value from the configuration file
+  #     with an empty string. Leaving the setting out keeps the value from the
+  #     configuration file, which is the upstream default.
+  environment = lib.mapAttrs (
+    _: value: if lib.isBool value then lib.boolToString value else toString value
+  ) (lib.filterAttrs (_: value: value != null && value != "") settings);
+in
+{
+  meta.doc = ./casdoor.md;
+
+  options.services.casdoor = {
+    enable = lib.mkEnableOption "Casdoor, an identity and access management server";
+
+    package = lib.mkPackageOption pkgs "casdoor" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = defaultUser;
+      description = ''
+        The user to run Casdoor as. If this is the default value, the user
+        will be created as a system user.
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = defaultGroup;
+      description = ''
+        The group to run Casdoor as. If this is the default value, the group
+        will be created as a system group.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8000;
+      description = "The port Casdoor listens on.";
+    };
+
+    createDatabase = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to create the database if it does not exist yet. This only
+        works with the MySQL and PostgreSQL drivers. It is ignored for the
+        other drivers, because they either create the database implicitly or
+        do not support "CREATE DATABASE" at all.
+      '';
+    };
+
+    # Web console
+
+    customFooter = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      example = "<span>Powered by <a href=\"https://example.com\">Example</a></span>";
+      description = ''
+        An HTML fragment that replaces the "Powered by Casdoor" line in the
+        footer of the web console. It is inserted into the page as markup, so
+        it can contain links and images. Leave it empty to keep the upstream
+        footer.
+
+        This is compiled into the web console when the package is built, so
+        changing it replaces the whole Casdoor package instead of only
+        reconfiguring the service.
+      '';
+    };
+
+    showCloudPromotion = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether the web console shows the entries that advertise the hosted
+        Casdoor Cloud offering. They are hidden by default.
+
+        The backend can turn them off as well, and its answer overrides this
+        option at runtime, so this only sets the default that is used until
+        the backend has answered.
+
+        This is compiled into the web console when the package is built, so
+        changing it replaces the whole Casdoor package instead of only
+        reconfiguring the service.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/casdoor.env";
+      description = ''
+        Path to an environment file read by systemd for the Casdoor service.
+        Use it for secrets such as `initAdminPassword`, `dataSourceName` and
+        database passwords instead of the corresponding options, which pass
+        their values through the Nix store. The file is loaded by systemd as
+        root, so it can be readable by root only; values from this file
+        override the service environment.
+
+        Setting this option also satisfies the requirement that
+        {option}`services.casdoor.settings.dataSourceName` be set, because the
+        file can provide it as the `dataSourceName` variable.
+      '';
+    };
+
+    extraConfig = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          webAuthnRpId = "example.com";
+          webAuthnRpOrigins = "https://example.com";
+        }
+      '';
+      description = ''
+        Additional Casdoor configuration options, as a mapping from the
+        configuration key to its value. Every key that Casdoor reads through
+        its configuration loader is accepted, see {file}`conf/app.conf` in the
+        Casdoor source tree for examples. Values are passed as strings and are
+        applied before the options under
+        {option}`services.casdoor.settings`, so the dedicated options take
+        precedence. Secrets placed here are visible in the Nix store; prefer
+        {option}`services.casdoor.environmentFile` for those.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open {option}`services.casdoor.port` in the firewall. The
+        LDAP and RADIUS ports are not opened by this option.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule (
+        { ... }: {
+          options = {
+            # Database
+
+            driverName = lib.mkOption {
+              type = lib.types.enum [
+                "mysql"
+                "postgres"
+                "sqlite"
+                "sqlite3"
+                "mssql"
+              ];
+              default = "sqlite";
+              description = ''
+                The database driver to use. "sqlite" and "sqlite3" need no
+                database server and store the data in a file below the state
+                directory, which is a good fit for small installations and for
+                testing. Use "mysql", "postgres" or "mssql" (Microsoft SQL
+                Server) for anything that has to scale.
+              '';
+            };
+
+            dataSourceName = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              description = ''
+                The database connection string. Its format depends on
+                {option}`services.casdoor.settings.driverName`, for example
+                "root:password@tcp(localhost:3306)/" for MySQL or
+                "user=casdoor password=secret host=localhost dbname=casdoor" for
+                PostgreSQL. It is required for every driver except SQLite; the
+                module refuses to evaluate when it is empty for another driver
+                and no other source provides it. If the string contains a
+                password, prefer {option}`services.casdoor.environmentFile` so it
+                does not end up in the Nix store.
+
+                The connection string can also be set in the file referenced by
+                {option}`services.casdoor.environmentFile`, as
+                "dataSourceName=...". Casdoor reads it from the environment
+                first, so the file takes precedence over this option.
+              '';
+            };
+
+            dbName = lib.mkOption {
+              type = lib.types.str;
+              default = "casdoor";
+              description = "The name of the database to use.";
+            };
+
+            tableNamePrefix = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              description = ''
+                A prefix for the names of the database tables. Leave it empty to
+                use the upstream names.
+              '';
+            };
+
+            # Cache
+
+            redisEndpoint = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              description = ''
+                The address of the Redis server to use for caching and for the
+                session store, for example "localhost:6379". It is required when
+                running more than one Casdoor replica, because the replicas have
+                to share their sessions. Leave it empty to use the built-in
+                file-based session store, which does not work with more than one
+                replica.
+
+                Several addresses can be given, separated by semicolons, to use
+                Redis Cluster. A single address can carry the pool size, the
+                password and the database number after commas, for example
+                "localhost:6379,10,secret,1".
+              '';
+            };
+
+            # Session and behaviour
+
+            sessionCookieLifeTime = lib.mkOption {
+              type = lib.types.int;
+              default = 30 * 24 * 60 * 60;
+              description = ''
+                The lifetime of the session cookie in seconds. The default is 30
+                days.
+              '';
+            };
+
+            inactiveTimeoutMinutes = lib.mkOption {
+              type = lib.types.int;
+              default = 0;
+              description = ''
+                How long a user may be inactive before their session is
+                invalidated, in minutes. Zero disables the timeout.
+              '';
+            };
+
+            defaultLanguage = lib.mkOption {
+              type = lib.types.str;
+              default = "en";
+              description = "The default language of the web console.";
+            };
+
+            forceLanguage = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              description = ''
+                Force the web console to always use this language, regardless of
+                the language the browser asks for. Leave it empty to let the
+                browser decide.
+              '';
+            };
+
+            defaultApplication = lib.mkOption {
+              type = lib.types.str;
+              default = "app-built-in";
+              description = ''
+                The application that is opened by default in the web console.
+              '';
+            };
+
+            isDemoMode = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to run in demo mode. In demo mode the web console is
+                read-only and the theme showcase is shown. Never enable this in
+                production.
+              '';
+            };
+
+            initAdminPassword = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
+              default = null;
+              description = ''
+                The password to set for the built-in "admin" account on the first
+                start. When null, Casdoor creates the account with an empty
+                password and the first visitor to the welcome page can claim it,
+                so either set this option or complete the welcome flow
+                immediately after the first start.
+
+                This value is passed through the systemd environment, which makes
+                it visible in the Nix store and to local users. In production,
+                put `initAdminPassword=...` in a root-readable environment file
+                and set {option}`services.casdoor.environmentFile` instead.
+              '';
+            };
+
+            initDataFile = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              description = ''
+                Path to a JSON or YAML file with the initial objects, applied on
+                startup. The file has to be readable by the Casdoor user and is
+                not modified by Casdoor. See
+                <https://casdoor.org/docs/deployment/data-initialization>.
+              '';
+            };
+
+            initDataMerge = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to update existing objects from
+                {option}`services.casdoor.settings.initDataFile` instead of
+                deleting and recreating them. When enabled, objects that already
+                exist are merged with the data from the file and masked secrets
+                are preserved. The file itself is not written back.
+              '';
+            };
+
+            initDataNewOnly = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to only create objects that do not exist yet, leaving
+                existing ones untouched.
+              '';
+            };
+
+            initDataWatchInterval = lib.mkOption {
+              type = lib.types.int;
+              default = 0;
+              description = ''
+                How often to check
+                {option}`services.casdoor.settings.initDataFile` for changes, in
+                seconds. Zero disables the check. The file is only watched when
+                {option}`services.casdoor.settings.initDataFile` is set.
+              '';
+            };
+
+            logPostOnly = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = ''
+                Whether to log only POST requests instead of every request. This
+                is the upstream default.
+              '';
+            };
+
+            showSql = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to log every SQL statement. This leaks user data into
+                the log, so leave it disabled outside of debugging.
+              '';
+            };
+
+            enableGzip = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = "Whether to compress responses with gzip.";
+            };
+
+            enableErrorMask = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to mask the details of internal errors in the responses
+                of the API.
+              '';
+            };
+
+            disableUpgrade = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether to disable the check for a new Casdoor release. The check
+                is enabled by default; set this to true to avoid contacting the
+                update server from every instance.
+              '';
+            };
+
+            # Web console
+
+            origin = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              description = ''
+                The public URL of this Casdoor instance, for example
+                "https://casdoor.example.com". It is used to build the URLs in
+                the OAuth and OIDC responses, so it has to match the address the
+                browser uses. Leaving it empty makes Casdoor derive the issuer
+                from the request's Host header.
+              '';
+            };
+
+            originFrontend = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              description = ''
+                The public URL of the web console, if it is served from a
+                different address than the API.
+              '';
+            };
+
+            staticBaseUrl = lib.mkOption {
+              type = lib.types.str;
+              default = "https://cdn.casbin.org";
+              description = ''
+                The base URL that the web console loads its static assets from.
+              '';
+            };
+
+            showGithubCorner = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether the web console shows the "GitHub corner" link in its
+                top-right corner.
+              '';
+            };
+
+            themeShowcase = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Whether the web console shows the theme showcase.
+              '';
+            };
+
+            # Additional listeners
+
+            ldapServerPort = lib.mkOption {
+              type = lib.types.port;
+              default = 389;
+              description = ''
+                The port the LDAP server listens on. It listens on all
+                interfaces. Set this to 0 to disable the LDAP server.
+              '';
+            };
+
+            ldapsServerPort = lib.mkOption {
+              type = lib.types.port;
+              default = 636;
+              description = ''
+                The port the LDAPS server listens on. It listens on all
+                interfaces. Set this to 0 to disable the LDAPS server. It
+                additionally needs a certificate, which is selected with the
+                {option}`services.casdoor.settings.ldapsCertId` option.
+              '';
+            };
+
+            ldapsCertId = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              description = ''
+                The identifier of the certificate that the LDAPS server uses.
+                The certificate has to be uploaded to Casdoor first.
+              '';
+            };
+
+            radiusServerPort = lib.mkOption {
+              type = lib.types.port;
+              default = 1812;
+              description = ''
+                The port the RADIUS server listens on. It listens on all
+                interfaces. Unlike the LDAP servers, it cannot be disabled:
+                setting this to 0 makes it bind an ephemeral port instead.
+              '';
+            };
+
+            radiusSecret = lib.mkOption {
+              type = lib.types.str;
+              default = "secret";
+              description = ''
+                The shared secret for RADIUS clients. The upstream default is
+                "secret"; change it before exposing the RADIUS listener. Prefer
+                {option}`services.casdoor.environmentFile` for this value.
+              '';
+            };
+
+            radiusDefaultOrganization = lib.mkOption {
+              type = lib.types.str;
+              default = "built-in";
+              description = ''
+                The organization that RADIUS clients are authenticated against
+                when they do not name one.
+              '';
+            };
+          };
+        }
+      );
+
+      default = { };
+
+      description = ''
+        The configuration of the Casdoor server. Every option corresponds to a
+        key of the upstream configuration file, see {file}`conf/app.conf` in
+        the Casdoor source tree for the full list. The values are passed to
+        the server as environment variables, which Casdoor prefers over its
+        configuration file.
+
+        Keys that have no dedicated option can be set with
+        {option}`services.casdoor.extraConfig`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        # The connection string can come from the "dataSourceName" option,
+        # from "extraConfig" or from the environment file, which is the
+        # recommended way to pass a password. Casdoor reads it from the
+        # environment first and falls back to its configuration file, so all
+        # three are equivalent at runtime.
+        assertion =
+          lib.elem settings.driverName [
+            "sqlite"
+            "sqlite3"
+          ]
+          || settings.dataSourceName != ""
+          || (cfg.extraConfig.dataSourceName or "") != ""
+          || cfg.environmentFile != null;
+        message = ''
+          services.casdoor.settings.dataSourceName must be set when using the
+          "${settings.driverName}" database driver. It can be set with the
+          services.casdoor.settings.dataSourceName option, with the
+          services.casdoor.extraConfig option or in the file referenced by
+          services.casdoor.environmentFile.
+        '';
+      }
+    ];
+
+    users.users = lib.optionalAttrs (cfg.user == defaultUser) {
+      ${defaultUser} = {
+        isSystemUser = true;
+        group = cfg.group;
+      };
+    };
+
+    users.groups = lib.optionalAttrs (cfg.group == defaultGroup) {
+      ${defaultGroup} = { };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+
+    systemd.services.casdoor = {
+      description = "Casdoor identity and access management server";
+      documentation = [ "https://casdoor.org/docs" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+        "network-online.target"
+      ];
+      wants = [ "network-online.target" ];
+
+      environment =
+        lib.optionalAttrs (cfg.extraConfig != { }) (lib.mapAttrs (_: toString) cfg.extraConfig)
+        // {
+          CASDOOR_RUNTIME_DIR = "/var/lib/casdoor";
+          httpport = toString cfg.port;
+          runmode = "prod";
+        }
+        // environment;
+
+      serviceConfig = {
+        ExecStart = lib.escapeShellArgs [
+          (lib.getExe package)
+          "--createDatabase=${lib.boolToString createDatabase}"
+        ];
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "always";
+        RestartSec = 5;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+
+        # Casdoor serves the web console and its configuration from the working
+        # directory and writes its database, logs and uploads below it, so it
+        # needs a writable directory of its own.
+        StateDirectory = "casdoor";
+        WorkingDirectory = "/var/lib/casdoor";
+
+        # The server binds to a port and, unless it is configured otherwise,
+        # also starts an LDAP and a RADIUS listener. Those need the
+        # corresponding capabilities to bind to privileged ports.
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        SystemCallArchitectures = "native";
+        UMask = "0077";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7c3d002fb579..e8a44c8234bf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -397,6 +397,7 @@ in
   calibre-web = runTest ./calibre-web.nix;
   canaille = runTest ./canaille.nix;
   cardwire = runTest ./cardwire.nix;
+  casdoor = runTest ./casdoor.nix;
   cassandra = runTest {
     imports = [ ./cassandra.nix ];
     _module.args.getPackage = pkgs: pkgs.cassandra;
diff --git a/nixos/tests/casdoor.nix b/nixos/tests/casdoor.nix
new file mode 100644
index 000000000000..0824570e3d92
--- /dev/null
+++ b/nixos/tests/casdoor.nix
@@ -0,0 +1,187 @@
+{ ... }:
+{
+  name = "casdoor";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.casdoor = {
+        enable = true;
+        port = 8000;
+        # "createDatabase" only works with MySQL and PostgreSQL. With the
+        # SQLite driver it has to be ignored, because SQLite does not support
+        # "CREATE DATABASE" and the server would panic on startup.
+        createDatabase = true;
+        settings = {
+          origin = "http://localhost:8000";
+          initAdminPassword = "nixos";
+          # The LDAP listeners are not needed for this test. RADIUS cannot be
+          # disabled and is left at its default port.
+          ldapServerPort = 0;
+          ldapsServerPort = 0;
+        };
+      };
+
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+  # The connection string can be passed through an environment file instead
+  # of the "dataSourceName" option, so that a password does not end up in the
+  # Nix store. The module has to accept that and Casdoor has to pick the
+  # value up from the environment.
+  nodes.frontend =
+    { pkgs, ... }:
+    {
+      services.casdoor = {
+        enable = true;
+        port = 8000;
+        customFooter = "<span id=\"test-footer\">Test Footer</span>";
+        showCloudPromotion = false;
+        settings = {
+          origin = "http://localhost:8000";
+          initAdminPassword = "nixos";
+          ldapServerPort = 0;
+          ldapsServerPort = 0;
+        };
+      };
+
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+  # The connection string can be passed through an environment file instead
+  # of the "dataSourceName" option, so that a password does not end up in
+  # the Nix store. The module has to accept that and Casdoor has to pick the
+  # value up from the environment.
+  nodes.envFile =
+    { pkgs, ... }:
+    {
+      services.casdoor = {
+        enable = true;
+        port = 8000;
+        environmentFile = pkgs.writeText "casdoor.env" ''
+          dataSourceName=casdoor-envfile.db
+        '';
+        settings = {
+          origin = "http://localhost:8000";
+          ldapServerPort = 0;
+          ldapsServerPort = 0;
+        };
+      };
+
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+  # The settings are passed to the server as environment variables. The
+  # conversion of the typed values has to be exact: Casdoor only reads a
+  # boolean as true when the string is "true", and an empty value would
+  # override the value from the configuration file.
+  nodes.settings =
+    { pkgs, ... }:
+    {
+      services.casdoor = {
+        enable = true;
+        port = 8000;
+        settings = {
+          origin = "http://localhost:8000";
+          isDemoMode = true;
+          initDataMerge = false;
+          sessionCookieLifeTime = 3600;
+          inactiveTimeoutMinutes = 15;
+          ldapServerPort = 0;
+          ldapsServerPort = 0;
+        };
+      };
+
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("casdoor.service")
+    machine.wait_for_open_port(8000)
+
+    # The health endpoint reports the state of the server.
+    machine.succeed("curl --fail http://localhost:8000/api/health")
+
+    # The web console is served from disk and has to be reachable, too.
+    machine.succeed("curl --fail http://localhost:8000/")
+
+    # The OIDC discovery document has to be served with the configured origin.
+    machine.succeed(
+        "curl --fail http://localhost:8000/.well-known/openid-configuration"
+        " | grep -q '\"issuer\":\"http://localhost:8000\"'"
+    )
+
+    # The server writes its database and its logs into its state directory.
+    machine.succeed("test -f /var/lib/casdoor/casdoor.db")
+    machine.succeed("test -d /var/lib/casdoor/logs")
+
+    # The flag must not have been passed to the server, and the server must
+    # still be running.
+    machine.succeed(
+        "systemctl cat casdoor.service | grep -q -- '--createDatabase=false'"
+    )
+    machine.succeed("systemctl is-active casdoor.service")
+
+    # The connection string from the environment file is used and does not
+    # end up in the unit file or in the Nix store.
+    envFile.wait_for_unit("casdoor.service")
+    envFile.wait_for_open_port(8000)
+    envFile.succeed("curl --fail http://localhost:8000/api/health")
+
+    # Casdoor uses the file name from the environment file as its database.
+    envFile.succeed("test -f /var/lib/casdoor/casdoor-envfile.db")
+
+    # The connection string must not be readable in the unit file, and it
+    # must not be part of the Nix store path of the service.
+    envFile.fail(
+        "systemctl show casdoor.service -p Environment | grep -q dataSourceName"
+    )
+    envFile.fail(
+        "grep -rl dataSourceName /nix/store/ --include='*.service' 2>/dev/null"
+    )
+
+    # The custom footer is compiled into the web console, so it has to be in
+    # the bundle that the server serves.
+    frontend.wait_for_unit("casdoor.service")
+    frontend.wait_for_open_port(8000)
+    frontend.succeed("curl --fail http://localhost:8000/ | grep -q 'assets/index-'")
+    frontend.succeed(
+      "grep -rl 'Test Footer' /var/lib/casdoor/web/build/assets/ | grep -q ."
+    )
+
+    # The cloud promotion is compiled into the web console as well. Its default
+    # is the "staticBaseUrl" entry of the configuration followed by the
+    # "ShowCloudPromotion" flag, so the flag has to be compiled in as "false".
+    frontend.succeed(
+      "grep -rhoE 'casdoor-integrations@dist.,[A-Za-z0-9_]*=!1' /var/lib/casdoor/web/build/assets/ | grep -q ."
+    )
+
+    # The settings are passed as environment variables. A boolean has to be
+    # rendered as "true" or "false", because Casdoor only reads the string
+    # "true" as true.
+    settings.wait_for_unit("casdoor.service")
+    settings.succeed(
+        "systemctl show casdoor.service -p Environment | grep -q 'isDemoMode=true'"
+    )
+    settings.succeed(
+        "systemctl show casdoor.service -p Environment | grep -q 'initDataMerge=false'"
+    )
+
+    # The numeric settings are rendered as plain numbers.
+    settings.succeed(
+        "systemctl show casdoor.service -p Environment | grep -q 'sessionCookieLifeTime=3600'"
+    )
+    settings.succeed(
+        "systemctl show casdoor.service -p Environment | grep -q 'inactiveTimeoutMinutes=15'"
+    )
+
+    # A setting that was not set is left out of the environment, so that the
+    # value from the configuration file stays in effect.
+    settings.fail(
+        "systemctl show casdoor.service -p Environment | grep -q 'originFrontend='"
+    )
+    settings.fail(
+        "systemctl show casdoor.service -p Environment | grep -q 'initAdminPassword='"
+    )
+  '';
+}
diff --git a/pkgs/by-name/ca/casdoor-cli/package.nix b/pkgs/by-name/ca/casdoor-cli/package.nix
new file mode 100644
index 000000000000..ce79fa47005c
--- /dev/null
+++ b/pkgs/by-name/ca/casdoor-cli/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+let
+  version = "1.1.0";
+in
+buildGoModule (finalAttrs: {
+  pname = "casdoor-cli";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "casdoor";
+    repo = "casdoor-cli";
+    tag = "v${version}";
+    hash = "sha256-73vA2bGbnk6FPZWUzgT2IroXfwTvv49MLvLzvkbCriI=";
+  };
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-A8cqbuEKeebi9qWswhMBblqmXa3zcepMaQ7uKxQVzjY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/casdoor/casdoor-cli/internal/cli.Version=${finalAttrs.version}"
+  ];
+
+  # The CLI is a pure Go program without any cgo dependency, so the binary
+  # links statically. Upstream's goreleaser build does the same.
+  env.CGO_ENABLED = 0;
+
+  # Upstream builds the binary as "casdoor", which collides with the binary of
+  # the casdoor server package. Rename it to match the package name.
+  postInstall = ''
+    mv $out/bin/casdoor $out/bin/casdoor-cli
+  '';
+
+  # The tests only exercise the CLI's own logic, they do not need a Casdoor
+  # server or network access.
+  doCheck = true;
+
+  meta = {
+    description = "Command line interface for Casdoor";
+    homepage = "https://github.com/casdoor/casdoor-cli";
+    changelog = "https://github.com/casdoor/casdoor-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "casdoor-cli";
+    maintainers = with lib.maintainers; [ ser ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ca/casdoor/package.nix b/pkgs/by-name/ca/casdoor/package.nix
new file mode 100644
index 000000000000..86491253d120
--- /dev/null
+++ b/pkgs/by-name/ca/casdoor/package.nix
@@ -0,0 +1,250 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  nodejs,
+  stdenv,
+  runtimeShell,
+  nixosTests,
+}:
+
+let
+  version = "4.27.1";
+
+  src = fetchFromGitHub {
+    owner = "casdoor";
+    repo = "casdoor";
+    tag = "v${version}";
+    hash = "sha256-OPzMWgCOaXTu1YC7DAXmEy3p6Xd/EZxWZIv/v+CliNE=";
+  };
+
+  # The web console is a separate React/Vite application in web/. It has to be
+  # built before the Go binary can serve it, and the Go binary serves it from
+  # disk relative to its working directory (see routers/static_filter.go).
+  #
+  # Some of its settings live in "web/src/Conf.ts" and are compiled into the
+  # bundle, so they can only be changed before "yarn build" runs. The
+  # derivation is therefore a function of them, and the main package exposes
+  # them as overridable attributes, which the NixOS module sets through
+  # "overrideAttrs".
+  frontend =
+    {
+      customFooter ? "",
+      showCloudPromotion ? true,
+    }:
+    stdenv.mkDerivation {
+      pname = "casdoor-frontend";
+      inherit version;
+
+      src = src + "/web";
+
+      offlineCache = fetchYarnDeps {
+        yarnLock = "${src}/web/yarn.lock";
+        hash = "sha256-XEu/svKG4XP4cxMhuIJtmA4QECm28FKbM1dda9+PLcY=";
+      };
+
+      nativeBuildInputs = [
+        nodejs
+        yarnConfigHook
+        yarnBuildHook
+      ];
+
+      # Cypress is a dev dependency that downloads a ~200MB browser bundle on
+      # install. It is only needed for the e2e tests, which we do not run.
+      CYPRESS_INSTALL_BINARY = "0";
+
+      # The footer shown instead of the "Powered by Casdoor" line. It is an
+      # HTML fragment, so it can contain markup. An empty string keeps the
+      # upstream default. It is passed through the environment, so that quotes
+      # and dollar signs in the markup do not break the shell.
+      inherit customFooter;
+
+      # Whether the console advertises the hosted Casdoor Cloud offering. The
+      # backend can override this at runtime through the "jsonWebConfig" cookie,
+      # so this only sets the default that is used until the backend answers.
+      inherit showCloudPromotion;
+
+      patchPhase = ''
+        runHook prePatch
+
+        if [ -n "$customFooter" ]; then
+          # "CustomFooter" is rendered as a React node, but "Conf.ts" is a plain
+          # TypeScript file and cannot contain JSX. The footer is therefore
+          # built with "React.createElement" from the HTML fragment. The
+          # upstream default is "null", which keeps the built-in footer.
+          substituteInPlace src/Conf.ts \
+            --replace-fail "export const CustomFooter = null;" \
+            "export const CustomFooter = React.createElement(\"div\", { dangerouslySetInnerHTML: { __html: \`$customFooter\` } });"
+
+          # The React import is only needed for the custom footer. It is
+          # appended, because "import" declarations are hoisted and may appear
+          # anywhere in the file.
+          if ! grep -q "from \"react\"" src/Conf.ts; then
+            printf '\nimport * as React from "react";\n' >> src/Conf.ts
+          fi
+        fi
+
+        # "ShowCloudPromotion" only exists in newer upstream releases. Adding it
+        # here keeps the setting working when the package is updated, and is a
+        # no-op for releases that do not have it yet.
+        if grep -q "ShowCloudPromotion" src/Conf.ts; then
+          substituteInPlace src/Conf.ts \
+            --replace-fail "export let ShowCloudPromotion = true;" \
+            "export let ShowCloudPromotion = ${lib.boolToString showCloudPromotion};"
+        else
+          printf '\nexport let ShowCloudPromotion = %s;\n' "${lib.boolToString showCloudPromotion}" \
+            >> src/Conf.ts
+        fi
+
+        runHook postPatch
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        # "yarn build" runs "vite build" (outDir: build-temp) and then "postbuild"
+        # (node mv.js), which renames build-temp to build.
+        cp -r build $out/build
+
+        runHook postInstall
+      '';
+
+      doCheck = false;
+
+      meta = {
+        description = "Casdoor web console frontend";
+        license = lib.licenses.asl20;
+        platforms = lib.platforms.unix;
+      };
+    };
+in
+buildGoModule (finalAttrs: {
+  pname = "casdoor";
+  inherit version src;
+
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-rMB3lAdjqpfjHyWMZj6RrnuVvvMpT47V40isZu6KH3E=";
+
+  # Upstream tests need a running database server and network access, neither
+  # of which is available in the build sandbox.
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/casdoor/casdoor/util.Version=${finalAttrs.version}"
+    "-X github.com/casdoor/casdoor/util.CommitId=${finalAttrs.src.rev}"
+  ];
+
+  # All database drivers Casdoor uses, including the SQLite one, are pure Go,
+  # so the binary links statically. Upstream's own build.sh and Dockerfile do
+  # the same.
+  env.CGO_ENABLED = 0;
+
+  # A statically linked binary has no dynamic section, so there is no RPATH for
+  # patchelf to shrink. Skipping the hook keeps the build log free of
+  # "cannot find section '.dynamic'" errors.
+  dontPatchELF = true;
+
+  # The footer of the web console, shown instead of the "Powered by Casdoor"
+  # line. It is a snippet of HTML, so it can contain markup. An empty string
+  # keeps the upstream default.
+  customFooter = "";
+
+  # Whether the web console advertises the hosted Casdoor Cloud offering. The
+  # backend can override this at runtime through the "jsonWebConfig" cookie,
+  # so this only sets the default that is used until the backend answers.
+  showCloudPromotion = true;
+
+  # The web console is served from disk relative to the working directory, so it
+  # has to be in place before the binary is linked.
+  preBuild = ''
+    cp -r ${
+      frontend {
+        inherit (finalAttrs) customFooter showCloudPromotion;
+      }
+    }/build ./web/build
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r "$GOPATH/bin" $out
+
+    mkdir -p $out/share/casdoor/web
+    cp -r ./web/build $out/share/casdoor/web/build
+    cp -r ./swagger $out/share/casdoor/swagger
+    # The upstream "conf" directory is a Go source package. Only the sample
+    # configuration file is read at runtime, the WAF configuration is embedded
+    # into the binary.
+    mkdir -p $out/share/casdoor/conf
+    cp ./conf/app.conf $out/share/casdoor/conf/app.conf
+    cp -r ./init_data.json.template $out/share/casdoor/init_data.json.template
+
+    # The upstream sample configuration points at a MySQL server on localhost
+    # and enables the development mode. SQLite needs no server at all, so make
+    # that the default.
+    substituteInPlace $out/share/casdoor/conf/app.conf \
+      --replace-fail "driverName = mysql" "driverName = sqlite" \
+      --replace-fail 'dataSourceName = root:123456@tcp(localhost:3306)/' "dataSourceName = casdoor.db" \
+      --replace-fail "runmode = dev" "runmode = prod" \
+      --replace-fail 'frontendBaseDir = "../cc_0"' ""
+
+    # Casdoor resolves the frontend ("web/build"), the Swagger UI ("swagger")
+    # and its own configuration ("conf/app.conf") relative to the working
+    # directory, and it writes to "logs/", "files/" and "tmp/" there as well.
+    # The store is read-only, so the wrapper assembles a writable runtime
+    # directory that symlinks the read-only parts back into the store.
+    mv $out/bin/casdoor $out/bin/.casdoor-unwrapped
+    cat > $out/bin/casdoor <<EOF
+    #!${runtimeShell}
+    set -euo pipefail
+
+    runtimeDir="\''${CASDOOR_RUNTIME_DIR:-\''${XDG_STATE_HOME:-\''${HOME}/.local/state}/casdoor}"
+    export CASDOOR_RUNTIME_DIR="\$runtimeDir"
+
+    mkdir -p "\$runtimeDir"
+
+    for d in conf web swagger; do
+      # Refresh symlinks so an upgraded package does not keep serving the
+      # previous store path. A dangling symlink (for example after garbage
+      # collection) must be replaced as well.
+      if [ -L "\$runtimeDir/\$d" ] || [ ! -e "\$runtimeDir/\$d" ]; then
+        ln -sfn "$out/share/casdoor/\$d" "\$runtimeDir/\$d"
+      fi
+    done
+
+    cd "\$runtimeDir"
+
+    exec "$out/bin/.casdoor-unwrapped" "\$@"
+    EOF
+    chmod +x $out/bin/casdoor
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    frontend = frontend {
+      inherit (finalAttrs) customFooter showCloudPromotion;
+    };
+    tests = {
+      nixos = nixosTests.casdoor;
+    };
+  };
+
+  meta = {
+    description = "An open-source, self-hosted identity and access management platform";
+    homepage = "https://casdoor.org";
+    changelog = "https://github.com/casdoor/casdoor/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "casdoor";
+    maintainers = with lib.maintainers; [ ser ];
+    platforms = lib.platforms.unix;
+  };
+})
