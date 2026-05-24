From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/85] kanbn: package and module
Date: Sun, 24 May 2026 16:40:52 +0000
Message-ID: <523674.patch.bd7fe644b853@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/bd7fe644b8530b5cf601caf188d9967e0a723743
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/web-apps/kanbn.nix | 208 ++++++++++++++++++++++
 nixos/tests/all-tests.nix                 |   1 +
 nixos/tests/web-apps/kanbn.nix            |  61 +++++++
 pkgs/by-name/ka/kanbn/package.nix         | 144 +++++++++++++++
 5 files changed, 415 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/kanbn.nix
 create mode 100644 nixos/tests/web-apps/kanbn.nix
 create mode 100644 pkgs/by-name/ka/kanbn/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b9bf52b0068a..425532281aa9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1688,6 +1688,7 @@
   ./services/web-apps/jirafeau.nix
   ./services/web-apps/jitsi-meet.nix
   ./services/web-apps/kanboard.nix
+  ./services/web-apps/kanbn.nix
   ./services/web-apps/karakeep.nix
   ./services/web-apps/kasmweb/default.nix
   ./services/web-apps/kavita.nix
diff --git a/nixos/modules/services/web-apps/kanbn.nix b/nixos/modules/services/web-apps/kanbn.nix
new file mode 100644
index 000000000000..c70c236be195
--- /dev/null
+++ b/nixos/modules/services/web-apps/kanbn.nix
@@ -0,0 +1,208 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.kanbn;
+
+  # Build the environment passed to both the migrate and web units. Only
+  # variables that are non-null are forwarded; everything else is left to
+  # the (optional) environmentFile so secrets can be kept out of the store.
+  baseEnv = {
+    PORT = toString cfg.port;
+    HOSTNAME = cfg.host;
+    NODE_ENV = "production";
+    NEXT_PUBLIC_BASE_URL = cfg.baseUrl;
+  }
+  // lib.optionalAttrs (cfg.database.url != null) {
+    POSTGRES_URL = cfg.database.url;
+  }
+  // cfg.extraEnvironment;
+
+  environmentFiles = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+in
+{
+  options.services.kanbn = {
+    enable = lib.mkEnableOption "kanbn, an open source Trello/Jira alternative";
+
+    package = lib.mkPackageOption pkgs "kanbn" { };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "Address the kanbn web server should bind to.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      description = "TCP port the kanbn web server should listen on.";
+    };
+
+    baseUrl = lib.mkOption {
+      type = lib.types.str;
+      example = "https://kanbn.example.com";
+      description = ''
+        Public base URL kanbn is reachable at. Forwarded as
+        `NEXT_PUBLIC_BASE_URL`.
+      '';
+    };
+
+    database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to provision a local PostgreSQL database and user for
+          kanbn. When enabled, {option}`services.kanbn.database.url` is
+          set automatically to a unix-socket connection string.
+        '';
+      };
+
+      url = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "postgres://kanbn@localhost/kanbn";
+        description = ''
+          PostgreSQL connection URL passed as `POSTGRES_URL`. If null and
+          {option}`createLocally` is true, a unix-socket URL is generated
+          automatically. For secret credentials prefer
+          {option}`environmentFile`.
+        '';
+      };
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/kanbn.env";
+      description = ''
+        Path to an EnvironmentFile read by both kanbn services. Use this
+        to provide secrets such as `BETTER_AUTH_SECRET`, OAuth client
+        credentials or `POSTGRES_URL` without putting them into the
+        Nix store.
+      '';
+    };
+
+    extraEnvironment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          NEXT_PUBLIC_DISABLE_SIGN_UP = "true";
+          LOG_LEVEL = "info";
+        }
+      '';
+      description = ''
+        Extra environment variables passed to the kanbn services. See the
+        upstream documentation and `docker-compose.yml` for the full list
+        of supported variables.
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "kanbn";
+      description = "User the kanbn services run as.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "kanbn";
+      description = "Group the kanbn services run as.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # When createLocally is on, default POSTGRES_URL to a peer-auth socket
+    # connection (only if the user did not set one explicitly).
+    services.kanbn.database.url = lib.mkIf cfg.database.createLocally (
+      lib.mkDefault "postgres://${cfg.user}@localhost/kanbn?host=/run/postgresql"
+    );
+
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ "kanbn" ];
+      ensureUsers = [
+        {
+          name = cfg.user;
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    users.users.${cfg.user} = lib.mkIf (cfg.user == "kanbn") {
+      isSystemUser = true;
+      group = cfg.group;
+      description = "kanbn service user";
+    };
+    users.groups.${cfg.group} = lib.mkIf (cfg.group == "kanbn") { };
+
+    systemd.services.kanbn-migrate = {
+      description = "kanbn database migrations";
+      wantedBy = [ "multi-user.target" ];
+      before = [ "kanbn.service" ];
+      after = lib.optional cfg.database.createLocally "postgresql.target";
+      requires = lib.optional cfg.database.createLocally "postgresql.target";
+      environment = baseEnv // {
+        # drizzle-kit tries to create ~/.local/share/drizzle-studio.
+        HOME = "/tmp";
+      };
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = environmentFiles;
+        ExecStart = "${cfg.package}/bin/kanbn-migrate";
+        PrivateTmp = true;
+      };
+    };
+
+    systemd.services.kanbn = {
+      description = "kanbn web server";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+        "kanbn-migrate.service"
+      ]
+      ++ lib.optional cfg.database.createLocally "postgresql.target";
+      requires = [ "kanbn-migrate.service" ];
+      environment = baseEnv;
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = environmentFiles;
+        # bootstrap.cjs writes apps/web/public/__ENV.js at startup with the
+        # current NEXT_PUBLIC_* values, so the web tree must be writable.
+        # Copy the read-only store tree into RuntimeDirectory before starting.
+        ExecStartPre = "${pkgs.coreutils}/bin/cp -a --no-preserve=mode,ownership ${cfg.package}/lib/kanbn/web/. /run/kanbn/";
+        ExecStart = "${lib.getExe pkgs.nodejs_20} /run/kanbn/bootstrap.cjs";
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        RuntimeDirectory = "kanbn";
+        RuntimeDirectoryMode = "0750";
+        StateDirectory = "kanbn";
+        WorkingDirectory = "/run/kanbn";
+
+        # Hardening
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ mkg20001 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a04a79351ea0..6ae5fc796812 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -830,6 +830,7 @@ in
   kanboard = runTest ./web-apps/kanboard.nix;
   kanidm = runTest ./kanidm.nix;
   kanidm-provisioning = runTest ./kanidm-provisioning.nix;
+  kanbn = runTest ./web-apps/kanbn.nix;
   karakeep = runTest ./web-apps/karakeep.nix;
   karma = runTest ./karma.nix;
   kavita = runTest ./kavita.nix;
diff --git a/nixos/tests/web-apps/kanbn.nix b/nixos/tests/web-apps/kanbn.nix
new file mode 100644
index 000000000000..67cba0aded66
--- /dev/null
+++ b/nixos/tests/web-apps/kanbn.nix
@@ -0,0 +1,61 @@
+{ lib, ... }:
+let
+  port = 3000;
+  host = "kanbn";
+in
+{
+  name = "kanbn";
+  meta.maintainers = with lib.maintainers; [ mkg20001 ];
+
+  nodes.${host} =
+    { pkgs, ... }:
+    {
+      networking.firewall.allowedTCPPorts = [ port ];
+
+      services.kanbn = {
+        enable = true;
+        host = "0.0.0.0";
+        inherit port;
+        baseUrl = "http://${host}:${toString port}";
+        extraEnvironment = {
+          # Required by better-auth; the test does not depend on the value.
+          BETTER_AUTH_SECRET = "test-secret-test-secret-test-secret-32b";
+          # Allow email/password sign-up so the test can create a user.
+          NEXT_PUBLIC_ALLOW_CREDENTIALS = "true";
+          NEXT_PUBLIC_DISABLE_EMAIL = "true";
+          LOG_LEVEL = "info";
+        };
+      };
+    };
+
+  testScript = ''
+    import json
+
+    ${host}.wait_for_unit("postgresql.target")
+    ${host}.wait_for_unit("kanbn-migrate.service")
+    ${host}.wait_for_unit("kanbn.service")
+    ${host}.wait_for_open_port(${toString port})
+
+    # The landing page should render.
+    ${host}.wait_until_succeeds(
+        "curl -sSf -o /dev/null http://localhost:${toString port}/",
+        timeout=120,
+    )
+
+    # Sign up a user via better-auth and confirm we get back a session.
+    payload = json.dumps({
+        "email": "test@example.com",
+        "password": "hunter22hunter22",
+        "name": "Test User",
+    })
+    resp = ${host}.succeed(
+        "curl -sSf -X POST "
+        "-H 'Content-Type: application/json' "
+        f"-d {json.dumps(payload)} "
+        "http://localhost:${toString port}/api/auth/sign-up/email"
+    )
+    data = json.loads(resp)
+    assert "user" in data, f"sign-up did not return a user: {data}"
+    assert data["user"]["email"] == "test@example.com", data
+  '';
+}
diff --git a/pkgs/by-name/ka/kanbn/package.nix b/pkgs/by-name/ka/kanbn/package.nix
new file mode 100644
index 000000000000..af3eabafaf3d
--- /dev/null
+++ b/pkgs/by-name/ka/kanbn/package.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+  nodejs_20,
+  pnpm_9,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  makeWrapper,
+  plus-jakarta-sans,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kanbn";
+  version = "0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "kanbn";
+    repo = "kan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vI/JS3ZJBuNMJmyhzSTMT6reYwx+5jTP5IICWbPL0x4=";
+  };
+
+  postPatch = ''
+    # The build sandbox has no network access, so swap the next/font/google
+    # import for a local TTF shipped via the plus-jakarta-sans nixpkg.
+    mkdir -p apps/web/src/fonts
+    cp ${plus-jakarta-sans}/share/fonts/truetype/PlusJakartaSans-Regular.ttf \
+      apps/web/src/fonts/PlusJakartaSans.ttf
+
+    substituteInPlace apps/web/src/pages/_app.tsx \
+      --replace-fail \
+        'import { Plus_Jakarta_Sans } from "next/font/google";' \
+        'import localFont from "next/font/local";' \
+      --replace-fail \
+        'const jakarta = Plus_Jakarta_Sans({
+  subsets: ["latin"],
+  display: "swap",
+});' \
+        'const jakarta = localFont({ src: "../fonts/PlusJakartaSans.ttf", display: "swap" });'
+  '';
+
+  nativeBuildInputs = [
+    nodejs_20
+    pnpm_9
+    pnpmConfigHook
+    makeWrapper
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_9;
+    fetcherVersion = 3;
+    hash = "sha256-I41ZQ5zQ8KPFRlw5eGzN4xCGkarz3LGJcHJ/4NUGTKI=";
+  };
+
+  env = {
+    # Force the standalone Next.js output, matching the upstream Dockerfile.
+    NEXT_PUBLIC_USE_STANDALONE_OUTPUT = "true";
+    NEXT_PUBLIC_APP_VERSION = finalAttrs.version;
+    CI = "true";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd apps/web
+    pnpm exec next build --turbopack
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/doc/kanbn
+    cp README.md LICENSE $out/share/doc/kanbn/ || true
+
+    LIB=$out/lib/kanbn
+    mkdir -p $LIB
+
+    # --- Web (Next.js standalone) -------------------------------------------
+    # Layout matches what apps/web/bootstrap.cjs expects: it requires
+    # ./apps/web/server.js relative to its own location and writes to
+    # ./apps/web/public/__ENV.js .
+    mkdir -p $LIB/web
+    cp -a apps/web/.next/standalone/. $LIB/web/
+    mkdir -p $LIB/web/apps/web/.next
+    cp -a apps/web/.next/static $LIB/web/apps/web/.next/static
+    cp -a apps/web/public $LIB/web/apps/web/public
+    cp apps/web/bootstrap.cjs $LIB/web/bootstrap.cjs
+
+    # --- DB migrations ------------------------------------------------------
+    # Ship the drizzle config + migrations together with the relevant
+    # node_modules so `drizzle-kit migrate` can run at deploy time.
+    mkdir -p $LIB/db
+    cp packages/db/drizzle.config.ts $LIB/db/
+    cp -a packages/db/migrations $LIB/db/migrations
+    cp -a packages/db/src $LIB/db/src
+    cp -a node_modules $LIB/db/node_modules
+
+    # --- Wrappers -----------------------------------------------------------
+    mkdir -p $out/bin
+
+    makeWrapper ${lib.getExe nodejs_20} $out/bin/kanbn \
+      --add-flags "$LIB/web/bootstrap.cjs" \
+      --set-default HOSTNAME "0.0.0.0" \
+      --set-default PORT "3000" \
+      --set NODE_ENV "production"
+
+    makeWrapper ${lib.getExe nodejs_20} $out/bin/kanbn-migrate \
+      --add-flags "$LIB/db/node_modules/.bin/drizzle-kit" \
+      --add-flags "migrate" \
+      --chdir "$LIB/db"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    # Drop large build-only dependencies that are not needed at runtime by
+    # the standalone server.
+    rm -rf $out/lib/kanbn/db/node_modules/{@next,next,@swc,turbo,@turbo} || true
+    # Remove broken symlinks left over from pruning.
+    find $out/lib/kanbn -type l ! -exec test -e {} \; -delete
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) kanbn; };
+  };
+
+  meta = {
+    description = "Open source alternative to Trello, Asana and Jira";
+    homepage = "https://kan.bn";
+    changelog = "https://github.com/kanbn/kan/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mkg20001 ];
+    mainProgram = "kanbn";
+    platforms = lib.platforms.linux;
+  };
+})
