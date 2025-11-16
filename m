From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/umap: init
Date: Sun, 16 Nov 2025 13:25:12 +0000
Message-ID: <462231.patch.1567e2ab71ee@nixpkgs.nixlore.dev>
In-Reply-To: <462231@nixpkgs.nixlore.dev>
References: <462231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462231/commits/1567e2ab71eee7b86b67331d8cc3fff145553e8b
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 nixos/doc/manual/redirects.json               |  15 +
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/umap.md       |  85 +++
 nixos/modules/services/web-apps/umap.nix      | 619 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/umap/customize.nix       |  63 ++
 nixos/tests/web-apps/umap/default.nix         |  15 +
 nixos/tests/web-apps/umap/port-based.nix      |  31 +
 nixos/tests/web-apps/umap/secret-key.nix      | 129 ++++
 nixos/tests/web-apps/umap/standard.nix        |  95 +++
 pkgs/by-name/um/umap/package.nix              |   2 +
 12 files changed, 1058 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/umap.md
 create mode 100644 nixos/modules/services/web-apps/umap.nix
 create mode 100644 nixos/tests/web-apps/umap/customize.nix
 create mode 100644 nixos/tests/web-apps/umap/default.nix
 create mode 100644 nixos/tests/web-apps/umap/port-based.nix
 create mode 100644 nixos/tests/web-apps/umap/secret-key.nix
 create mode 100644 nixos/tests/web-apps/umap/standard.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index eddf3ace6215..f06c2ace50b4 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -250,6 +250,12 @@
   "module-services-tdarr-server-only": [
     "index.html#module-services-tdarr-server-only"
   ],
+  "module-services-umap-acme": [
+    "index.html#module-services-umap-acme"
+  ],
+  "module-services-umap-admin-account": [
+    "index.html#module-services-umap-admin-account"
+  ],
   "module-services-zapret2": [
     "index.html#module-services-zapret2"
   ],
@@ -286,6 +292,15 @@
   "sec-nixos-test-vms-vs-containers": [
     "index.html#sec-nixos-test-vms-vs-containers"
   ],
+  "module-services-umap": [
+    "index.html#module-services-umap"
+  ],
+  "module-services-umap-basic-usage": [
+    "index.html#module-services-umap-basic-usage"
+  ],
+  "module-services-umap-pictograms": [
+    "index.html#module-services-umap-pictograms"
+  ],
   "sec-override-nixos-test": [
     "index.html#sec-override-nixos-test"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2f59613ac859..784a0ca32d68 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -162,6 +162,8 @@
 
 - [ollaya](https://ollaya.dev), a server for local decision models, with an Ollama-style CLI and a TypeSafe-compatible API. Available as [services.ollaya](#opt-services.ollaya.enable).
 
+- [uMap](https://umap-project.org), an open-source collaborative mapping platform that lets you create maps with OpenStreetMap layers and embed them in your site. Available as [services.umap](#opt-services.umap.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 03cfc4033540..3cd32fcdfce9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1877,6 +1877,7 @@
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/tuliprox.nix
   ./services/web-apps/umami.nix
+  ./services/web-apps/umap.nix
   ./services/web-apps/vikunja.nix
   ./services/web-apps/wakapi.nix
   ./services/web-apps/wealthfolio.nix
diff --git a/nixos/modules/services/web-apps/umap.md b/nixos/modules/services/web-apps/umap.md
new file mode 100644
index 000000000000..f4b962a9ce4d
--- /dev/null
+++ b/nixos/modules/services/web-apps/umap.md
@@ -0,0 +1,85 @@
+# Umap {#module-services-umap}
+
+[Umap](https://umap-project.org/) is a tool to create custom maps with OpenStreetMap layers.
+
+## Basic Usage {#module-services-umap-basic-usage}
+
+A minimal configuration to run Umap:
+
+```nix
+{
+  services.umap = {
+    enable = true;
+    settings.SITE_URL = "https://umap.example.com";
+  };
+}
+```
+
+## Share a TLS certificate {#module-services-umap-acme}
+
+```nix
+{
+  security.acme.certs."example.com".extraDomainNames = [ "umap.example.com" ];
+  services.nginx.virtualHosts."umap.example.com".useACMEHost = "example.com";
+}
+```
+
+The module requests a dedicated ACME certificate for the host in
+{option}`services.umap.settings.SITE_URL`. Selecting an existing certificate on
+the virtual host suppresses that request, which keeps several subdomains on a
+single certificate and away from the Let's Encrypt
+[rate limit](https://letsencrypt.org/docs/rate-limits).
+
+## Create an admin account {#module-services-umap-admin-account}
+
+Umap manages users, maps and tile layers through the Django admin site. Create an
+account that can reach it:
+
+```bash
+umap-manage createsuperuser
+```
+
+This prompts for a username, email and password. Log in at `$SITE_URL/admin/`.
+
+The preconfigured CARTO tile layer does not work out of the box, since CARTO now
+requires an API key. Replace it under *Tile layers*, for example with the
+standard OpenStreetMap tiles at
+`https://tile.openstreetmap.org/{z}/{x}/{y}.png`. See the
+[upstream documentation](https://docs.umap-project.org/en/stable/config/admin/).
+
+## Marker icons {#module-services-umap-pictograms}
+
+Umap ships no marker icons of its own, so this module serves the
+[Osmic](https://github.com/gmgeo/osmic) collection from the Nix store. The
+[upstream documentation](https://docs.umap-project.org/en/stable/config/icons/)
+lists other icon libraries to choose from.
+
+Icons must sit directly in `pictograms/<category>/`. Umap scans one level of
+categories and silently ignores anything deeper, so a set that ships a flat
+icon directory, such as [Pinhead](https://github.com/waysidemapping/pinhead),
+lands in a single category unless you group it yourself:
+
+```nix
+let
+  pinhead = pkgs.runCommand "pinhead-pictograms" { } ''
+    install -Dm444 -t $out/pictograms/pinhead ${
+      pkgs.fetchFromGitHub {
+        owner = "waysidemapping";
+        repo = "pinhead";
+        tag = "v15.25.0";
+        hash = "sha256-J2dTXUaZ40e11T9Bs4wAmPo4Dlt1YMWzEXcRh+8rqe8=";
+      }
+    }/icons/*.svg
+  '';
+in
+{
+  services.umap.settings.UMAP_PICTOGRAMS_COLLECTIONS.Pinhead = {
+    path = "${pinhead}";
+    attribution = "Wayside Mapping";
+  };
+}
+```
+
+Osmic is still served alongside it; wrap the value in `lib.mkForce` to serve
+Pinhead alone. Maps keep the URL of every icon they use, so dropping Osmic
+breaks the markers of an existing map that point at one of its icons.
diff --git a/nixos/modules/services/web-apps/umap.nix b/nixos/modules/services/web-apps/umap.nix
new file mode 100644
index 000000000000..44b88d2aa7b5
--- /dev/null
+++ b/nixos/modules/services/web-apps/umap.nix
@@ -0,0 +1,619 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) types;
+  cfg = config.services.umap;
+  settingsFormat = pkgs.formats.pythonVars { };
+  cacheDir = "/var/cache/umap";
+
+  generatedKeyFile = "${cfg.stateDir}/secretkey";
+  generateKey = cfg.secretKeyFile == null;
+
+  # The key is passed as a systemd credential, so that only root has to read a
+  # supplied file. Its directory is named after the unit, which differs between
+  # the service and umap-manage, hence the lookup at runtime. Upstream's
+  # SECRET_KEY environment variable keeps working and takes precedence.
+  secretKey = pkgs.writeText "umap-secret-key.py" ''
+    import os
+
+    if not os.environ.get("SECRET_KEY"):
+        with open(os.path.join(os.environ["CREDENTIALS_DIRECTORY"], "secret-key")) as f:
+            SECRET_KEY = f.read().strip()
+  '';
+
+  # Read first, so that settings and extraConfig can still override the key.
+  configFile = pkgs.concatText "umap.conf" (
+    [
+      secretKey
+      (settingsFormat.generate "umap.conf" cfg.settings)
+    ]
+    ++ lib.optional (cfg.extraConfig != "") (pkgs.writeText "umap-extra.conf" cfg.extraConfig)
+  );
+
+  # Only these end up in STATICFILES_DIRS (see umap/settings/__init__.py), so an
+  # unrelated setting does not recollect the statics. extraConfig is excluded as
+  # well: it may read secrets at runtime.
+  staticConf = settingsFormat.generate "umap-static.conf" (
+    lib.filterAttrs (
+      name: _:
+      lib.elem name [
+        "STATICFILES_DIRS"
+        "UMAP_CUSTOM_STATICS"
+        "UMAP_PICTOGRAMS_COLLECTIONS"
+      ]
+    ) cfg.settings
+  );
+
+  staticRoot = pkgs.runCommand "umap-${cfg.package.version}-static" {
+    UMAP_SETTINGS = staticConf;
+    STATIC_ROOT = placeholder "out";
+  } "${lib.getExe cfg.package} collectstatic --no-input";
+
+  # Osmic ships only its source icons, which fill their canvas edge to edge
+  # because they are meant to be drawn at exactly that size on a map tile. Umap
+  # displays a pictogram in a 24px square instead, which blows the glyph up
+  # until it touches the marker border, so let osmic's own export tool inset it
+  # by 4px. See tools/export.md in osmic for this config.
+  osmicExport = (pkgs.formats.yaml { }).generate "osmic-export.yaml" {
+    format = "svg";
+    # The export runs per category, so its input is whatever --input points at
+    # and the icons go straight into the directory --output names.
+    input = [ { name = ""; } ];
+    subdirs = false;
+    # Export a single size per icon: the name carries the padded canvas size,
+    # and umap stores the icon URL in every marker that uses it.
+    size_filter = 14;
+    global_style.padding = 4;
+  };
+
+  # Umap scans one level of categories below a `pictograms` root; osmic is already split that way.
+  osmicPictograms = pkgs.runCommand "umap-pictograms-osmic-${pkgs.osmic.version}" { } ''
+    for category in ${pkgs.osmic}/share/osmic/icons/*; do
+      icons=$out/pictograms/$(basename "$category")
+      ${lib.getExe pkgs.osmic} --input "$category" --output "$icons" ${osmicExport}
+      for icon in "$icons"/*.svg; do
+        mv "$icon" "''${icon%-*}.svg"
+      done
+    done
+  '';
+
+  env = {
+    HOME = cfg.stateDir;
+    STATIC_ROOT = staticRoot;
+    UMAP_SETTINGS = "${configFile}";
+  }
+  # Umap builds DATABASES before it reads the settings file, so DATABASE_URL
+  # only takes effect as an environment variable.
+  // lib.optionalAttrs (cfg.settings.DATABASE_URL != null) {
+    DATABASE_URL = cfg.settings.DATABASE_URL;
+  };
+
+  environmentFiles = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+
+  credentials = [ "secret-key:${lib.defaultTo generatedKeyFile cfg.secretKeyFile}" ];
+
+  # systemd parses the environment files, so umap-manage and the service agree
+  # on quoting and escaping.
+  manageArgs = lib.escapeShellArgs (
+    [
+      "--uid=umap"
+      "--gid=umap"
+      "--working-directory=${cfg.stateDir}"
+    ]
+    ++ map (f: "--property=EnvironmentFile=${f}") environmentFiles
+    ++ map (c: "--property=LoadCredential=${c}") credentials
+    ++ lib.mapAttrsToList (name: value: "--setenv=${name}=${value}") env
+    # systemd-run does not inherit the invoking environment, and a valueless
+    # --setenv forwards the caller's value, so `createsuperuser --noinput` works.
+    ++ map (name: "--setenv=${name}") [
+      "DJANGO_SUPERUSER_PASSWORD"
+      "DJANGO_SUPERUSER_USERNAME"
+      "DJANGO_SUPERUSER_EMAIL"
+    ]
+    ++ [
+      "--pty"
+      "--pipe"
+      "--wait"
+      "--collect"
+      "--quiet"
+      "--service-type=exec"
+      "--"
+      (lib.getExe cfg.package)
+    ]
+  );
+
+  manage = pkgs.writeShellScriptBin "umap-manage" ''
+    exec ${lib.getExe' config.systemd.package "systemd-run"} ${manageArgs} "$@"
+  '';
+
+  serviceDeps =
+    lib.optionals cfg.database.createLocally [
+      "postgresql.target"
+      "umap-dbsetup.service"
+    ]
+    ++ lib.optional cfg.redis.createLocally "redis-umap.service"
+    ++ lib.optional generateKey "umap-secretkey.service";
+
+  bracketIPv6 = addr: if lib.hasInfix ":" addr then "[${addr}]" else addr;
+
+  listen =
+    if cfg.port != null then
+      {
+        serveArgs = "--host ${cfg.host} --port ${toString cfg.port}";
+        upstream = "${bracketIPv6 cfg.host}:${toString cfg.port}";
+      }
+    else
+      {
+        # See: https://github.com/Kludex/uvicorn/pull/796/changes
+        # Weirdly the exlicit mention was removed in a restructure: https://github.com/Kludex/uvicorn/commit/84dd2c4#diff-7f6254f34e124b6ff67f63aacb73b5252aa8e2b8afe712f48cdd3b32a24f908cL283
+        # We could also set CSRF_TRUSTED_ORIGINS. I am not sure which is better...
+        serveArgs = "--forwarded-allow-ips '*' --uds ${cfg.unixSocket}";
+        upstream = "unix:${cfg.unixSocket}";
+      };
+
+  privilegedPort = cfg.port != null && cfg.port < 1024;
+
+  urlHasProtocol = lib.hasInfix "://" cfg.settings.SITE_URL;
+  urlParts = lib.splitString "://" cfg.settings.SITE_URL;
+  urlProto = builtins.elemAt urlParts 0;
+  # Not elemAt 1: a protocol-less SITE_URL would abort the merge before the
+  # assertion below can report it.
+  urlDomain = lib.last urlParts;
+
+  # When set, umap delegates datalayer serving to nginx.
+  xAccel = cfg.settings.UMAP_XSENDFILE_HEADER != null;
+in
+{
+  options.services.umap = {
+    enable = lib.mkEnableOption "Umap server";
+    package = lib.mkPackageOption pkgs "umap" { };
+    host = lib.mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = "The host name or IP address the server should listen on.";
+    };
+    port = lib.mkOption {
+      type = types.nullOr types.port;
+      default = null;
+      example = 9090;
+      description = "The port Umap listens on. Leave unset to use the unix socket at {option}`services.umap.unixSocket`.";
+    };
+
+    unixSocket = lib.mkOption {
+      type = types.path;
+      readOnly = true;
+      default = "/run/umap/umap.sock";
+      description = ''
+        The socket Umap listens on when {option}`services.umap.port` is unset.
+        Read-only, because it is provided by systemd's `RuntimeDirectory=`.
+      '';
+    };
+
+    stateDir = lib.mkOption {
+      type = types.path;
+      readOnly = true;
+      default = "/var/lib/umap";
+      description = ''
+        The directory holding the uploaded media and the generated secret key.
+        Read-only, because it is provided by systemd's `StateDirectory=`.
+      '';
+    };
+
+    secretKeyFile = lib.mkOption {
+      description = ''
+        File holding the secret key Django signs with. It is passed as a systemd
+        credential, so it only has to be readable by root.
+
+        When unset, a key is generated in `secretkey` inside
+        {option}`services.umap.stateDir`.
+      '';
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/umap-secret-key";
+    };
+
+    environmentFile = lib.mkOption {
+      description = ''
+        Environment file to be passed to the systemd service.
+        Useful for passing secrets to the service to prevent them from being
+        world-readable in the Nix store.
+      '';
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/var/lib/secrets/umap";
+    };
+
+    extraConfig = lib.mkOption {
+      description = ''
+        Additional Python code to append to the umap configuration file.
+        This is useful for reading secrets from files at runtime, keeping
+        them out of the Nix store.
+
+        To read individual settings from separate files:
+        ```python
+        with open("/run/secrets/oidc-secret") as _f:
+            SOCIAL_AUTH_OIDC_SECRET = _f.read().strip()
+        ```
+
+        To load all settings from a single Python file:
+        ```python
+        exec(open("/run/secrets/umap-settings.py").read())
+        ```
+
+        `UMAP_CUSTOM_STATICS` and `UMAP_PICTOGRAMS_COLLECTIONS` belong in
+        {option}`services.umap.settings`: the statics are collected from those,
+        not from this.
+      '';
+      type = types.lines;
+      default = "";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          DATABASE_URL = lib.mkOption {
+            type = types.nullOr types.str;
+            default =
+              if cfg.database.createLocally then "postgres:///umap?host=/run/postgresql&user=umap" else null;
+            defaultText = lib.literalMD "the local PostgreSQL socket when {option}`services.umap.database.createLocally` is enabled, otherwise `null`";
+            description = ''
+              Database connection URI.
+
+              A value set here is world-readable in the Nix store; use
+              {option}`services.umap.environmentFile` when it carries credentials.
+            '';
+            example = "postgres://localhost/umap";
+          };
+          REDIS_URL = lib.mkOption {
+            type = types.nullOr types.str;
+            default = if cfg.redis.createLocally then "unix:///run/redis-umap/redis.sock" else null;
+            defaultText = lib.literalMD "the local Redis socket when {option}`services.umap.redis.createLocally` is enabled, otherwise `null`";
+            description = "Redis connection URI for realtime features.";
+            example = "redis://localhost:6379";
+          };
+          UMAP_ALLOW_ANONYMOUS = lib.mkOption {
+            type = types.bool;
+            default = true;
+            description = "Whether to allow anonymous map creation.";
+          };
+          UMAP_PICTOGRAMS_COLLECTIONS = lib.mkOption {
+            type = types.attrsOf (types.attrsOf types.str);
+            description = ''
+              Marker icon collections, keyed by the name Umap lists them under.
+              Each `path` holds a `pictograms` directory with one subdirectory
+              per category, as described in the
+              [upstream documentation](https://docs.umap-project.org/en/stable/config/icons/).
+
+              The [Osmic](https://github.com/gmgeo/osmic) set is served
+              alongside whatever is defined here; use `lib.mkForce` to serve
+              only your own collections.
+
+              Maps store the URL of every icon they use, so renaming a category
+              or removing a collection breaks the markers that reference it.
+            '';
+            example = lib.literalExpression ''
+              {
+                Pinhead = {
+                  path = "''${pinheadPictograms}";
+                  attribution = "Wayside Mapping";
+                };
+              }
+            '';
+          };
+          SITE_URL = lib.mkOption {
+            type = types.str;
+            default = "";
+            description = "The final URL of your instance, including the protocol.";
+            example = "http://umap.org";
+          };
+          UMAP_XSENDFILE_HEADER = lib.mkOption {
+            type = types.nullOr types.str;
+            default = if cfg.nginx.enable then "X-Accel-Redirect" else null;
+            defaultText = lib.literalExpression ''if config.services.umap.nginx.enable then "X-Accel-Redirect" else null'';
+            description = "Header used to delegate datalayer serving to the reverse proxy. Requires the matching `/internal/` nginx location, which this module sets up.";
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Extra configuration options to append or override.
+        For available and default option values see
+        [upstream configuration file](https://docs.umap-project.org/en/stable/config/settings/)
+      '';
+    };
+
+    database.createLocally = lib.mkEnableOption "the creation of a local database instance" // {
+      default = true;
+    };
+
+    redis.createLocally = lib.mkEnableOption "the creation of a local Redis instance" // {
+      default = true;
+    };
+
+    nginx.enable = lib.mkEnableOption "an Nginx reverse proxy for Umap" // {
+      default = true;
+    };
+
+    openFirewall = lib.mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for Umap.
+        This adds `services.umap.port` to `networking.firewall.allowedTCPPorts`.
+      '';
+    };
+  };
+  config = lib.mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion = !cfg.nginx.enable || cfg.settings.SITE_URL != "";
+        message = "services.umap.settings.SITE_URL must be set when services.umap.nginx.enable is true.";
+      }
+      {
+        assertion = !cfg.nginx.enable || cfg.settings.SITE_URL == "" || urlHasProtocol;
+        message = "services.umap.settings.SITE_URL must include the protocol (e.g. \"https://umap.org\") when services.umap.nginx.enable is true.";
+      }
+      {
+        assertion =
+          !cfg.nginx.enable
+          || cfg.settings.SITE_URL == ""
+          || !urlHasProtocol
+          || !(lib.hasInfix "/" urlDomain || lib.hasInfix ":" urlDomain);
+        message = "services.umap.settings.SITE_URL must be just the protocol and host (e.g. \"https://umap.org\"); a port, path or trailing slash is not supported when services.umap.nginx.enable is true.";
+      }
+      {
+        assertion =
+          cfg.database.createLocally || cfg.settings.DATABASE_URL != null || cfg.environmentFile != null;
+        message = "services.umap.settings.DATABASE_URL must be set, or provided via services.umap.environmentFile, when services.umap.database.createLocally is disabled.";
+      }
+    ];
+
+    warnings =
+      lib.optional (cfg.settings ? SECRET_KEY)
+        "services.umap.settings.SECRET_KEY is insecure. Either leave it empty and one will be generated or set it via services.umap.secretKeyFile";
+
+    environment.systemPackages = [ manage ];
+
+    services.umap.settings = {
+      # A plain definition, so a collection added here merges with the default.
+      UMAP_PICTOGRAMS_COLLECTIONS.Osmic = {
+        path = "${osmicPictograms}";
+        attribution = "Osmic";
+      };
+      REALTIME_ENABLED = lib.mkOptionDefault cfg.redis.createLocally;
+      MEDIA_ROOT = lib.mkOptionDefault "${cfg.stateDir}/uploads";
+      AJAX_PROXY_CACHE_DIR = lib.mkOptionDefault cacheDir;
+      # nginx (umap group) serves uploaded media, which the service UMask would otherwise create unreadable.
+      FILE_UPLOAD_DIRECTORY_PERMISSIONS = lib.mkOptionDefault (settingsFormat.lib.mkRaw "0o750");
+      LOGGING = lib.mkOptionDefault {
+        version = 1;
+        formatters.precise.format = "[%(levelname)s@%(name)s] %(message)s";
+        disable_existing_loggers = false;
+        handlers.console = {
+          class = "logging.StreamHandler";
+          formatter = "precise";
+        };
+        root = {
+          level = "WARNING";
+          handlers = [ "console" ];
+        };
+        loggers = {
+          umap = {
+            level = "INFO";
+            handlers = [ "console" ];
+            propagate = false;
+          };
+          django = {
+            level = "INFO";
+            handlers = [ "console" ];
+            propagate = false;
+          };
+        };
+      };
+    };
+
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      extensions = p: [ p.postgis ];
+      ensureDatabases = [ "umap" ];
+      ensureUsers = [
+        {
+          name = "umap";
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    systemd.services.umap-dbsetup = lib.mkIf cfg.database.createLocally {
+      description = "Umap database setup";
+      requires = [ "postgresql.target" ];
+      after = [
+        "network.target"
+        "postgresql.target"
+      ];
+      script = ''
+        ${config.services.postgresql.package}/bin/psql umap -c "CREATE EXTENSION IF NOT EXISTS postgis"
+      '';
+      serviceConfig = {
+        Type = "oneshot";
+        User = config.services.postgresql.superUser;
+      };
+    };
+
+    # A separate unit, because every umap command reads the settings, which open
+    # the key, and systemd resolves the credential before the service runs.
+    systemd.services.umap-secretkey = lib.mkIf generateKey {
+      description = "Umap secret key generation";
+      script = ''
+        if [ ! -s ${generatedKeyFile} ]; then
+          ${lib.getExe pkgs.openssl} rand -base64 48 > ${generatedKeyFile}
+        fi
+      '';
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        User = "umap";
+        Group = "umap";
+        StateDirectory = "umap";
+        UMask = "0077";
+      };
+    };
+
+    services.redis.servers.umap = lib.mkIf cfg.redis.createLocally {
+      enable = true;
+      user = "umap";
+      unixSocket = "/run/redis-umap/redis.sock";
+      unixSocketPerm = 660;
+    };
+
+    systemd.services.umap = {
+      description = "Umap server";
+      wantedBy = [ "multi-user.target" ];
+      requires = serviceDeps;
+      after = [ "network.target" ] ++ serviceDeps;
+      path = [ cfg.package ];
+      environment = env;
+
+      preStart = "umap migrate --no-input";
+
+      script = ''
+        ${cfg.package}/bin/umap-serve --proxy-headers ${listen.serveArgs} --no-access-log
+      '';
+
+      serviceConfig = {
+        EnvironmentFile = environmentFiles;
+        LoadCredential = credentials;
+        WorkingDirectory = cfg.stateDir;
+        StateDirectory = "umap";
+        CacheDirectory = "umap";
+        RuntimeDirectory = "umap";
+        RuntimeDirectoryMode = "0755";
+        User = "umap";
+        Group = "umap";
+        # Hardening
+        PrivateTmp = true;
+        NoNewPrivileges = true;
+        RestrictSUIDSGID = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        RemoveIPC = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        LockPersonality = true;
+        ProtectKernelTunables = true;
+        ProtectHostname = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        ProtectProc = "invisible";
+        MemoryDenyWriteExecute = true;
+        RestrictNamespaces = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        UMask = "0077";
+        CapabilityBoundingSet = if privilegedPort then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
+        AmbientCapabilities = lib.optionals privilegedPort [ "CAP_NET_BIND_SERVICE" ];
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        DevicePolicy = "closed";
+        ProcSubset = "pid";
+        # A private user cannot have process capabilities on the host user
+        # namespace, so CAP_NET_BIND_SERVICE above would have no effect.
+        PrivateUsers = !privilegedPort;
+      };
+    };
+
+    systemd.services.nginx.serviceConfig.SupplementaryGroups = lib.mkIf cfg.nginx.enable [ "umap" ];
+
+    users.groups.umap = { };
+    users.users.umap = {
+      isSystemUser = true;
+      group = "umap";
+    };
+
+    services.nginx = lib.mkIf (cfg.nginx.enable && cfg.settings.SITE_URL != "") {
+      enable = lib.mkDefault true;
+      upstreams.umap.servers.${listen.upstream} = { };
+      recommendedGzipSettings = lib.mkDefault true;
+      recommendedOptimisation = lib.mkDefault true;
+      recommendedProxySettings = lib.mkDefault true;
+      recommendedTlsSettings = lib.mkDefault true;
+      virtualHosts."${urlDomain}" = {
+        forceSSL = lib.mkDefault (urlProto == "https");
+        enableACME = lib.mkDefault (
+          urlProto == "https" && config.services.nginx.virtualHosts.${urlDomain}.useACMEHost == null
+        );
+        locations = {
+          "/" = {
+            proxyPass = "http://umap";
+            proxyWebsockets = true;
+            extraConfig = ''
+              proxy_buffering off;
+            '';
+          };
+          "/static/" = {
+            alias = "${staticRoot}/";
+            extraConfig = ''
+              autoindex off;
+              access_log off;
+              log_not_found off;
+            '';
+          };
+          "/uploads/" = {
+            alias = "${cfg.stateDir}/uploads/";
+            extraConfig = ''
+              autoindex off;
+              access_log off;
+            '';
+          };
+          # Datalayers are permission-checked by the app and served via /internal/.
+          "/uploads/datalayer/" = {
+            return = 404;
+          };
+        }
+        // lib.optionalAttrs xAccel {
+          # X-Accel-Redirect target the app uses to hand datalayer serving to nginx.
+          "/internal/" = {
+            alias = "${cfg.stateDir}/uploads/";
+            extraConfig = ''
+              internal;
+              gzip_static on;
+              gzip_vary on;
+              add_header X-DataLayer-Version $upstream_http_x_datalayer_version;
+            '';
+          };
+        };
+      };
+    };
+
+    networking.firewall = lib.mkIf (cfg.openFirewall && cfg.port != null) {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+
+  meta = {
+    doc = ./umap.md;
+    maintainers =
+      with lib.maintainers;
+      [
+        LorenzBischof
+        jcollie
+      ]
+      ++ lib.teams.geospatial.members
+      ++ lib.teams.ngi.members;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fceae8099fb1..30323f5bd36d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1975,6 +1975,7 @@ in
   udp514-journal = runTest ./udp514-journal.nix;
   ulogd = runTest ./ulogd/ulogd.nix;
   umami = runTest ./web-apps/umami.nix;
+  umap = import ./web-apps/umap { inherit runTestOn; };
   umurmur = runTest ./umurmur.nix;
   unbound = runTest ./unbound.nix;
   unifi = runTest ./unifi.nix;
diff --git a/nixos/tests/web-apps/umap/customize.nix b/nixos/tests/web-apps/umap/customize.nix
new file mode 100644
index 000000000000..aa49dddafa7c
--- /dev/null
+++ b/nixos/tests/web-apps/umap/customize.nix
@@ -0,0 +1,63 @@
+{ pkgs, ... }:
+let
+  pictograms = pkgs.runCommand "umap-test-pictograms" { } ''
+    mkdir -p $out/pictograms/test
+    printf 'pictogram-collection-ok' > $out/pictograms/test/marker.svg
+  '';
+  customStatics = pkgs.writeTextDir "custom/test-custom.css" "body { color: red; }";
+in
+{
+  name = "umap-customize";
+
+  meta.maintainers = pkgs.umap.meta.maintainers;
+
+  nodes.machine =
+    { ... }:
+    {
+      services.umap = {
+        enable = true;
+        settings = {
+          SITE_URL = "http://localhost";
+          SITE_NAME = "umap-from-settings";
+          UMAP_PICTOGRAMS_COLLECTIONS.Test.path = "${pictograms}";
+          UMAP_CUSTOM_STATICS = "${customStatics}";
+        };
+        extraConfig = ''
+          SITE_NAME = "umap-from-extra-config"
+        '';
+      };
+    };
+
+  testScript = ''
+    import re
+
+    machine.wait_for_unit("umap.service")
+    machine.wait_for_unit("nginx.service")
+
+    machine.wait_for_open_port(80)
+    machine.wait_until_succeeds("curl -sSfL http://localhost/ | grep -i umap")
+
+    with subtest("extraConfig is appended after the settings"):
+        page = machine.succeed("curl -sSfL http://localhost/")
+        assert "umap-from-extra-config" in page
+        assert "umap-from-settings" not in page
+
+    with subtest("Custom static file is served through its manifest URL"):
+        src = machine.succeed(
+            "umap-manage shell -c \"from django.templatetags.static import static; "
+            "print(static('custom/test-custom.css'))\""
+        ).strip().splitlines()[-1]
+        machine.succeed(f"curl -sSfL http://localhost{src} | grep -q red")
+
+    # Umap lists the collection from its configured path, while the icons are
+    # served from the static root this setting had to rebuild. Maps store the
+    # URL of every icon they use, so a collection added here must not displace
+    # the packaged one.
+    with subtest("Pictogram collection is added next to the packaged one"):
+        collections = machine.succeed("curl -sSfL http://localhost/pictogram/json/")
+        assert "Osmic" in collections, "the packaged collection was replaced"
+        src = re.search(r"/static/pictograms/test/[^\"]+", collections)
+        assert src, f"the added collection is not listed in: {collections}"
+        machine.succeed(f"curl -sSfL http://localhost{src.group(0)} | grep -q pictogram-collection-ok")
+  '';
+}
diff --git a/nixos/tests/web-apps/umap/default.nix b/nixos/tests/web-apps/umap/default.nix
new file mode 100644
index 000000000000..718bad1ccfe3
--- /dev/null
+++ b/nixos/tests/web-apps/umap/default.nix
@@ -0,0 +1,15 @@
+{
+  runTestOn,
+}:
+let
+  supportedSystems = [
+    "x86_64-linux"
+    "aarch64-linux"
+  ];
+in
+{
+  standard = runTestOn supportedSystems ./standard.nix;
+  port-based = runTestOn supportedSystems ./port-based.nix;
+  secret-key = runTestOn supportedSystems ./secret-key.nix;
+  customize = runTestOn supportedSystems ./customize.nix;
+}
diff --git a/nixos/tests/web-apps/umap/port-based.nix b/nixos/tests/web-apps/umap/port-based.nix
new file mode 100644
index 000000000000..56d34f599881
--- /dev/null
+++ b/nixos/tests/web-apps/umap/port-based.nix
@@ -0,0 +1,31 @@
+{ pkgs, ... }:
+{
+  name = "umap-port-based";
+
+  meta.maintainers = pkgs.umap.meta.maintainers;
+
+  nodes.machine =
+    { ... }:
+    {
+      services.umap = {
+        enable = true;
+        # Deliberately privileged: this is the only configuration in which the
+        # service keeps CAP_NET_BIND_SERVICE and runs without PrivateUsers.
+        port = 81;
+        settings.SITE_URL = "http://localhost";
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("umap.service")
+    machine.wait_for_unit("nginx.service")
+
+    machine.wait_for_open_port(80)
+
+    with subtest("Umap binds the privileged port itself"):
+        machine.wait_until_succeeds("curl -sSfL http://localhost:81/ | grep -i umap")
+
+    with subtest("Nginx proxies to the port-based backend"):
+        machine.succeed("curl -sSfL http://localhost/ | grep -i umap")
+  '';
+}
diff --git a/nixos/tests/web-apps/umap/secret-key.nix b/nixos/tests/web-apps/umap/secret-key.nix
new file mode 100644
index 000000000000..8be3e7120ccc
--- /dev/null
+++ b/nixos/tests/web-apps/umap/secret-key.nix
@@ -0,0 +1,129 @@
+{ pkgs, ... }:
+let
+  suppliedKeyFile = "/run/umap-secret-key";
+  suppliedKey = "supplied-secret-key";
+  environmentFile = "/run/umap-environment";
+  environmentKey = "environment-secret-key";
+in
+{
+  name = "umap-secret-key";
+
+  meta.maintainers = pkgs.umap.meta.maintainers;
+
+  nodes = {
+    generated =
+      { ... }:
+      {
+        services.umap = {
+          enable = true;
+          settings.SITE_URL = "http://localhost";
+        };
+      };
+
+    supplied =
+      { ... }:
+      {
+        services.umap = {
+          enable = true;
+          secretKeyFile = suppliedKeyFile;
+          settings.SITE_URL = "http://localhost";
+        };
+
+        # Readable by root only: the service receives it as a systemd credential.
+        systemd.tmpfiles.rules = [ "f ${suppliedKeyFile} 0400 root root - ${suppliedKey}" ];
+      };
+
+    environment =
+      { ... }:
+      {
+        services.umap = {
+          inherit environmentFile;
+          enable = true;
+          settings.SITE_URL = "http://localhost";
+        };
+
+        systemd.tmpfiles.rules = [
+          "f ${environmentFile} 0400 root root - SECRET_KEY=${environmentKey}"
+        ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      # Read-only options, so all nodes agree on them.
+      inherit (nodes.generated.services.umap) stateDir unixSocket;
+      generatedKeyFile = "${stateDir}/secretkey";
+    in
+    ''
+      import re
+
+
+      def live_key(machine):
+          output = machine.succeed(
+              "umap-manage shell -c \""
+              "from django.conf import settings; "
+              "print('KEY', settings.SECRET_KEY)\""
+          )
+          match = re.search(r"^KEY (.+)$", output, re.MULTILINE)
+          assert match, f"could not read the live secret key from: {output}"
+          return match.group(1)
+
+
+      def assert_signature_is_accepted(machine):
+          # The service only accepts a signature from umap-manage if both
+          # resolved the same key; otherwise the redirect is replaced by a 403.
+          output = machine.succeed(
+              "umap-manage shell -c \""
+              "from umap.models import Map; "
+              "from django.contrib.gis.geos import Point; "
+              "map_obj = Map.objects.create(name='SecretKeyTest', center=Point(0, 0), zoom=5); "
+              "print('URL', map_obj.get_anonymous_edit_url())\""
+          )
+          match = re.search(r"^URL (\S+)$", output, re.MULTILINE)
+          assert match, f"could not read the anonymous edit url from: {output}"
+          edit_url = match.group(1)
+
+          def status(url):
+              # Not followed: the redirect target is the map itself, which is private.
+              return machine.succeed(f"curl -s -o /dev/null -w %{{http_code}} {url}").strip()
+
+          assert status(edit_url) == "302"
+          assert status(edit_url + "x") == "403", "a bad signature was accepted"
+
+
+      start_all()
+
+      for machine in [generated, supplied, environment]:
+          machine.wait_for_unit("umap.service")
+          machine.wait_for_file("${unixSocket}")
+
+      # Only this node checks a signature over HTTP, and the socket exists
+      # before uvicorn serves, so nginx answers 502 for a moment after startup.
+      generated.wait_until_succeeds("curl -sSf -o /dev/null http://localhost/")
+
+      with subtest("A key is generated when none is supplied"):
+          assert generated.succeed("stat -c %a ${generatedKeyFile}").strip() == "600"
+          key = generated.succeed("cat ${generatedKeyFile}").strip()
+          assert key, "no key was written"
+          assert live_key(generated) == key
+          assert_signature_is_accepted(generated)
+
+      with subtest("The generation is not repeated once a key exists"):
+          # Rotating the key on every start would invalidate all sessions and
+          # anonymous edit links.
+          generated.systemctl("restart umap-secretkey.service")
+          assert generated.succeed("cat ${generatedKeyFile}").strip() == key
+
+      with subtest("A supplied key is read without the service user reading the file"):
+          supplied.fail("runuser -u umap -- cat ${suppliedKeyFile}")
+          supplied.fail("test -e ${generatedKeyFile}")
+          assert live_key(supplied) == "${suppliedKey}"
+
+      with subtest("A key from the environment file wins over the generated one"):
+          # The generated key is still written: systemd resolves the credential
+          # before the service runs, whatever the environment file holds.
+          assert environment.succeed("cat ${generatedKeyFile}").strip()
+          assert live_key(environment) == "${environmentKey}"
+    '';
+}
diff --git a/nixos/tests/web-apps/umap/standard.nix b/nixos/tests/web-apps/umap/standard.nix
new file mode 100644
index 000000000000..c1daa7fe1889
--- /dev/null
+++ b/nixos/tests/web-apps/umap/standard.nix
@@ -0,0 +1,95 @@
+{ pkgs, ... }:
+{
+  name = "umap-standard";
+
+  meta.maintainers = pkgs.umap.meta.maintainers;
+
+  nodes.machine =
+    { ... }:
+    {
+      services.umap = {
+        enable = true;
+        settings.SITE_URL = "http://localhost";
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      staticRoot = nodes.machine.systemd.services.umap.environment.STATIC_ROOT;
+    in
+    ''
+      import json
+      import re
+
+      machine.wait_for_unit("umap.service")
+      machine.wait_for_unit("nginx.service")
+
+      machine.wait_for_open_port(80)
+      # The socket exists before uvicorn is serving, so nginx answers 502 for a
+      # moment after startup.
+      machine.wait_until_succeeds("curl -sSfL http://localhost/ | grep -i umap")
+
+      with subtest("Static files are served"):
+          manifest = json.loads(machine.succeed("cat ${staticRoot}/staticfiles.json"))
+          machine.succeed("curl -sSfL http://localhost/static/" + manifest["paths"]["umap/base.css"])
+          # Not every URL goes through the manifest: the default marker icon and
+          # the pictogram sources below are requested unhashed.
+          machine.succeed("curl -sSfL -o /dev/null http://localhost/static/umap/img/marker.svg")
+          # Umap lists the collection from its configured path, so the icons have
+          # to be in the static root as well.
+          machine.succeed("curl -sSfL http://localhost/pictogram/json/ | grep -q Osmic")
+          machine.succeed(
+              "curl -sSfL -o /dev/null http://localhost/static/pictograms/transport/airport.svg"
+          )
+
+      with subtest("The umap user can reach the local Redis socket"):
+          machine.succeed(
+              "umap-manage shell -c \""
+              "import redis; from django.conf import settings; "
+              "assert redis.from_url(settings.REDIS_URL).ping()\""
+          )
+
+      output = machine.succeed("""
+        umap-manage shell -c "\
+      from umap.models import Map, DataLayer
+      from django.contrib.gis.geos import Point
+      from django.core.files.base import ContentFile
+      import json
+      import uuid
+
+      map_obj = Map.objects.create(name='TestMap', center=Point(0, 0), zoom=5, share_status=Map.PUBLIC)
+      layer = DataLayer.objects.create(uuid=uuid.uuid4(), map=map_obj, name='TestLayer')
+
+      feature = {'type': 'Feature', 'geometry': {'type': 'Point', 'coordinates': [0, 0]}, 'properties': {'name': 'datalayer-xaccel-ok'}}
+      geojson_data = {'type': 'FeatureCollection', 'features': [feature]}
+
+      layer.geojson.save('data.geojson', ContentFile(json.dumps(geojson_data)))
+      print('RESULT', map_obj.pk, layer.uuid, layer.geojson.name)
+        "
+      """)
+      match = re.search(r"RESULT (\d+) (\S+) (\S+)", output)
+      assert match, f"could not parse map id / layer uuid from: {output}"
+      map_id, layer_uuid, geojson_name = match.group(1), match.group(2), match.group(3)
+
+      with subtest("Datalayer is served via the app using X-Accel-Redirect"):
+          machine.succeed(
+              f"curl -sSfL http://localhost/datalayer/{map_id}/{layer_uuid}/ | grep -q datalayer-xaccel-ok"
+          )
+
+      with subtest("Datalayers cannot be fetched directly from /uploads/"):
+          machine.fail(f"curl -sSf http://localhost/uploads/{geojson_name}")
+
+      with subtest("Uploaded pictogram is served from /uploads/"):
+          machine.succeed("""
+            umap-manage shell -c "\
+      from umap.models import Pictogram
+      from django.core.files.base import ContentFile
+
+      pictogram = Pictogram.objects.create(name='DbIcon', attribution='Test')
+      pictogram.pictogram.save('icon.svg', ContentFile('db-pictogram-ok'))
+            "
+          """)
+          machine.succeed("curl -sSfL http://localhost/uploads/pictogram/icon.svg | grep -q db-pictogram-ok")
+    '';
+}
diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
index ca8c897b3a8f..55b661e9a215 100644
--- a/pkgs/by-name/um/umap/package.nix
+++ b/pkgs/by-name/um/umap/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   writeShellScript,
   makeWrapper,
+  nixosTests,
   postgresql,
   postgresqlTestHook,
   playwright-driver,
@@ -72,6 +73,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   passthru = {
+    tests = { inherit (nixosTests) umap; };
     pythonPath = "${finalAttrs.finalPackage}/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}";
   };
 
