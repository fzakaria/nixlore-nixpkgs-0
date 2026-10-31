From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dependency-track: rework for v5
Date: Sat, 31 Oct 2026 14:42:12 +0000
Message-ID: <581425.patch.3c0094b42257@nixpkgs.nixlore.dev>
In-Reply-To: <581425@nixpkgs.nixlore.dev>
References: <581425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581425/commits/3c0094b42257ff72a0c99584ad1158b228924158
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../manual/release-notes/rl-2611.section.md   |  15 +
 .../services/web-apps/dependency-track.nix    | 753 +++++-------------
 nixos/tests/dependency-track.nix              |  99 +--
 3 files changed, 265 insertions(+), 602 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 27f023a143ee..8064f2e77653 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -225,6 +225,21 @@
     a stale flag now stops the instance with `failed to parse flags`
     ([upstream #2670](https://github.com/EasyTier/EasyTier/issues/2670)).
 
+- `services.dependency-track` now runs Dependency-Track 5. It supports only PostgreSQL, renames every configuration property and can't use a v4 database.
+  Configure the service through [`settings`](#opt-services.dependency-track.settings),
+  [`credentials`](#opt-services.dependency-track.credentials) and
+  [`frontend.settings`](#opt-services.dependency-track.frontend.settings) with the v5 property names.
+  The local database now uses peer authentication and needs no password.
+  The module no longer turns on nginx's `recommended*Settings`. Set them yourself if your virtual hosts relied on them.
+
+  To keep existing data, follow the [upstream migration guide](https://dependencytrack.github.io/docs/next/guides/administration/migrating-from-v4/).
+  The service refuses to start while the local database holds v4 data.
+  Rename that database to `dependency-track-v4` and create an empty `dependency-track` database owned by `dependency-track`.
+  Run `bin/dependency-track-v4-migrator` from [`services.dependency-track.package`](#opt-services.dependency-track.package)
+  through `systemd-run -p DynamicUser=yes -p User=dependency-track`, so it connects as the service's user.
+  Point both JDBC URLs at the Unix socket, e.g. `jdbc:postgresql:dependency-track?socketFactory=org.newsclub.net.unix.AFUNIXSocketFactory$FactoryArg&socketFactoryArg=/run/postgresql/.s.PGSQL.5432`.
+  An external database gets no such check, so point `dt.datasource.url` at a new database before starting v5.
+
 - `immich-public-proxy` has been updated to 4.x, which requires Immich 3.0.0 or newer and no longer reads some old config keys.
   Check [`services.immich-public-proxy.settings`](#opt-services.immich-public-proxy.settings) against the [upstream upgrade notes](https://docs.ipp.nz/upgrading#upgrading-to-4-0).
 
diff --git a/nixos/modules/services/web-apps/dependency-track.nix b/nixos/modules/services/web-apps/dependency-track.nix
index 3da1e866e5df..f1ecb2645594 100644
--- a/nixos/modules/services/web-apps/dependency-track.nix
+++ b/nixos/modules/services/web-apps/dependency-track.nix
@@ -8,513 +8,203 @@ let
   cfg = config.services.dependency-track;
 
   settingsFormat = pkgs.formats.javaProperties { };
+  frontendSettingsFormat = pkgs.formats.json { };
 
-  frontendConfigFormat = pkgs.formats.json { };
-  frontendConfigFile = frontendConfigFormat.generate "config.json" {
-    API_BASE_URL = cfg.frontend.baseUrl;
-    OIDC_ISSUER = cfg.oidc.issuer;
-    OIDC_CLIENT_ID = cfg.oidc.clientId;
-    OIDC_SCOPE = cfg.oidc.scope;
-    OIDC_FLOW = cfg.oidc.flow;
-    OIDC_LOGIN_BUTTON_TEXT = cfg.oidc.loginButtonText;
+  # Dependency-Track reads `config/application.properties` relative to its working directory.
+  workingDirectory = pkgs.linkFarm "dependency-track-config" {
+    "config/application.properties" = settingsFormat.generate "application.properties" cfg.settings;
   };
 
-  sslEnabled =
-    config.services.nginx.virtualHosts.${cfg.nginx.domain}.addSSL
-    || config.services.nginx.virtualHosts.${cfg.nginx.domain}.forceSSL
-    || config.services.nginx.virtualHosts.${cfg.nginx.domain}.onlySSL
-    || config.services.nginx.virtualHosts.${cfg.nginx.domain}.enableACME;
-
-  assertStringPath =
-    optionName: value:
-    if lib.isPath value then
-      throw ''
-        services.dependency-track.${optionName}:
-          ${toString value}
-          is a Nix path, but should be a string, since Nix
-          paths are copied into the world-readable Nix store.
-      ''
-    else
-      value;
-
-  filterNull = lib.filterAttrs (_: v: v != null);
-
-  renderSettings =
-    settings:
-    lib.mapAttrs' (
-      n: v:
-      lib.nameValuePair (lib.toUpper (lib.replaceStrings [ "." ] [ "_" ] n)) (
-        if lib.isBool v then lib.boolToString v else v
-      )
-    ) (filterNull settings);
+  frontendConfig = pkgs.runCommand "config.json" { } ''
+    ${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${cfg.package.frontend}/static/config.json \
+      ${frontendSettingsFormat.generate "settings.json" cfg.frontend.settings} > $out
+  '';
+
+  # Otherwise Flyway baselines the v4 schema and partly migrates it.
+  checkDatabase = pkgs.writeShellScript "dependency-track-check-database" ''
+    set -euo pipefail
+    v4=$(${lib.getExe' config.services.postgresql.package "psql"} -d ${
+      lib.escapeShellArg cfg.settings."dt.datasource.username"
+    } -tAc "SELECT to_regclass('\"SCHEMAVERSION\"') IS NOT NULL")
+    if [[ $v4 == t ]]; then
+      echo "The database holds Dependency-Track v4 data, which v5 can't use. See the NixOS 26.11 release notes to migrate it." >&2
+      exit 1
+    fi
+  '';
+
+  renamed =
+    setting: "Dependency-Track 5 renamed its configuration properties. Set ${setting} instead.";
 in
 {
+  imports =
+    lib.mapAttrsToList
+      (
+        option:
+        lib.mkRemovedOptionModule (
+          [
+            "services"
+            "dependency-track"
+          ]
+          ++ lib.splitString "." option
+        )
+      )
+      (
+        {
+          logLevel = renamed ''`services.dependency-track.settings."dt.logging.level.\"org.dependencytrack\""`'';
+          "database.type" = "Dependency-Track 5 supports only PostgreSQL.";
+          "database.databaseName" = renamed ''`services.dependency-track.settings."dt.datasource.url"`'';
+          "database.username" = renamed ''`services.dependency-track.settings."dt.datasource.username"`'';
+          "database.passwordFile" =
+            renamed ''`services.dependency-track.credentials."dt.datasource.password"`'';
+          "ldap.bindPasswordFile" =
+            renamed ''`services.dependency-track.credentials."dt.ldap.bind-password"`'';
+          "frontend.baseUrl" = renamed "`services.dependency-track.frontend.settings.API_BASE_URL`";
+        }
+        //
+          lib.genAttrs
+            (map (option: "oidc.${option}") [
+              "enable"
+              "issuer"
+              "clientId"
+              "scope"
+              "flow"
+              "loginButtonText"
+              "usernameClaim"
+              "userProvisioning"
+              "teamSynchronization"
+              "teams.claim"
+              "teams.default"
+            ])
+            (
+              _:
+              renamed "the `dt.oidc.*` properties in `services.dependency-track.settings` and the `OIDC_*` keys in `services.dependency-track.frontend.settings`"
+            )
+      )
+    ++ [
+      (lib.mkRenamedOptionModule
+        [ "services" "dependency-track" "javaArgs" ]
+        [ "services" "dependency-track" "extraArgs" ]
+      )
+    ];
+
   options.services.dependency-track = {
-    enable = lib.mkEnableOption "dependency-track";
+    enable = lib.mkEnableOption "Dependency-Track";
 
     package = lib.mkPackageOption pkgs "dependency-track" { };
 
-    logLevel = lib.mkOption {
-      type = lib.types.enum [
-        "INFO"
-        "WARN"
-        "ERROR"
-        "DEBUG"
-        "TRACE"
-      ];
-      default = "INFO";
-      description = "Log level for dependency-track";
-    };
-
     port = lib.mkOption {
       type = lib.types.port;
       default = 8080;
-      description = ''
-        On which port dependency-track should listen for new HTTP connections.
-      '';
+      description = "Port the API server listens on.";
     };
 
-    javaArgs = lib.mkOption {
+    extraArgs = lib.mkOption {
       type = lib.types.listOf lib.types.str;
       default = [ ];
-      example = lib.literalExpression ''[ "-Xmx16G" ] '';
-      description = ''
-        Java options passed to JVM. Configuring this is usually not necessary, but for small systems
-        it can be useful to tweak the JVM heap size.
-      '';
+      example = [ "-Xmx16G" ];
+      description = "Extra JVM options.";
     };
 
-    database = {
-      type = lib.mkOption {
-        type = lib.types.enum [
-          "h2"
-          "postgresql"
-          "manual"
-        ];
-        default = "postgresql";
-        description = ''
-          `h2` database is not recommended for a production setup.
-          `postgresql` this settings it recommended for production setups.
-          `manual` the module doesn't handle database settings.
-        '';
-      };
-
-      createLocally = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = ''
-          Whether a database should be automatically created on the
-          local host. Set this to false if you plan on provisioning a
-          local database yourself.
-        '';
-      };
-
-      databaseName = lib.mkOption {
-        type = lib.types.str;
-        default = "dependency-track";
-        description = ''
-          Database name to use when connecting to an external or
-          manually provisioned database; has no effect when a local
-          database is automatically provisioned.
-
-          To use this with a local database, set {option}`services.dependency-track.database.createLocally`
-          to `false` and create the database and user.
-        '';
-      };
-
-      username = lib.mkOption {
-        type = lib.types.str;
-        default = "dependency-track";
-        description = ''
-          Username to use when connecting to an external or manually
-          provisioned database; has no effect when a local database is
-          automatically provisioned.
-
-          To use this with a local database, set {option}`services.dependency-track.database.createLocally`
-          to `false` and create the database and user.
-        '';
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          "dt.data-directory" = lib.mkOption {
+            type = lib.types.externalPath;
+            default = "/var/lib/dependency-track";
+            description = "Directory where Dependency-Track stores keys and files.";
+          };
+          "dt.datasource.url" = lib.mkOption {
+            type = lib.types.str;
+            default = "jdbc:postgresql:${
+              cfg.settings."dt.datasource.username"
+            }?socketFactory=org.newsclub.net.unix.AFUNIXSocketFactory$FactoryArg&socketFactoryArg=/run/postgresql/.s.PGSQL.5432";
+            defaultText = lib.literalExpression ''"jdbc:postgresql:''${config.services.dependency-track.settings."dt.datasource.username"}?socketFactory=org.newsclub.net.unix.AFUNIXSocketFactory$FactoryArg&socketFactoryArg=/run/postgresql/.s.PGSQL.5432"'';
+            description = "JDBC URL of the PostgreSQL database.";
+          };
+          "dt.datasource.username" = lib.mkOption {
+            type = lib.types.str;
+            default = "dependency-track";
+            description = ''
+              Database user. With {option}`services.dependency-track.database.createLocally`,
+              the local database and the service's system user get the same name.
+            '';
+          };
+        };
       };
-
-      passwordFile = lib.mkOption {
-        type = lib.types.path;
-        example = "/run/keys/db_password";
-        apply = assertStringPath "passwordFile";
-        description = ''
-          The path to a file containing the database password.
-        '';
+      default = { };
+      example = {
+        "dt.oidc.enabled" = true;
+        "dt.oidc.issuer" = "https://auth.example.com";
+        "dt.oidc.client-id" = "dependency-track";
+        "dt.logging.level.\"org.dependencytrack\"" = "DEBUG";
       };
-    };
-
-    ldap.bindPasswordFile = lib.mkOption {
-      type = lib.types.path;
-      example = "/run/keys/ldap_bind_password";
-      apply = assertStringPath "bindPasswordFile";
       description = ''
-        The path to a file containing the LDAP bind password.
+        Configuration of Dependency-Track. See the
+        [configuration reference](https://dependencytrack.github.io/docs/next/reference/configuration/properties/)
+        for available properties.
       '';
     };
 
-    frontend = {
-      baseUrl = lib.mkOption {
-        type = lib.types.str;
-        default = lib.optionalString cfg.nginx.enable "${
-          if sslEnabled then "https" else "http"
-        }://${cfg.nginx.domain}";
-        defaultText = lib.literalExpression ''
-          lib.optionalString config.services.dependency-track.nginx.enable "''${
-            if sslEnabled then "https" else "http"
-          }://''${config.services.dependency-track.nginx.domain}";
-        '';
-        description = ''
-          The base URL of the API server.
-
-          NOTE:
-          * This URL must be reachable by the browsers of your users.
-          * The frontend container itself does NOT communicate with the API server directly, it just serves static files.
-          * When deploying to dedicated servers, please use the external IP or domain of the API server.
-        '';
+    credentials = lib.mkOption {
+      type = lib.types.attrsOf lib.types.externalPath;
+      default = { };
+      example = {
+        "dt.datasource.password" = "/run/keys/dependency-track-db-password";
+        "dt.ldap.bind-password" = "/run/keys/dependency-track-ldap-bind-password";
       };
+      description = ''
+        Properties whose values Dependency-Track reads from files.
+        Use it for secrets, which must stay out of the Nix store.
+      '';
     };
 
-    oidc = {
-      enable = lib.mkEnableOption "oidc support";
-      issuer = lib.mkOption {
-        type = lib.types.str;
-        default = "";
-        description = ''
-          Defines the issuer URL to be used for OpenID Connect.
-          See alpine.oidc.issuer property of the API server.
-        '';
-      };
-      clientId = lib.mkOption {
-        type = lib.types.str;
-        default = "";
-        description = ''
-          Defines the client ID for OpenID Connect.
-        '';
-      };
-      scope = lib.mkOption {
-        type = lib.types.str;
-        default = "openid profile email";
-        description = ''
-          Defines the scopes to request for OpenID Connect.
-          See also: <https://openid.net/specs/openid-connect-basic-1_0.html#Scopes>
-        '';
-      };
-      flow = lib.mkOption {
-        type = lib.types.enum [
-          "code"
-          "implicit"
-        ];
-        default = "code";
-        description = ''
-          Specifies the OpenID Connect flow to use.
-          Values other than "implicit" will result in the Code+PKCE flow to be used.
-          Usage of the implicit flow is strongly discouraged, but may be necessary when
-          the IdP of choice does not support the Code+PKCE flow.
-          See also:
-            - <https://oauth.net/2/grant-types/implicit/>
-            - <https://oauth.net/2/pkce/>
-        '';
-      };
-      loginButtonText = lib.mkOption {
-        type = lib.types.str;
-        default = "Login with OpenID Connect";
-        description = ''
-          Defines the scopes to request for OpenID Connect.
-          See also: <https://openid.net/specs/openid-connect-basic-1_0.html#Scopes>
-        '';
-      };
-      usernameClaim = lib.mkOption {
-        type = lib.types.str;
-        default = "name";
-        example = "preferred_username";
-        description = ''
-          Defines the name of the claim that contains the username in the provider's userinfo endpoint.
-          Common claims are "name", "username", "preferred_username" or "nickname".
-          See also: <https://openid.net/specs/openid-connect-core-1_0.html#UserInfoResponse>
-        '';
-      };
-      userProvisioning = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        example = true;
-        description = ''
-          Specifies if mapped OpenID Connect accounts are automatically created upon successful
-          authentication. When a user logs in with a valid access token but an account has
-          not been previously provisioned, an authentication failure will be returned.
-          This allows admins to control specifically which OpenID Connect users can access the
-          system and which users cannot. When this value is set to true, a local OpenID Connect
-          user will be created and mapped to the OpenID Connect account automatically. This
-          automatic provisioning only affects authentication, not authorization.
-        '';
-      };
-      teamSynchronization = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        example = true;
-        description = ''
-          This option will ensure that team memberships for OpenID Connect users are dynamic and
-          synchronized with membership of OpenID Connect groups or assigned roles. When a team is
-          mapped to an OpenID Connect group, all local OpenID Connect users will automatically be
-          assigned to the team if they are a member of the group the team is mapped to. If the user
-          is later removed from the OpenID Connect group, they will also be removed from the team. This
-          option provides the ability to dynamically control user permissions via the identity provider.
-          Note that team synchronization is only performed during user provisioning and after successful
-          authentication.
-        '';
-      };
-      teams = {
-        claim = lib.mkOption {
-          type = lib.types.str;
-          default = "groups";
-          description = ''
-            Defines the name of the claim that contains group memberships or role assignments in the provider's userinfo endpoint.
-            The claim must be an array of strings. Most public identity providers do not support group or role management.
-            When using a customizable / on-demand hosted identity provider, name, content, and inclusion in the userinfo endpoint
-            will most likely need to be configured.
-          '';
-        };
-        default = lib.mkOption {
-          type = lib.types.nullOr lib.types.commas;
-          default = null;
-          description = ''
-            Defines one or more team names that auto-provisioned OIDC users shall be added to.
-            Multiple team names may be provided as comma-separated list.
+    database.createLocally = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to create a local PostgreSQL database and connect to it over its Unix socket.
+      '';
+    };
 
-            Has no effect when {option}`services.dependency-track.oidc.userProvisioning`=false,
-            or {option}`services.dependency-track.oidc.teamSynchronization`=true.
-          '';
-        };
+    frontend.settings = lib.mkOption {
+      type = lib.types.submodule { freeformType = frontendSettingsFormat.type; };
+      default = { };
+      example = {
+        OIDC_ISSUER = "https://auth.example.com";
+        OIDC_CLIENT_ID = "dependency-track";
       };
+      description = ''
+        Configuration of the frontend. Values override the defaults in its
+        [`config.json`](https://github.com/DependencyTrack/frontend/blob/main/public/static/config.json).
+      '';
     };
 
     nginx = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
+      enable = lib.mkEnableOption "an nginx virtual host for the frontend and the API" // {
         default = true;
         example = false;
-        description = ''
-          Whether to set up an nginx virtual host.
-        '';
       };
 
       domain = lib.mkOption {
         type = lib.types.str;
         example = "dtrack.example.com";
-        description = ''
-          The domain name under which to set up the virtual host.
-        '';
-      };
-    };
-
-    settings = lib.mkOption {
-      type = lib.types.submodule {
-        freeformType = settingsFormat.type;
-        options = {
-          "alpine.data.directory" = lib.mkOption {
-            type = lib.types.path;
-            default = "/var/lib/dependency-track";
-            description = ''
-              Defines the path to the data directory. This directory will hold logs, keys,
-              and any database or index files along with application-specific files or
-              directories.
-            '';
-          };
-          "alpine.database.mode" = lib.mkOption {
-            type = lib.types.enum [
-              "server"
-              "embedded"
-              "external"
-            ];
-            default =
-              if cfg.database.type == "h2" then
-                "embedded"
-              else if cfg.database.type == "postgresql" then
-                "external"
-              else
-                null;
-            defaultText = lib.literalExpression ''
-              if config.services.dependency-track.database.type == "h2" then "embedded"
-              else if config.services.dependency-track.database.type == "postgresql" then "external"
-              else null
-            '';
-            description = ''
-              Defines the database mode of operation. Valid choices are:
-              'server', 'embedded', and 'external'.
-              In server mode, the database will listen for connections from remote hosts.
-              In embedded mode, the system will be more secure and slightly faster.
-              External mode should be used when utilizing an external database server
-              (i.e. mysql, postgresql, etc).
-            '';
-          };
-          "alpine.database.url" = lib.mkOption {
-            type = lib.types.str;
-            default =
-              if cfg.database.type == "h2" then
-                "jdbc:h2:/var/lib/dependency-track/db"
-              else if cfg.database.type == "postgresql" then
-                "jdbc:postgresql:${cfg.database.databaseName}?socketFactory=org.newsclub.net.unix.AFUNIXSocketFactory$FactoryArg&socketFactoryArg=/run/postgresql/.s.PGSQL.5432"
-              else
-                null;
-
-            defaultText = lib.literalExpression ''
-              if config.services.dependency-track.database.type == "h2" then "jdbc:h2:/var/lib/dependency-track/db"
-                else if config.services.dependency-track.database.type == "postgresql" then "jdbc:postgresql:''${config.services.dependency-track.database.name}?socketFactory=org.newsclub.net.unix.AFUNIXSocketFactory$FactoryArg&socketFactoryArg=/run/postgresql/.s.PGSQL.5432"
-                else null
-            '';
-            description = "Specifies the JDBC URL to use when connecting to the database.";
-          };
-          "alpine.database.driver" = lib.mkOption {
-            type = lib.types.enum [
-              "org.h2.Driver"
-              "org.postgresql.Driver"
-              "com.microsoft.sqlserver.jdbc.SQLServerDriver"
-              "com.mysql.cj.jdbc.Driver"
-            ];
-            default =
-              if cfg.database.type == "h2" then
-                "org.h2.Driver"
-              else if cfg.database.type == "postgresql" then
-                "org.postgresql.Driver"
-              else
-                null;
-            defaultText = lib.literalExpression ''
-              if config.services.dependency-track.database.type == "h2" then "org.h2.Driver"
-              else if config.services.dependency-track.database.type == "postgresql" then "org.postgresql.Driver"
-              else null;
-            '';
-            description = "Specifies the JDBC driver class to use.";
-          };
-          "alpine.database.username" = lib.mkOption {
-            type = lib.types.str;
-            default = if cfg.database.createLocally then "dependency-track" else cfg.database.username;
-            defaultText = lib.literalExpression ''
-              if config.services.dependency-track.database.createLocally then "dependency-track"
-              else config.services.dependency-track.database.username
-            '';
-            description = "Specifies the username to use when authenticating to the database.";
-          };
-          "alpine.ldap.enabled" = lib.mkOption {
-            type = lib.types.bool;
-            default = false;
-            description = ''
-              Defines if LDAP will be used for user authentication. If enabled,
-              alpine.ldap.* properties should be set accordingly.
-            '';
-          };
-          "alpine.oidc.enabled" = lib.mkOption {
-            type = lib.types.bool;
-            default = cfg.oidc.enable;
-            defaultText = lib.literalExpression "config.services.dependency-track.oidc.enable";
-            description = ''
-              Defines if OpenID Connect will be used for user authentication.
-              If enabled, alpine.oidc.* properties should be set accordingly.
-            '';
-          };
-          "alpine.oidc.client.id" = lib.mkOption {
-            type = lib.types.str;
-            default = cfg.oidc.clientId;
-            defaultText = lib.literalExpression "config.services.dependency-track.oidc.clientId";
-            description = ''
-              Defines the client ID to be used for OpenID Connect.
-              The client ID should be the same as the one configured for the frontend,
-              and will only be used to validate ID tokens.
-            '';
-          };
-          "alpine.oidc.issuer" = lib.mkOption {
-            type = lib.types.str;
-            default = cfg.oidc.issuer;
-            defaultText = lib.literalExpression "config.services.dependency-track.oidc.issuer";
-            description = ''
-              Defines the issuer URL to be used for OpenID Connect.
-              This issuer MUST support provider configuration via the /.well-known/openid-configuration endpoint.
-              See also:
-              - <https://openid.net/specs/openid-connect-discovery-1_0.html#ProviderMetadata>
-              - <https://openid.net/specs/openid-connect-discovery-1_0.html#ProviderConfig>
-            '';
-          };
-          "alpine.oidc.username.claim" = lib.mkOption {
-            type = lib.types.str;
-            default = cfg.oidc.usernameClaim;
-            defaultText = lib.literalExpression "config.services.dependency-track.oidc.usernameClaim";
-            description = ''
-              Defines the name of the claim that contains the username in the provider's userinfo endpoint.
-              Common claims are "name", "username", "preferred_username" or "nickname".
-              See also: <https://openid.net/specs/openid-connect-core-1_0.html#UserInfoResponse>
-            '';
-          };
-          "alpine.oidc.user.provisioning" = lib.mkOption {
-            type = lib.types.bool;
-            default = cfg.oidc.userProvisioning;
-            defaultText = lib.literalExpression "config.services.dependency-track.oidc.userProvisioning";
-            description = ''
-              Specifies if mapped OpenID Connect accounts are automatically created upon successful
-              authentication. When a user logs in with a valid access token but an account has
-              not been previously provisioned, an authentication failure will be returned.
-              This allows admins to control specifically which OpenID Connect users can access the
-              system and which users cannot. When this value is set to true, a local OpenID Connect
-              user will be created and mapped to the OpenID Connect account automatically. This
-              automatic provisioning only affects authentication, not authorization.
-            '';
-          };
-          "alpine.oidc.team.synchronization" = lib.mkOption {
-            type = lib.types.bool;
-            default = cfg.oidc.teamSynchronization;
-            defaultText = lib.literalExpression "config.services.dependency-track.oidc.teamSynchronization";
-            description = ''
-              This option will ensure that team memberships for OpenID Connect users are dynamic and
-              synchronized with membership of OpenID Connect groups or assigned roles. When a team is
-              mapped to an OpenID Connect group, all local OpenID Connect users will automatically be
-              assigned to the team if they are a member of the group the team is mapped to. If the user
-              is later removed from the OpenID Connect group, they will also be removed from the team. This
-              option provides the ability to dynamically control user permissions via the identity provider.
-              Note that team synchronization is only performed during user provisioning and after successful
-              authentication.
-            '';
-          };
-          "alpine.oidc.teams.claim" = lib.mkOption {
-            type = lib.types.str;
-            default = cfg.oidc.teams.claim;
-            defaultText = lib.literalExpression "config.services.dependency-track.oidc.teams.claim";
-            description = ''
-              Defines the name of the claim that contains group memberships or role assignments in the provider's userinfo endpoint.
-              The claim must be an array of strings. Most public identity providers do not support group or role management.
-              When using a customizable / on-demand hosted identity provider, name, content, and inclusion in the userinfo endpoint
-              will most likely need to be configured.
-            '';
-          };
-          "alpine.oidc.teams.default" = lib.mkOption {
-            type = lib.types.nullOr lib.types.commas;
-            default = cfg.oidc.teams.default;
-            defaultText = lib.literalExpression "config.services.dependency-track.oidc.teams.default";
-            description = ''
-              Defines one or more team names that auto-provisioned OIDC users shall be added to.
-              Multiple team names may be provided as comma-separated list.
-
-              Has no effect when {option}`services.dependency-track.oidc.userProvisioning`=false,
-              or {option}`services.dependency-track.oidc.teamSynchronization`=true.
-            '';
-          };
-        };
+        description = "Domain name of the virtual host.";
       };
-      default = { };
-      description = "See <https://docs.dependencytrack.org/getting-started/configuration/#default-configuration> for possible options";
     };
   };
 
   config = lib.mkIf cfg.enable {
+    services.dependency-track.settings = lib.mapAttrs (
+      name: _: "\${file::/run/credentials/dependency-track.service/${name}}"
+    ) cfg.credentials;
+
     services.nginx = lib.mkIf cfg.nginx.enable {
       enable = true;
-      recommendedGzipSettings = lib.mkDefault true;
-      recommendedOptimisation = lib.mkDefault true;
-      recommendedProxySettings = lib.mkDefault true;
-      recommendedTlsSettings = lib.mkDefault true;
-      upstreams.dependency-track.servers."localhost:${toString cfg.port}" = { };
       virtualHosts.${cfg.nginx.domain} = {
         locations = {
           "/" = {
-            alias = "${cfg.package.frontend}/dist/";
+            alias = "${cfg.package.frontend}/";
             index = "index.html";
             tryFiles = "$uri $uri/ /index.html";
             extraConfig = ''
@@ -525,9 +215,14 @@ in
               }
             '';
           };
-          "/api".proxyPass = "http://dependency-track";
+          "/api" = {
+            proxyPass = "http://127.0.0.1:${toString cfg.port}";
+            recommendedProxySettings = true;
+            # Dependency-Track enforces its own upload limits.
+            extraConfig = "client_max_body_size 0;";
+          };
           "= /static/config.json" = {
-            alias = frontendConfigFile;
+            alias = frontendConfig;
             extraConfig = ''
               add_header Cache-Control "max-age=0, no-cache, no-store, must-revalidate";
               add_header Pragma "no-cache";
@@ -538,94 +233,62 @@ in
       };
     };
 
-    systemd.services.dependency-track-postgresql-init = lib.mkIf cfg.database.createLocally {
-      after = [ "postgresql.target" ];
-      before = [ "dependency-track.service" ];
-      bindsTo = [ "postgresql.target" ];
-      path = [ config.services.postgresql.package ];
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
-        User = "postgres";
-        Group = "postgres";
-        LoadCredential = [ "db_password:${cfg.database.passwordFile}" ];
-        PrivateTmp = true;
-      };
-      script = ''
-        set -eou pipefail
-        shopt -s inherit_errexit
-
-        # Read the password from the credentials directory and
-        # escape any single quotes by adding additional single
-        # quotes after them, following the rules laid out here:
-        # https://www.postgresql.org/docs/current/sql-syntax-lexical.html#SQL-SYNTAX-CONSTANTS
-        db_password="$(<"$CREDENTIALS_DIRECTORY/db_password")"
-        db_password="''${db_password//\'/\'\'}"
-
-        echo "CREATE ROLE \"dependency-track\" WITH LOGIN PASSWORD '$db_password' CREATEDB" > /tmp/create_role.sql
-        psql -tAc "SELECT 1 FROM pg_roles WHERE rolname='dependency-track'" | grep -q 1 || psql -tA --file="/tmp/create_role.sql"
-        psql -tAc "SELECT 1 FROM pg_database WHERE datname = 'dependency-track'" | grep -q 1 || psql -tAc 'CREATE DATABASE "dependency-track" OWNER "dependency-track"'
-      '';
-    };
-
-    services.postgresql.enable = lib.mkIf cfg.database.createLocally (lib.mkDefault true);
-
-    systemd.services."dependency-track" =
-      let
-        databaseServices =
-          if cfg.database.createLocally then
-            [
-              "dependency-track-postgresql-init.service"
-              "postgresql.target"
-            ]
-          else
-            [ ];
-      in
-      {
-        description = "Dependency Track";
-        wantedBy = [ "multi-user.target" ];
-        requires = databaseServices;
-        after = databaseServices;
-        # provide settings via env vars to allow overriding default settings.
-        environment = {
-          HOME = "%S/dependency-track";
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ cfg.settings."dt.datasource.username" ];
+      ensureUsers = [
+        {
+          name = cfg.settings."dt.datasource.username";
+          ensureDBOwnership = true;
         }
-        // renderSettings cfg.settings;
-        serviceConfig = {
-          User = "dependency-track";
-          Group = "dependency-track";
-          DynamicUser = true;
-          StateDirectory = "dependency-track";
-          LoadCredential = [
-            "db_password:${cfg.database.passwordFile}"
-          ]
-          ++
-            lib.optional cfg.settings."alpine.ldap.enabled"
-              "ldap_bind_password:${cfg.ldap.bindPasswordFile}";
-        };
-        script = ''
-          set -eou pipefail
-          shopt -s inherit_errexit
-
-          export ALPINE_DATABASE_PASSWORD_FILE="$CREDENTIALS_DIRECTORY/db_password"
-          ${lib.optionalString cfg.settings."alpine.ldap.enabled" ''
-            export ALPINE_LDAP_BIND_PASSWORD="$(<"$CREDENTIALS_DIRECTORY/ldap_bind_password")"
-          ''}
+      ];
+    };
 
-          exec ${lib.getExe pkgs.jre_headless} ${
-            lib.escapeShellArgs (
-              cfg.javaArgs
-              ++ [
-                "-DdependencyTrack.logging.level=${cfg.logLevel}"
-                "-jar"
-                "${cfg.package}/share/dependency-track/dependency-track.jar"
-                "-port"
-                "${toString cfg.port}"
-              ]
-            )
-          }
-        '';
+    systemd.services.dependency-track = {
+      description = "Dependency-Track";
+      wantedBy = [ "multi-user.target" ];
+      requires = lib.optional cfg.database.createLocally "postgresql.target";
+      after = [ "network.target" ] ++ lib.optional cfg.database.createLocally "postgresql.target";
+      environment.JDK_JAVA_OPTIONS = lib.mkIf (cfg.extraArgs != [ ]) (lib.escapeShellArgs cfg.extraArgs);
+      serviceConfig = {
+        ExecStartPre = lib.mkIf cfg.database.createLocally checkDatabase;
+        ExecStart = "${lib.getExe cfg.package} -port ${toString cfg.port}";
+        WorkingDirectory = workingDirectory;
+        LoadCredential = lib.mapAttrsToList (name: path: "${name}:${path}") cfg.credentials;
+
+        DynamicUser = true;
+        User =
+          if cfg.database.createLocally then cfg.settings."dt.datasource.username" else "dependency-track";
+        StateDirectory = "dependency-track";
+        StateDirectoryMode = "0700";
+        Restart = "on-failure";
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
       };
+    };
   };
 
   meta = {
diff --git a/nixos/tests/dependency-track.nix b/nixos/tests/dependency-track.nix
index 82580009faa9..88befb3790f5 100644
--- a/nixos/tests/dependency-track.nix
+++ b/nixos/tests/dependency-track.nix
@@ -1,77 +1,62 @@
-{ pkgs, ... }:
-let
-  dependencyTrackPort = 8081;
-in
+{ lib, ... }:
 {
   name = "dependency-track";
-  meta = {
-    maintainers = with pkgs.lib.maintainers; [
-      e1mo
-      xanderio
-    ];
-  };
-
-  nodes = {
-    server =
-      { pkgs, ... }:
-      {
-        virtualisation = {
-          cores = 2;
-          diskSize = 4096;
-          memorySize = 1024 * 2;
-        };
-
-        environment.systemPackages = with pkgs; [ curl ];
-        systemd.services.dependency-track = {
-          # source: https://github.com/DependencyTrack/dependency-track/blob/37e0ba59e8057c18a87a7a76e247a8f75677a56c/dev/scripts/data-nist-generate-dummy.sh
-          preStart = ''
-            set -euo pipefail
-
-            NIST_DIR="$HOME/.dependency-track/nist"
+  meta.maintainers = with lib.maintainers; [
+    e1mo
+    xanderio
+  ];
+
+  nodes.server =
+    { pkgs, ... }:
+    {
+      virtualisation = {
+        cores = 2;
+        memorySize = 1536;
+      };
 
-            rm -rf "$NIST_DIR"
-            mkdir -p "$NIST_DIR"
+      environment.systemPackages = [ pkgs.curl ];
 
-            for feed in $(seq "2024" "2002"); do
-              touch "$NIST_DIR/nvdcve-1.1-$feed.json.gz"
-              echo "9999999999999" > "$NIST_DIR/nvdcve-1.1-$feed.json.gz.ts"
-            done
-          '';
-        };
-        services.dependency-track = {
-          enable = true;
+      services.dependency-track = {
+        enable = true;
 
-          # The Java VM defaults (correctly) to tiny heap on this tiny
-          # VM, but that's not enough to start dependency-track.
-          javaArgs = [ "-Xmx4G" ];
+        extraArgs = [ "-Xmx768m" ];
 
-          port = dependencyTrackPort;
-          nginx.domain = "localhost";
-          database.passwordFile = "${pkgs.writeText "dbPassword" "hunter2'THE''H'''E"}";
-        };
+        port = 8081;
+        nginx.domain = "localhost";
       };
-  };
+    };
 
   testScript =
+    { nodes, ... }:
     # python
     ''
       import json
 
-      start_all()
-
       server.wait_for_unit("dependency-track.service")
-      server.wait_until_succeeds(
-        "journalctl -o cat -u dependency-track.service | grep 'Dependency-Track is ready'"
-      )
-      server.wait_for_open_port(${toString dependencyTrackPort})
+      server.wait_for_open_port(${toString nodes.server.services.dependency-track.port})
 
       with subtest("version api returns correct version"):
-        version = json.loads(
-          server.succeed("curl http://localhost/api/version")
-        )
-        assert version["version"] == "${pkgs.dependency-track.version}"
+        version = json.loads(server.succeed("curl -sf http://localhost/api/version"))
+        assert version["version"] == "${nodes.server.services.dependency-track.package.version}"
 
       with subtest("nginx serves frontend"):
-        server.succeed("curl http://localhost/ | grep \"<title>Dependency-Track</title>\"")
+        server.succeed("curl -sf http://localhost/ | grep '<title>Dependency-Track</title>'")
+        config = json.loads(server.succeed("curl -sf http://localhost/static/config.json"))
+        assert config["FEATURE_FLAGS"]["GLOBAL_VULNERABILITY_AUDIT"]
+        assert config["OIDC_SCOPE"] == "openid email profile"
+
+      with subtest("v4 migrator reaches the local database"):
+        server.succeed("sudo -u postgres createdb -O dependency-track migration-target")
+        server.succeed(
+          "systemd-run --wait --pipe -p DynamicUser=yes -p User=dependency-track"
+          " ${lib.getExe' nodes.server.services.dependency-track.package "dependency-track-v4-migrator"} bootstrap --target-url"
+          " 'jdbc:postgresql:migration-target?socketFactory=org.newsclub.net.unix.AFUNIXSocketFactory$FactoryArg&socketFactoryArg=/run/postgresql/.s.PGSQL.5432'"
+        )
+
+      with subtest("refuses to start on a v4 database"):
+        server.systemctl("stop dependency-track.service")
+        server.succeed("sudo -u postgres psql -d dependency-track -c 'CREATE TABLE \"SCHEMAVERSION\" ()'")
+        server.fail("systemctl restart dependency-track.service")
+        server.wait_until_succeeds("journalctl -u dependency-track.service | grep 'holds Dependency-Track v4 data'")
     '';
 }
