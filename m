From: "krokosik" <krokosik@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/split-pro: init module
Date: Sun, 29 Nov 2026 12:00:33 +0000
Message-ID: <595003.patch.84eb87000678@nixpkgs.nixlore.dev>
In-Reply-To: <595003@nixpkgs.nixlore.dev>
References: <595003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595003/commits/84eb87000678b9149ceb5961d799095e2776bae3
X-GitHub-Login: krokosik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/redirects.json               |  27 +
 .../manual/release-notes/rl-2705.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/split-pro/default.nix   | 656 ++++++++++++++++++
 .../services/web-apps/split-pro/env-table.nix | 357 ++++++++++
 .../services/web-apps/split-pro/split-pro.md  | 250 +++++++
 6 files changed, 1292 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/split-pro/default.nix
 create mode 100644 nixos/modules/services/web-apps/split-pro/env-table.nix
 create mode 100644 nixos/modules/services/web-apps/split-pro/split-pro.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 18e838bc3b12..a8e7184f0679 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,31 @@
 {
+  "module-services-split-pro": [
+    "index.html#module-services-split-pro"
+  ],
+  "module-services-split-pro-basic-usage": [
+    "index.html#module-services-split-pro-basic-usage"
+  ],
+  "module-services-split-pro-secrets": [
+    "index.html#module-services-split-pro-secrets"
+  ],
+  "module-services-split-pro-database": [
+    "index.html#module-services-split-pro-database"
+  ],
+  "module-services-split-pro-database-external": [
+    "index.html#module-services-split-pro-database-external"
+  ],
+  "module-services-split-pro-migrating": [
+    "index.html#module-services-split-pro-migrating"
+  ],
+  "module-services-split-pro-migrating-uploads": [
+    "index.html#module-services-split-pro-migrating-uploads"
+  ],
+  "module-services-split-pro-migrating-keep-database": [
+    "index.html#module-services-split-pro-migrating-keep-database"
+  ],
+  "module-services-split-pro-migrating-move-database": [
+    "index.html#module-services-split-pro-migrating-move-database"
+  ],
   "module-services-jellystat": [
     "index.html#module-services-jellystat"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index afa29e9a8f53..95b80b61efc4 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,7 +10,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- [SplitPro](https://github.com/oss-apps/split-pro), a self-hosted alternative to Splitwise for sharing expenses. Available as [services.split-pro](#opt-services.split-pro.enable).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ab191f2b0d6..9181bd34de63 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1885,6 +1885,7 @@
   ./services/web-apps/snips-sh.nix
   ./services/web-apps/sogo.nix
   ./services/web-apps/speedtest-tracker.nix
+  ./services/web-apps/split-pro
   ./services/web-apps/sshwifty.nix
   ./services/web-apps/sstorytime.nix
   ./services/web-apps/stash.nix
diff --git a/nixos/modules/services/web-apps/split-pro/default.nix b/nixos/modules/services/web-apps/split-pro/default.nix
new file mode 100644
index 000000000000..5fb99e49f314
--- /dev/null
+++ b/nixos/modules/services/web-apps/split-pro/default.nix
@@ -0,0 +1,656 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    types
+    mkOption
+    mkIf
+    mkMerge
+    mkDefault
+    optional
+    optionalAttrs
+    optionalString
+    concatMap
+    concatMapStrings
+    nameValuePair
+    listToAttrs
+    getAttrFromPath
+    setAttrByPath
+    recursiveUpdate
+    foldl'
+    last
+    init
+    attrNames
+    mapAttrsToList
+    hasPrefix
+    literalExpression
+    ;
+
+  cfg = config.services.split-pro;
+  opt = "services.split-pro";
+  table = import ./env-table.nix { inherit lib; };
+  inherit (table) rows;
+
+  # ---- options generated from the table ----
+  showPath = path: "${opt}.${lib.concatStringsSep "." path}";
+  filePath = row: init row.path ++ [ "${last row.path}File" ];
+  envDoc = row: "\n\nSets `${row.env}`.";
+
+  rowOptions =
+    row:
+    let
+      name = last row.path;
+    in
+    if row.secret then
+      {
+        ${name} = mkOption {
+          type = types.nullOr row.type;
+          default = null;
+          description =
+            row.description
+            + envDoc row
+            + "\n\nThe value ends up world-readable in the Nix store. Prefer {option}`${showPath (filePath row)}`.";
+        };
+        "${name}File" = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          example = "/run/secrets/split-pro/${lib.toLower row.env}";
+          description = ''
+            File containing the value of {option}`${showPath row.path}`.
+            The file is passed to the service as a systemd credential, so it can be owned by root.
+
+            Sets `${row.env}`.
+          '';
+        };
+      }
+    else
+      {
+        ${name} = mkOption (
+          {
+            type = if row.default == null then types.nullOr row.type else row.type;
+            inherit (row) default;
+            description = row.description + envDoc row;
+          }
+          // optionalAttrs (row ? example) { inherit (row) example; }
+        );
+      };
+
+  tableOptions = foldl' (
+    acc: row: recursiveUpdate acc (setAttrByPath (init row.path) (rowOptions row))
+  ) { } rows;
+
+  # ---- rendering ----
+  get = path: getAttrFromPath path cfg;
+  render = v: if builtins.isBool v then lib.boolToString v else toString v;
+
+  plainEnv = listToAttrs (
+    concatMap (
+      row: optional (get row.path != null) (nameValuePair row.env (render (get row.path)))
+    ) rows
+  );
+  secretFiles = listToAttrs (
+    concatMap (
+      row:
+      optional (row.secret && get (filePath row) != null) (nameValuePair row.env (get (filePath row)))
+    ) rows
+  );
+
+  db = cfg.database;
+  pg = config.services.postgresql;
+  # True when the database runs on this machine's services.postgresql.
+  localDb = db.createLocally || db.configurePgCron;
+  uploadDir = cfg.uploads.directory;
+  uploadDirInState = hasPrefix "/var/lib/split-pro/" uploadDir;
+
+  # Connect over the local Unix socket with peer authentication. PostgreSQL names the socket
+  # file after the port, so the URL has to carry the port too.
+  localDatabaseUrl = "postgresql://${db.user}@localhost:${toString pg.settings.port}/${db.name}?host=${lib.strings.escapeURL db.socketDir}";
+
+  # True when the start script builds DATABASE_URL from database.host and friends.
+  buildDatabaseUrl = !db.createLocally && db.host != null;
+
+  # Builds DATABASE_URL at start, so that the password never enters the Nix store or argv. The
+  # password comes from the DATABASE_PASSWORD credential. Like `$(< file)` for the other secrets,
+  # trailing newlines are dropped. A host starting with `/` is a socket directory.
+  databaseUrlScript = ''
+    const fs = require("fs");
+    const e = process.env;
+    const enc = encodeURIComponent;
+    const file = e.CREDENTIALS_DIRECTORY && e.CREDENTIALS_DIRECTORY + "/DATABASE_PASSWORD";
+    const password = file && fs.existsSync(file) ? fs.readFileSync(file, "utf8").replace(/\n+$/, "") : "";
+    const auth = enc(e.SPLIT_PRO_DB_USER) + (password ? ":" + enc(password) : "");
+    let host = e.SPLIT_PRO_DB_HOST;
+    let query = "";
+    if (host.startsWith("/")) {
+      query = "?host=" + enc(host);
+      host = "localhost";
+    } else if (host.includes(":")) {
+      host = "[" + host + "]";
+    }
+    process.stdout.write(
+      "postgresql://" + auth + "@" + host + ":" + e.SPLIT_PRO_DB_PORT + "/" + enc(e.SPLIT_PRO_DB_NAME) + query,
+    );
+  '';
+
+  # Address that the managed nginx proxies to. If the app listens on a wildcard address, nginx
+  # connects over loopback. IPv6 addresses need brackets in the URL.
+  proxyHost =
+    if cfg.host == "0.0.0.0" then
+      "127.0.0.1"
+    else if cfg.host == "::" then
+      "[::1]"
+    else if lib.hasInfix ":" cfg.host then
+      "[${cfg.host}]"
+    else
+      cfg.host;
+
+  # Variables that the module coordinates with nginx, the firewall or the systemd sandbox.
+  reservedEnv = {
+    PORT = toString cfg.port;
+    HOSTNAME = cfg.host;
+    UPLOAD_DIR = toString uploadDir;
+    UPLOAD_MAX_FILE_SIZE_MB = toString cfg.uploads.maxFileSizeMb;
+  };
+
+  app = "${cfg.package}/share/split-pro";
+  node = lib.getExe (cfg.package.nodejs or pkgs.nodejs_22);
+
+  start = pkgs.writeShellApplication {
+    name = "split-pro-start";
+    text = ''
+      # Secrets from *File options, passed in as systemd credentials.
+      ${concatMapStrings (var: ''
+        ${var}=$(< "$CREDENTIALS_DIRECTORY/${var}")
+        export ${var}
+      '') (attrNames secretFiles)}
+
+      ${optionalString cfg.autoGenerateSecrets ''
+        # Generate the secret once and keep it in the state directory, so that sessions stay
+        # valid across restarts.
+        if [ -z "''${NEXTAUTH_SECRET:-}" ]; then
+          f="$STATE_DIRECTORY/nextauth-secret"
+          if [ ! -s "$f" ]; then
+            (umask 077 && ${node} -e 'process.stdout.write(require("crypto").randomBytes(32).toString("base64"))' > "$f.tmp" && mv "$f.tmp" "$f")
+          fi
+          NEXTAUTH_SECRET=$(< "$f")
+          export NEXTAUTH_SECRET
+        fi
+      ''}
+
+      ${optionalString cfg.pushNotifications.autoGenerateKeys ''
+        if [ -n "''${WEB_PUSH_EMAIL:-}" ] && [ -z "''${WEB_PUSH_PUBLIC_KEY:-}" ] && [ -z "''${WEB_PUSH_PRIVATE_KEY:-}" ]; then
+          f="$STATE_DIRECTORY/vapid.json"
+          if [ ! -s "$f" ]; then
+            (umask 077 && ${node} -e 'process.stdout.write(JSON.stringify(require(process.argv[1]).generateVAPIDKeys()))' ${app}/node_modules/web-push > "$f.tmp" && mv "$f.tmp" "$f")
+          fi
+          WEB_PUSH_PUBLIC_KEY=$(${node} -p 'require(process.argv[1]).publicKey' "$f")
+          WEB_PUSH_PRIVATE_KEY=$(${node} -p 'require(process.argv[1]).privateKey' "$f")
+          export WEB_PUSH_PUBLIC_KEY WEB_PUSH_PRIVATE_KEY
+        fi
+      ''}
+
+      ${optionalString buildDatabaseUrl ''
+        # environmentFiles and `environment` override the typed options, as for every other
+        # variable, so a DATABASE_URL from them wins.
+        if [ -z "''${DATABASE_URL:-}" ]; then
+          DATABASE_URL=$(
+            SPLIT_PRO_DB_HOST=${lib.escapeShellArg db.host} \
+            SPLIT_PRO_DB_PORT=${toString db.port} \
+            SPLIT_PRO_DB_USER=${lib.escapeShellArg db.user} \
+            SPLIT_PRO_DB_NAME=${lib.escapeShellArg db.name} \
+            ${node} -e ${lib.escapeShellArg databaseUrlScript}
+          )
+          export DATABASE_URL
+        fi
+      ''}
+
+      # nginx, the firewall and the systemd sandbox rely on these values, so environment files
+      # can't override them.
+      ${lib.concatStringsSep "\n" (
+        mapAttrsToList (name: value: "export ${name}=${lib.escapeShellArg value}") reservedEnv
+      )}
+
+      exec ${lib.getExe cfg.package}
+    '';
+  };
+in
+{
+  meta = {
+    maintainers = [ lib.maintainers.krokosik ];
+    doc = ./split-pro.md;
+  };
+
+  options.services.split-pro = recursiveUpdate tableOptions {
+    enable = lib.mkEnableOption "SplitPro, an open source alternative to Splitwise";
+
+    package = lib.mkPackageOption pkgs "split-pro" { };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Open {option}`${opt}.port` in the firewall.";
+    };
+
+    autoGenerateSecrets = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        If nothing else provides `NEXTAUTH_SECRET`, generate one on first start and store it in
+        `/var/lib/split-pro/nextauth-secret`. Disable this to make the service fail when no
+        secret is configured.
+      '';
+    };
+
+    pushNotifications.autoGenerateKeys = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        If {option}`${opt}.pushNotifications.email` is set but neither VAPID key is configured,
+        generate a key pair once and store it in `/var/lib/split-pro/vapid.json`.
+      '';
+    };
+
+    recurrence.timeZone = mkOption {
+      type = types.str;
+      default = "UTC";
+      example = "Europe/Warsaw";
+      description = ''
+        Time zone in which pg_cron runs the jobs that create recurring expenses
+        (`cron.timezone`). Only applied when {option}`${opt}.database.configurePgCron` is enabled.
+      '';
+    };
+
+    environment = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = {
+        NEXTAUTH_URL_INTERNAL = "http://127.0.0.1:3000";
+      };
+      description = ''
+        Extra environment variables, applied after the typed options. Use this for variables
+        that have no dedicated option. The values end up in the Nix store, so don't put secrets
+        here.
+
+        `PORT`, `HOSTNAME`, `UPLOAD_DIR` and `UPLOAD_MAX_FILE_SIZE_MB` are reserved: the managed
+        nginx proxy, the firewall and the systemd sandbox depend on them. Set
+        {option}`${opt}.port`, {option}`${opt}.host` and {option}`${opt}.uploads` instead.
+      '';
+    };
+
+    environmentFiles = mkOption {
+      type = types.listOf types.path;
+      default = [ ];
+      example = [ "/run/secrets/split-pro.env" ];
+      description = ''
+        Files with `KEY=value` lines that systemd loads into the service environment, for
+        example a sops-nix template. Values from these files override the typed options and
+        {option}`${opt}.environment`, and the `*File` options override these files in turn.
+        The reserved variables listed under {option}`${opt}.environment` are set again after
+        these files are loaded, so setting them here has no effect.
+      '';
+    };
+
+    database = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Create a local PostgreSQL database and role named `split-pro` and connect over the
+          Unix socket with peer authentication. To use another server, disable this and set
+          {option}`${opt}.database.host`, or provide a complete `DATABASE_URL` through
+          {option}`${opt}.environmentFiles`.
+        '';
+      };
+      host = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "db.example.com";
+        description = ''
+          Host name or IP address of an external PostgreSQL server, or the absolute path of the
+          directory that holds its Unix socket. When set, and
+          {option}`${opt}.database.createLocally` is disabled, SplitPro builds `DATABASE_URL`
+          from this option, {option}`${opt}.database.port`, {option}`${opt}.database.user`,
+          {option}`${opt}.database.name` and {option}`${opt}.database.passwordFile`.
+
+          A `DATABASE_URL` from {option}`${opt}.environmentFiles` or
+          {option}`${opt}.environment` takes precedence. Use that instead for TLS or other
+          connection parameters.
+        '';
+      };
+      port = mkOption {
+        type = types.port;
+        default = 5432;
+        description = "Port of the server in {option}`${opt}.database.host`.";
+      };
+      passwordFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        example = "/run/secrets/split-pro/db-password";
+        description = ''
+          File containing the password of {option}`${opt}.database.user`. The file is passed to
+          the service as a systemd credential, so it can be owned by root. Trailing newlines are
+          ignored. Leave it unset for servers that don't need a password.
+        '';
+      };
+      socketDir = mkOption {
+        type = types.str;
+        default = "/run/postgresql";
+        description = ''
+          Directory that holds the local PostgreSQL server's Unix socket. Used by
+          {option}`${opt}.database.createLocally` and {option}`${opt}.database.configurePgCron`.
+          Change it only if you moved the socket with
+          `services.postgresql.settings.unix_socket_directories`.
+        '';
+      };
+      name = mkOption {
+        type = types.str;
+        default = "split-pro";
+        description = ''
+          Database name. It must be `split-pro` when {option}`${opt}.database.createLocally` is
+          enabled. Otherwise {option}`${opt}.database.host` and
+          {option}`${opt}.database.configurePgCron` use it.
+        '';
+      };
+      user = mkOption {
+        type = types.str;
+        default = "split-pro";
+        description = ''
+          Database role. It must be `split-pro` when {option}`${opt}.database.createLocally` is
+          enabled. Otherwise {option}`${opt}.database.host` and
+          {option}`${opt}.database.configurePgCron` use it.
+        '';
+      };
+      configurePgCron = mkOption {
+        type = types.bool;
+        default = cfg.database.createLocally;
+        defaultText = literalExpression "config.${opt}.database.createLocally";
+        description = ''
+          Set up pg_cron, which recurring expenses need, on the local
+          {option}`services.postgresql`. The module loads the extension, creates it in
+          {option}`${opt}.database.name` and grants the database role the access that SplitPro
+          needs. Enable this for a local server that you manage yourself.
+
+          For a remote server, do the same by hand. Set `shared_preload_libraries = 'pg_cron'`,
+          `cron.database_name = '<db>'` and `cron.use_background_workers = on`, run
+          `CREATE EXTENSION pg_cron;`, and apply the grants listed in the module documentation.
+          Without background workers, pg_cron needs a connection that works without a password,
+          and recurring expenses fail without any visible error.
+
+          The setup runs in `split-pro-db-setup.service`, so a mistake here makes only SplitPro
+          fail, not `postgresql.target`. If the host already lists `pg_cron` in
+          `services.postgresql.settings.shared_preload_libraries`, remove that entry.
+        '';
+      };
+    };
+
+    uploads.directory = mkOption {
+      type = types.path;
+      default = "/var/lib/split-pro/uploads";
+      example = "/srv/split-pro/uploads";
+      description = ''
+        Directory for uploaded receipts and avatars (`UPLOAD_DIR`). If the path is outside
+        `/var/lib/split-pro`, the module creates it and makes it writable for the service.
+        The module documentation explains how to move uploads over from the Docker image.
+      '';
+    };
+
+    nginx = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Put nginx in front of SplitPro. To add TLS, configure
+          `services.nginx.virtualHosts.<hostName>` as usual.
+        '';
+      };
+      hostName = mkOption {
+        type = types.str;
+        example = "split.example.com";
+        description = "Virtual host name used for the nginx proxy.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      assertions = [
+        {
+          assertion = cfg.url != null || cfg.environmentFiles != [ ] || cfg.environment ? NEXTAUTH_URL;
+          message = "${opt}.url must be set.";
+        }
+        {
+          assertion = lib.all (name: !(cfg.environment ? ${name})) (attrNames reservedEnv);
+          message = "Don't set ${lib.concatStringsSep ", " (attrNames reservedEnv)} in ${opt}.environment. Use ${opt}.port, ${opt}.host and ${opt}.uploads.* instead.";
+        }
+        {
+          assertion = cfg.database.createLocally -> cfg.database.user == "split-pro";
+          message = "${opt}.database.user must be \"split-pro\" when database.createLocally is enabled, because peer authentication needs the role to match the system user.";
+        }
+        {
+          assertion = cfg.database.createLocally -> cfg.database.name == cfg.database.user;
+          message = "${opt}.database.name must equal database.user when database.createLocally is enabled, because ensureDBOwnership requires it.";
+        }
+        {
+          assertion =
+            !db.createLocally
+            -> db.host != null || cfg.environmentFiles != [ ] || cfg.environment ? DATABASE_URL;
+          message = "${opt}: when database.createLocally is disabled, set ${opt}.database.host or provide DATABASE_URL through ${opt}.environmentFiles.";
+        }
+        {
+          assertion = db.createLocally -> db.host == null && db.passwordFile == null;
+          message = "${opt}.database.host and database.passwordFile are for external servers. Disable database.createLocally to use them.";
+        }
+        {
+          assertion = db.passwordFile != null -> db.host != null;
+          message = "${opt}.database.passwordFile is only used together with ${opt}.database.host.";
+        }
+      ]
+      ++ map (row: {
+        assertion = !(get row.path != null && get (filePath row) != null);
+        message = "${showPath row.path} and ${showPath (filePath row)} are mutually exclusive.";
+      }) (lib.filter (r: r.secret) rows);
+
+      warnings = map (
+        row:
+        "${showPath row.path} is world-readable in the Nix store; use ${showPath (filePath row)} instead."
+      ) (lib.filter (r: r.secret && get r.path != null) rows);
+
+      users.users.split-pro = {
+        isSystemUser = true;
+        group = "split-pro";
+        home = "/var/lib/split-pro";
+      };
+      users.groups.split-pro = { };
+
+      systemd.services.split-pro = {
+        description = "SplitPro";
+        wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ];
+        after = [
+          "network-online.target"
+        ]
+        ++ optional localDb "postgresql.target"
+        ++ optional db.configurePgCron "split-pro-db-setup.service";
+        requires =
+          optional localDb "postgresql.target" ++ optional db.configurePgCron "split-pro-db-setup.service";
+
+        # systemd treats `%` in Environment= as the start of a specifier. A URL-encoded `%2F`, for
+        # example, is an invalid specifier and systemd drops the whole variable. Escape every `%`.
+        environment = lib.mapAttrs (_: lib.replaceStrings [ "%" ] [ "%%" ]) (
+          plainEnv
+          // {
+            NODE_ENV = "production";
+            UPLOAD_DIR = toString uploadDir;
+          }
+          // optionalAttrs db.createLocally { DATABASE_URL = localDatabaseUrl; }
+          // cfg.environment
+        );
+
+        serviceConfig = {
+          ExecStart = lib.getExe start;
+          User = "split-pro";
+          Group = "split-pro";
+          StateDirectory = "split-pro";
+          StateDirectoryMode = "0750";
+          CacheDirectory = "split-pro";
+          WorkingDirectory = "/var/lib/split-pro";
+          ReadWritePaths = lib.optional (!uploadDirInState) uploadDir;
+          EnvironmentFile = cfg.environmentFiles;
+          LoadCredential =
+            mapAttrsToList (var: path: "${var}:${path}") secretFiles
+            ++ optional (
+              buildDatabaseUrl && db.passwordFile != null
+            ) "DATABASE_PASSWORD:${toString db.passwordFile}";
+          Restart = "on-failure";
+          RestartSec = 5;
+
+          # Hardening
+          CapabilityBoundingSet = "";
+          DevicePolicy = "closed";
+          LockPersonality = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+          ];
+          UMask = "0027";
+        };
+      };
+
+      systemd.tmpfiles.settings.split-pro = mkIf (!uploadDirInState) {
+        ${toString uploadDir}.d = {
+          user = "split-pro";
+          group = "split-pro";
+          mode = "0750";
+        };
+      };
+
+      networking.firewall.allowedTCPPorts = optional cfg.openFirewall cfg.port;
+    }
+
+    (mkIf cfg.database.createLocally {
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ cfg.database.name ];
+        ensureUsers = [
+          {
+            name = cfg.database.user;
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+    })
+
+    (mkIf cfg.database.configurePgCron {
+      services.postgresql = {
+        extensions = ps: [ ps.pg_cron ];
+        settings = {
+          shared_preload_libraries = [ "pg_cron" ];
+          "cron.database_name" = cfg.database.name;
+          "cron.timezone" = cfg.recurrence.timeZone;
+          # Run jobs in background workers. Otherwise pg_cron opens a new connection for every
+          # job and has to authenticate as the job's owner.
+          "cron.use_background_workers" = true;
+          "cron.max_running_jobs" = mkDefault 8;
+          max_worker_processes = mkDefault 24;
+        };
+      };
+
+      # Only a superuser can create the extension. Once it exists, the app's migration skips it.
+      # This runs in its own unit so that a typo here makes only SplitPro fail, and not the other
+      # services that depend on postgresql.target.
+      systemd.services.split-pro-db-setup = {
+        description = "SplitPro database setup (pg_cron)";
+        requires = [ "postgresql.target" ];
+        after = [ "postgresql.target" ];
+        before = [ "split-pro.service" ];
+        path = [ pg.finalPackage ];
+        environment = {
+          # The setup always connects through the local socket as postgres, with peer
+          # authentication, even when the app itself connects over TCP with a password.
+          PGHOST = db.socketDir;
+          PGPORT = toString pg.settings.port;
+          DB_NAME = db.name;
+          DB_USER = db.user;
+        };
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+          User = "postgres";
+          Group = "postgres";
+        };
+        # Names are passed to psql as variables (:'x' quotes a literal, :"x" an identifier), so
+        # they are never pasted into the SQL as text.
+        script = ''
+          psql --dbname="$DB_NAME" -v ON_ERROR_STOP=1 -v role="$DB_USER" <<'EOF'
+            SELECT pg_is_in_recovery() AS standby \gset
+            \if :standby
+              \echo 'standby server, skipping pg_cron setup'
+              \quit
+            \endif
+            CREATE EXTENSION IF NOT EXISTS pg_cron;
+            -- pg_cron already lets every role read cron.job and cron.job_run_details.
+            -- In addition, the app needs:
+            --  * USAGE on the schema, to call cron.schedule and cron.unschedule.
+            --  * EXECUTE on cron.alter_job, which pg_cron revokes from public. The app calls it
+            --    when RECURRENCE_TIME or a recurrence changes. The function still refuses to
+            --    change jobs that belong to other roles.
+            --  * UPDATE on cron.job.schedule, because a migration rewrites that column.
+            --  * REFERENCES on cron.job(jobid), because "ExpenseRecurrence"."jobId" has a foreign
+            --    key to it.
+            --  * Membership in pg_read_all_settings, because pg_cron lets only superusers read
+            --    cron.timezone. A migration, the recurrence function and the expense router read
+            --    it to work out calendar dates.
+            GRANT USAGE ON SCHEMA cron TO :"role";
+            GRANT EXECUTE ON FUNCTION cron.alter_job(bigint, text, text, text, text, boolean) TO :"role";
+            GRANT UPDATE (schedule), REFERENCES (jobid) ON cron.job TO :"role";
+            GRANT pg_read_all_settings TO :"role";
+          EOF
+        '';
+      };
+    })
+
+    (mkIf cfg.nginx.enable {
+      services.nginx = {
+        enable = true;
+        virtualHosts.${cfg.nginx.hostName}.locations."/" = {
+          proxyPass = "http://${proxyHost}:${toString cfg.port}";
+          proxyWebsockets = true;
+          # Set per location, so that other virtual hosts keep their own settings.
+          recommendedProxySettings = true;
+          # nginx limits the size of the whole multipart request, but the app limits only the
+          # file, so leave some headroom.
+          extraConfig = ''
+            client_max_body_size ${toString (cfg.uploads.maxFileSizeMb + 2)}M;
+          '';
+        };
+      };
+    })
+  ]);
+}
diff --git a/nixos/modules/services/web-apps/split-pro/env-table.nix b/nixos/modules/services/web-apps/split-pro/env-table.nix
new file mode 100644
index 000000000000..85128c6f61f8
--- /dev/null
+++ b/nixos/modules/services/web-apps/split-pro/env-table.nix
@@ -0,0 +1,357 @@
+# Maps `services.split-pro` options to the environment variables that src/env.ts reads.
+# This is the only place where that mapping is defined.
+#
+#   ENV_VAR = {
+#     path = "dotted.option.path";   # under services.split-pro
+#     type = types.str;
+#     description = "...";
+#     default = ...;                 # optional; when omitted, the option defaults to null and
+#                                    # the app uses its own default. Only set it when NixOS
+#                                    # itself uses the value.
+#     example = ...;                 # optional
+#     secret = true;                 # optional: also generates `<name>File`
+#   };
+#
+# `nix/env-coverage.nix` fails the build if src/env.ts gains a variable that is missing here.
+{ lib }:
+let
+  inherit (lib) types;
+  inherit (types) str bool;
+
+  vars = {
+    # --- General ---
+    NEXTAUTH_URL = {
+      path = "url";
+      type = str;
+      description = "Public URL of the instance, e.g. `https://split.example.com`.";
+    };
+    NEXTAUTH_URL_INTERNAL = {
+      path = "internalUrl";
+      type = str;
+      description = "URL used for server-side calls when the server cannot reach {option}`services.split-pro.url`. Defaults to {option}`services.split-pro.url`.";
+    };
+    PORT = {
+      path = "port";
+      type = types.port;
+      default = 3000;
+      description = "Port the web server listens on.";
+    };
+    HOSTNAME = {
+      path = "host";
+      type = str;
+      default = "127.0.0.1";
+      description = "Address the web server binds to.";
+    };
+    DEFAULT_HOMEPAGE = {
+      path = "defaultHomepage";
+      type = str;
+      example = "/balances";
+      description = "Landing page route, e.g. `/home` or `/balances`.";
+    };
+
+    # --- Authentication ---
+    NEXTAUTH_SECRET = {
+      path = "auth.secret";
+      type = str;
+      secret = true;
+      description = "Secret used to sign sessions. Generated on first start when unset and {option}`services.split-pro.autoGenerateSecrets` is enabled.";
+    };
+    DISABLE_EMAIL_SIGNUP = {
+      path = "auth.disableEmailSignup";
+      type = bool;
+      description = "Disable email magic-link sign-up for new users.";
+    };
+    INVITE_ONLY = {
+      path = "auth.inviteOnly";
+      type = bool;
+      description = "Only allow sign-up for invited users.";
+    };
+    OAUTH_AUTO_REDIRECT = {
+      path = "auth.autoRedirect";
+      type = bool;
+      description = "Redirect straight to the OAuth provider when it is the only sign-in method.";
+    };
+    ENABLE_USER_DISCOVERY = {
+      path = "auth.userDiscovery";
+      type = bool;
+      description = "Show all instance users in the participant picker. Only enable on private instances.";
+    };
+    GOOGLE_CLIENT_ID = {
+      path = "auth.google.clientId";
+      type = str;
+      secret = true;
+      description = "Google OAuth client ID.";
+    };
+    GOOGLE_CLIENT_SECRET = {
+      path = "auth.google.clientSecret";
+      type = str;
+      secret = true;
+      description = "Google OAuth client secret.";
+    };
+    AUTHENTIK_ID = {
+      path = "auth.authentik.clientId";
+      type = str;
+      secret = true;
+      description = "Authentik OAuth client ID.";
+    };
+    AUTHENTIK_SECRET = {
+      path = "auth.authentik.clientSecret";
+      type = str;
+      secret = true;
+      description = "Authentik OAuth client secret.";
+    };
+    AUTHENTIK_ISSUER = {
+      path = "auth.authentik.issuer";
+      type = str;
+      description = "Authentik issuer URL.";
+    };
+    KEYCLOAK_ID = {
+      path = "auth.keycloak.clientId";
+      type = str;
+      secret = true;
+      description = "Keycloak OAuth client ID.";
+    };
+    KEYCLOAK_SECRET = {
+      path = "auth.keycloak.clientSecret";
+      type = str;
+      secret = true;
+      description = "Keycloak OAuth client secret.";
+    };
+    KEYCLOAK_ISSUER = {
+      path = "auth.keycloak.issuer";
+      type = str;
+      description = "Keycloak issuer URL.";
+    };
+    OIDC_NAME = {
+      path = "auth.oidc.name";
+      type = str;
+      description = "Display name of the generic OIDC provider.";
+    };
+    OIDC_CLIENT_ID = {
+      path = "auth.oidc.clientId";
+      type = str;
+      secret = true;
+      description = "Generic OIDC client ID.";
+    };
+    OIDC_CLIENT_SECRET = {
+      path = "auth.oidc.clientSecret";
+      type = str;
+      secret = true;
+      description = "Generic OIDC client secret.";
+    };
+    OIDC_WELL_KNOWN_URL = {
+      path = "auth.oidc.wellKnownUrl";
+      type = str;
+      description = "OIDC discovery URL (`.../.well-known/openid-configuration`).";
+    };
+    OIDC_ALLOW_DANGEROUS_EMAIL_LINKING = {
+      path = "auth.oidc.allowDangerousEmailLinking";
+      type = bool;
+      description = "Link OIDC accounts to existing users by email address.";
+    };
+
+    # --- Email ---
+    FROM_EMAIL = {
+      path = "email.from";
+      type = str;
+      description = "Sender address for outgoing mail.";
+    };
+    ENABLE_SENDING_INVITES = {
+      path = "email.enableInvites";
+      type = bool;
+      description = "Send invitation emails (needs SMTP).";
+    };
+    EMAIL_TLS_REJECT_UNAUTHORIZED = {
+      path = "email.tlsRejectUnauthorized";
+      type = bool;
+      description = "Reject SMTP servers with invalid TLS certificates.";
+    };
+    EMAIL_SERVER_HOST = {
+      path = "email.server.host";
+      type = str;
+      description = "SMTP server host.";
+    };
+    EMAIL_SERVER_PORT = {
+      path = "email.server.port";
+      type = types.port;
+      description = "SMTP server port.";
+    };
+    EMAIL_SERVER_USER = {
+      path = "email.server.user";
+      type = str;
+      description = "SMTP user name.";
+    };
+    EMAIL_SERVER_PASSWORD = {
+      path = "email.server.password";
+      type = str;
+      secret = true;
+      description = "SMTP password.";
+    };
+
+    # --- Recurring expenses ---
+    RECURRENCE_TIME = {
+      path = "recurrence.time";
+      type = types.strMatching "([01][0-9]|2[0-3]):[0-5][0-9]";
+      description = "Time of day (`HH:mm`, in {option}`services.split-pro.recurrence.timeZone`) at which recurring expenses are created. SplitPro defaults to `00:00`.";
+    };
+    EXCLUDE_FUTURE_EXPENSES = {
+      path = "recurrence.excludeFutureExpenses";
+      type = bool;
+      description = "Exclude expenses dated in the future from balances.";
+    };
+
+    # --- Push notifications ---
+    WEB_PUSH_EMAIL = {
+      path = "pushNotifications.email";
+      type = str;
+      description = "Contact address for web push (VAPID). Setting it enables push notifications.";
+    };
+    WEB_PUSH_PUBLIC_KEY = {
+      path = "pushNotifications.publicKey";
+      type = str;
+      description = "VAPID public key. Generated with the private key when both are unset.";
+    };
+    WEB_PUSH_PRIVATE_KEY = {
+      path = "pushNotifications.privateKey";
+      type = str;
+      secret = true;
+      description = "VAPID private key.";
+    };
+
+    # --- Currency ---
+    CURRENCY_RATE_PROVIDER = {
+      path = "currency.rateProvider";
+      type = types.enum [
+        "frankfurter"
+        "openexchangerates"
+        "nbp"
+      ];
+      description = "Exchange rate provider.";
+    };
+    OPEN_EXCHANGE_RATES_APP_ID = {
+      path = "currency.openExchangeRatesAppId";
+      type = str;
+      secret = true;
+      description = "Open Exchange Rates app ID.";
+    };
+
+    # --- Bank integrations ---
+    GOCARDLESS_COUNTRY = {
+      path = "bankIntegration.gocardless.country";
+      type = str;
+      description = "GoCardless country code.";
+    };
+    GOCARDLESS_SECRET_ID = {
+      path = "bankIntegration.gocardless.secretId";
+      type = str;
+      secret = true;
+      description = "GoCardless secret ID.";
+    };
+    GOCARDLESS_SECRET_KEY = {
+      path = "bankIntegration.gocardless.secretKey";
+      type = str;
+      secret = true;
+      description = "GoCardless secret key.";
+    };
+    GOCARDLESS_INTERVAL_IN_DAYS = {
+      path = "bankIntegration.gocardless.intervalInDays";
+      type = types.ints.positive;
+      description = "How many days of transactions to fetch.";
+    };
+    PLAID_CLIENT_ID = {
+      path = "bankIntegration.plaid.clientId";
+      type = str;
+      secret = true;
+      description = "Plaid client ID.";
+    };
+    PLAID_SECRET = {
+      path = "bankIntegration.plaid.secret";
+      type = str;
+      secret = true;
+      description = "Plaid secret.";
+    };
+    PLAID_ENVIRONMENT = {
+      path = "bankIntegration.plaid.environment";
+      type = types.enum [
+        "sandbox"
+        "development"
+        "production"
+      ];
+      description = "Plaid environment.";
+    };
+    PLAID_COUNTRY_CODES = {
+      path = "bankIntegration.plaid.countryCodes";
+      type = types.commas;
+      example = "US,GB";
+      description = "Comma-separated Plaid country codes.";
+    };
+    PLAID_INTERVAL_IN_DAYS = {
+      path = "bankIntegration.plaid.intervalInDays";
+      type = types.ints.positive;
+      description = "How many days of transactions to fetch.";
+    };
+
+    # --- REST API ---
+    API_KEYS_MAX_PER_USER = {
+      path = "api.maxKeysPerUser";
+      type = types.ints.positive;
+      description = "Maximum number of REST API keys that a user can create. SplitPro defaults to 10.";
+    };
+
+    # --- Misc ---
+    UPLOAD_MAX_FILE_SIZE_MB = {
+      path = "uploads.maxFileSizeMb";
+      type = types.ints.positive;
+      # The managed nginx derives its request limit from this, so NixOS owns the value.
+      default = 10;
+      description = "Maximum receipt upload size in MB. The managed nginx allows requests 2 MB larger.";
+    };
+    CLEAR_CACHE_CRON_RULE = {
+      path = "cache.clearCronRule";
+      type = str;
+      example = "0 2 * * 0";
+      description = "Cron rule for clearing cached data.";
+    };
+    CACHE_RETENTION_INTERVAL = {
+      path = "cache.retentionInterval";
+      type = str;
+      example = "2 days";
+      description = "How long cached data is kept (PostgreSQL interval).";
+    };
+    FEEDBACK_EMAIL = {
+      path = "feedback.email";
+      type = str;
+      description = "Address receiving user feedback.";
+    };
+    DISCORD_WEBHOOK_URL = {
+      path = "feedback.discordWebhookUrl";
+      type = str;
+      secret = true;
+      description = "Discord webhook for feedback and error notifications.";
+    };
+  };
+in
+{
+  # Env vars from src/env.ts that the module sets itself (or that don't belong in a service config).
+  handledByModule = [
+    "DATABASE_URL"
+    "UPLOAD_DIR"
+    "NODE_ENV"
+    "TEST_MODE"
+    "DOCKER_OUTPUT"
+  ];
+
+  # Normalised for the module: `env` added, `path` split into a list, defaults filled in.
+  rows = lib.mapAttrsToList (
+    env: v:
+    {
+      default = null;
+      secret = false;
+    }
+    // v
+    // {
+      inherit env;
+      path = lib.splitString "." v.path;
+    }
+  ) vars;
+}
diff --git a/nixos/modules/services/web-apps/split-pro/split-pro.md b/nixos/modules/services/web-apps/split-pro/split-pro.md
new file mode 100644
index 000000000000..a28c43a978ac
--- /dev/null
+++ b/nixos/modules/services/web-apps/split-pro/split-pro.md
@@ -0,0 +1,250 @@
+# SplitPro {#module-services-split-pro}
+
+[SplitPro](https://github.com/oss-apps/split-pro) is a self-hosted alternative to Splitwise
+for sharing expenses.
+
+## Basic usage {#module-services-split-pro-basic-usage}
+
+A minimal setup with a local PostgreSQL database, email sign-in and an nginx proxy:
+
+```nix
+{
+  services.split-pro = {
+    enable = true;
+    url = "https://split.example.com";
+    email = {
+      from = "splitpro@example.com";
+      server = {
+        host = "smtp.example.com";
+        port = 587;
+        user = "splitpro";
+        passwordFile = "/run/secrets/split-pro/smtp-password";
+      };
+    };
+    nginx = {
+      enable = true;
+      hostName = "split.example.com";
+    };
+  };
+
+  services.nginx.virtualHosts."split.example.com" = {
+    enableACME = true;
+    forceSSL = true;
+  };
+}
+```
+
+Set the listening address with `port` and `host`, and uploads with `uploads.directory` and
+`uploads.maxFileSizeMb`. The managed nginx proxy, `openFirewall` and the systemd sandbox use
+these options too, so the matching variables (`PORT`, `HOSTNAME`, `UPLOAD_DIR`,
+`UPLOAD_MAX_FILE_SIZE_MB`) are reserved: values for them in `environmentFiles` are ignored.
+
+SplitPro refuses to start without at least one sign-in provider: email (`email.server.host`)
+or one of the `auth.*` OAuth providers.
+
+`NEXTAUTH_SECRET` is generated on first start into `/var/lib/split-pro/nextauth-secret` unless
+you provide `auth.secretFile` or disable `autoGenerateSecrets`. Web push keys are generated the
+same way when `pushNotifications.email` is set.
+
+## Secrets {#module-services-split-pro-secrets}
+
+Every secret option `foo` has a matching `fooFile` option. Prefer the file option, because
+plain values end up world-readable in the Nix store. The files are passed to the service as
+systemd credentials, so they can be owned by root, as files from sops-nix or agenix usually are.
+
+For anything else, `environmentFiles` takes files with `KEY=value` lines, such as a sops
+template. Values from these files override the typed options, and the `*File` options override
+these files in turn.
+
+## Database {#module-services-split-pro-database}
+
+By default (`database.createLocally = true`) the module creates a database and role named
+`split-pro` on the local PostgreSQL and connects over the Unix socket in `/run/postgresql` with
+peer authentication. The connection uses the port from `services.postgresql.settings.port`. If
+you moved the socket with `unix_socket_directories`, set `database.socketDir` to match.
+It also configures [pg_cron](https://github.com/citusdata/pg_cron), which recurring expenses
+need (`database.configurePgCron`).
+
+### External database {#module-services-split-pro-database-external}
+
+To use any other server, disable `database.createLocally` and point the module at the server.
+SplitPro then builds `DATABASE_URL` when it starts, so the password never ends up in the Nix
+store:
+
+```nix
+{
+  services.split-pro.database = {
+    createLocally = false;
+    host = "db.example.com"; # or the directory of a Unix socket, such as "/run/postgresql"
+    port = 5432;
+    name = "splitpro";
+    user = "splitpro";
+    passwordFile = config.sops.secrets."split-pro/db-password".path;
+  };
+}
+```
+
+For TLS or other connection parameters, put a complete connection URL in an environment file
+instead. A `DATABASE_URL` from `environmentFiles` takes precedence over `database.host`:
+
+```nix
+{
+  services.split-pro = {
+    database.createLocally = false;
+    # Contains DATABASE_URL=postgresql://splitpro:<url-encoded password>@db.example.com:5432/splitpro?sslmode=require
+    environmentFiles = [ config.sops.templates."split-pro.env".path ];
+  };
+}
+```
+
+In that URL, percent-encode special characters in the user name and password (`@` is `%40`,
+`/` is `%2F`). The module does that for you with `database.host`.
+
+The server must load pg_cron, point `cron.database_name` at the SplitPro database and run jobs
+in background workers. These are the settings the module applies to a local server:
+
+```ini
+shared_preload_libraries = 'pg_cron'
+cron.database_name = 'splitpro'
+cron.timezone = 'UTC'               # the time zone recurrence.time is interpreted in
+cron.use_background_workers = on
+cron.max_running_jobs = 8
+max_worker_processes = 24           # must exceed cron.max_running_jobs plus other workers
+```
+
+Without `cron.use_background_workers`, pg_cron opens a new connection to the server for every
+job, which fails on servers that require a password. SplitPro then still starts and schedules
+recurring expenses, but they are never created. If you keep the default, pg_cron connects to
+`cron.host` (TCP `localhost` by default) as the SplitPro role, and that connection must work
+without a password. Either add a `pg_hba.conf` `host` rule that trusts that role on loopback, or
+add a `.pgpass` entry for the system user that PostgreSQL runs as.
+
+Changing these settings requires a server restart. Then, as a superuser, run:
+
+```sql
+CREATE EXTENSION IF NOT EXISTS pg_cron;
+GRANT USAGE ON SCHEMA cron TO splitpro;
+GRANT EXECUTE ON FUNCTION cron.alter_job(bigint, text, text, text, text, boolean) TO splitpro;
+GRANT UPDATE (schedule), REFERENCES (jobid) ON cron.job TO splitpro;
+GRANT pg_read_all_settings TO splitpro;
+```
+
+pg_cron already lets every role read `cron.job` and `cron.job_run_details`. The app also changes
+schedules with `cron.alter_job`. pg_cron revokes that function from public, but the function
+still only changes jobs that belong to the caller. The app's migrations rewrite
+`cron.job.schedule` and add a foreign key to `cron.job(jobid)`. Finally, the app reads
+`cron.timezone` to work out calendar dates, and pg_cron lets only superusers and members of
+`pg_read_all_settings` read it.
+
+If that server is this machine's `services.postgresql`, but this module doesn't create the
+database, set `database.configurePgCron = true` and the module does this setup for you. Also set
+`database.name` and `database.user` if they aren't `split-pro`, for example
+`database.name = "splitpro";` and `database.user = "splitpro";` for the URL above. The module
+doesn't read them from `DATABASE_URL`. Remove any `pg_cron` entry
+you already have in `services.postgresql.settings.shared_preload_libraries`.
+
+Recurring expenses run at `recurrence.time` in `recurrence.timeZone` (pg_cron's `cron.timezone`).
+
+## Migrating from Docker {#module-services-split-pro-migrating}
+
+SplitPro's Compose setup (`docker/prod/compose.yml`) runs two containers. `splitpro` is the app
+and keeps receipts and avatars in the `uploads` volume. `splitpro-db` runs PostgreSQL with
+pg_cron, and the app connects to its `splitpro` database as the `postgres` superuser. The commands
+below use these default names and run as root. Compose prefixes volume names with the project name,
+`split-pro-prod` by default.
+
+Before you start, stop the app container and back up the database. Stopping the app first makes
+sure that the backup has every change, and that only one SplitPro instance uses the database. In
+the Compose project directory:
+
+```console
+# docker compose stop splitpro
+# docker exec splitpro-db pg_dump -U postgres -Fc splitpro > splitpro.dump
+```
+
+Then enable the module and deploy. Move the uploads as described below, and either keep the
+database container or move the data into `services.postgresql`.
+
+### Uploads {#module-services-split-pro-migrating-uploads}
+
+The database refers to uploaded files by name, so the files have to move as well:
+
+```console
+# systemctl stop split-pro
+# cp -aT "$(docker volume inspect -f '{{.Mountpoint}}' split-pro-prod_uploads)" /var/lib/split-pro/uploads
+# chown -R split-pro:split-pro /var/lib/split-pro/uploads
+# systemctl start split-pro
+```
+
+### Keeping the database container {#module-services-split-pro-migrating-keep-database}
+
+In `compose.yml`, publish the database port on the loopback interface (`127.0.0.1:5432:5432`) and
+recreate the `splitpro-db` container. Then point the module at it:
+
+```nix
+{
+  services.split-pro.database = {
+    createLocally = false;
+    host = "127.0.0.1";
+    name = "splitpro";
+    user = "postgres";
+    # Contains POSTGRES_PASSWORD from the Compose .env file.
+    passwordFile = "/run/secrets/split-pro/db-password";
+  };
+}
+```
+
+pg_cron is already set up in the container, so leave
+{option}`services.split-pro.database.configurePgCron` disabled. The container's
+`RECURRENCE_TIME_ZONE` setting still applies. If you changed `RECURRENCE_TIME` in `.env`, set
+{option}`services.split-pro.recurrence.time` to the same value.
+
+### Moving the data into services.postgresql {#module-services-split-pro-migrating-move-database}
+
+With the default {option}`services.split-pro.database.createLocally`, the first deploy starts
+SplitPro on an empty `split-pro` database. The app creates its tables there and schedules a
+maintenance job. The steps below replace both with the data from the container.
+
+First export the pg_cron jobs and the app's tables to files. Run the two commands separately, and
+stop if either of them fails:
+
+```console
+# docker exec splitpro-db psql -U postgres -d splitpro \
+    -c "COPY (SELECT jobid, schedule, command, active, jobname FROM cron.job) TO STDOUT CSV" > jobs.csv
+# docker exec splitpro-db pg_dump -U postgres --schema=public --no-owner --no-privileges splitpro > public.sql
+```
+
+Then load both in a single transaction. If any statement fails, nothing changes, and pg_cron sees
+the copied jobs only after the tables exist. Each recurring expense refers to its job by ID, so the
+jobs keep their IDs and change only their database and role. The tables are loaded as the
+`split-pro` role, so that the role owns them: the app's later migrations change these tables, and in
+PostgreSQL only the owner of a table can change it. The last query fails if `public.sql` didn't
+contain the app's tables, which rolls back the whole transaction.
+
+```console
+# systemctl stop split-pro
+# {
+    echo "DELETE FROM cron.job WHERE database = current_database();"
+    echo "CREATE TEMP TABLE old_job (jobid bigint, schedule text, command text, active boolean, jobname text);"
+    echo "COPY old_job FROM STDIN CSV;"; cat jobs.csv; printf '%s\n' '\.'
+    echo "INSERT INTO cron.job (jobid, schedule, command, active, jobname, database, username, nodeport)"
+    echo "  SELECT jobid, schedule, command, active, jobname, current_database(), 'split-pro',"
+    echo "    current_setting('port')::int FROM old_job;"
+    echo "SELECT setval('cron.jobid_seq', (SELECT max(jobid) FROM cron.job));"
+    echo 'SET ROLE "split-pro";'
+    echo "DROP SCHEMA public CASCADE;"
+    cat public.sql
+    echo 'SELECT count(*) FROM public."_prisma_migrations";'
+  } | runuser -u postgres -- psql -d split-pro -v ON_ERROR_STOP=1 --single-transaction -f -
+# systemctl start split-pro
+```
+
+The files contain user data, including sessions and email addresses, so delete them afterwards.
+
+If `services.postgresql` doesn't listen on port 5432, add `-p` with its port to the `psql`
+command. The module now sets the time zone for recurring expenses
+through {option}`services.split-pro.recurrence.timeZone`. If you changed `RECURRENCE_TIME_ZONE` or
+`RECURRENCE_TIME` in `.env`, set {option}`services.split-pro.recurrence.timeZone` and
+{option}`services.split-pro.recurrence.time` to the same values.
+
+Once everything works, remove the containers and their volumes with `docker compose down -v`.
