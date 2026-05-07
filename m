From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] happier: init at 0.2.1
Date: Thu, 07 May 2026 08:54:46 +0000
Message-ID: <517600.patch.74a4a121709f@nixpkgs.nixlore.dev>
In-Reply-To: <517600@nixpkgs.nixlore.dev>
References: <517600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517600/commits/74a4a121709f2eca2165503c71fe53991a3795a7
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/happier-server.nix    | 192 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/happier-server.nix                |  26 +++
 pkgs/by-name/ha/happier-server/package.nix    | 109 ++++++++++
 pkgs/by-name/ha/happier/package.nix           |  99 +++++++++
 6 files changed, 428 insertions(+)
 create mode 100644 nixos/modules/services/networking/happier-server.nix
 create mode 100644 nixos/tests/happier-server.nix
 create mode 100644 pkgs/by-name/ha/happier-server/package.nix
 create mode 100644 pkgs/by-name/ha/happier/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dfc82f98fcfd..ca9a582759e8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1225,6 +1225,7 @@
   ./services/networking/gvpe.nix
   ./services/networking/hans.nix
   ./services/networking/haproxy.nix
+  ./services/networking/happier-server.nix
   ./services/networking/harmonia.nix
   ./services/networking/headplane.nix
   ./services/networking/headscale.nix
diff --git a/nixos/modules/services/networking/happier-server.nix b/nixos/modules/services/networking/happier-server.nix
new file mode 100644
index 000000000000..c4a1c79f7b5b
--- /dev/null
+++ b/nixos/modules/services/networking/happier-server.nix
@@ -0,0 +1,192 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.happier-server;
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    optional
+    optionalString
+    types
+    ;
+
+  envFormat = pkgs.formats.keyValue { };
+  dataDir = "/var/lib/${cfg.stateDirectory}";
+  filesDir = "${dataDir}/files";
+  dbDir = "${dataDir}/db";
+  migrationsDir = "${cfg.package}/lib/happier-server/prisma/sqlite/migrations";
+  nodeModulesDir = "${cfg.package}/lib/happier-server/node_modules";
+  prismaEngine = "${cfg.package}/lib/happier-server/generated/sqlite-client/${
+    if pkgs.stdenv.hostPlatform.isAarch64 then
+      "libquery_engine-linux-arm64-openssl-3.0.x.so.node"
+    else
+      "libquery_engine-debian-openssl-3.0.x.so.node"
+  }";
+  settingsFile = envFormat.generate "happier-server-env" (
+    {
+      PORT = toString cfg.port;
+      HAPPIER_SERVER_HOST = cfg.host;
+      METRICS_ENABLED = false;
+      HAPPIER_DB_PROVIDER = "sqlite";
+      DATABASE_URL = "file:${dbDir}/happier-server-light.sqlite";
+      HAPPIER_FILES_BACKEND = "local";
+      NODE_PATH = nodeModulesDir;
+      PRISMA_CLIENT_ENGINE_TYPE = "library";
+      PRISMA_QUERY_ENGINE_LIBRARY = prismaEngine;
+      HAPPIER_SQLITE_AUTO_MIGRATE = true;
+      HAPPIER_SQLITE_MIGRATIONS_DIR = migrationsDir;
+      HAPPIER_SERVER_LIGHT_DATA_DIR = dataDir;
+      HAPPIER_SERVER_LIGHT_FILES_DIR = filesDir;
+      HAPPIER_SERVER_LIGHT_DB_DIR = dbDir;
+    }
+    // cfg.environment
+  );
+in
+{
+  meta.maintainers = with lib.maintainers; [ imalison ];
+
+  options.services.happier-server = {
+    enable = mkEnableOption "Happier relay server";
+
+    package = mkPackageOption pkgs "happier-server" { };
+
+    host = mkOption {
+      type = types.str;
+      default = "0.0.0.0";
+      description = "Address the Happier relay server listens on.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 3000;
+      description = "Port the Happier relay server listens on.";
+    };
+
+    stateDirectory = mkOption {
+      type = types.str;
+      default = "happier-server";
+      description = ''
+        State directory managed by systemd under `/var/lib`.
+      '';
+    };
+
+    masterSecretFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/happier-server/master-secret";
+      description = ''
+        File containing `HANDY_MASTER_SECRET`. The service loads this through systemd credentials.
+      '';
+    };
+
+    environment = mkOption {
+      type = types.attrsOf (
+        types.oneOf [
+          types.str
+          types.int
+          types.bool
+        ]
+      );
+      default = { };
+      example = {
+        HAPPIER_PUBLIC_SERVER_URL = "https://happier.example.com";
+      };
+      description = ''
+        Environment variables passed to the Happier relay server.
+        This is written to the Nix store, so secrets should go in
+        `environmentFile` or `masterSecretFile`.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/happier-server/env";
+      description = ''
+        Environment file loaded by systemd. Use this for secrets and deployment-specific settings.
+      '';
+    };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = "Additional command-line arguments passed to `happier-server`.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    warnings = optional (cfg.masterSecretFile == null) ''
+      `services.happier-server.masterSecretFile` is not set. Upstream self-hosting examples require `HANDY_MASTER_SECRET`; set it with `masterSecretFile` or provide it through `environmentFile`.
+    '';
+
+    systemd.services.happier-server = {
+      description = "Happier relay server";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      restartTriggers = [
+        cfg.package
+        settingsFile
+      ];
+
+      preStart = ''
+        mkdir -p "$HAPPIER_SERVER_LIGHT_FILES_DIR" "$HAPPIER_SERVER_LIGHT_DB_DIR"
+      '';
+
+      script = ''
+        ${optionalString (cfg.masterSecretFile != null) ''
+          export HANDY_MASTER_SECRET="$(${pkgs.systemd}/bin/systemd-creds cat HANDY_MASTER_SECRET)"
+        ''}
+        exec ${getExe cfg.package} ${lib.escapeShellArgs cfg.extraArgs}
+      '';
+
+      serviceConfig = {
+        DynamicUser = true;
+        EnvironmentFile = [ settingsFile ] ++ optional (cfg.environmentFile != null) cfg.environmentFile;
+        LoadCredential = optional (
+          cfg.masterSecretFile != null
+        ) "HANDY_MASTER_SECRET:${cfg.masterSecretFile}";
+        StateDirectory = cfg.stateDirectory;
+        StateDirectoryMode = "0700";
+        WorkingDirectory = dataDir;
+        Restart = "on-failure";
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "~@clock @cpu-emulation @debug @module @mount @obsolete @privileged @raw-io @reboot @resources @swap";
+        UMask = "0077";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f6164ed44abc..0c395fc14f54 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -708,6 +708,7 @@ in
     package = pkgs.hadoop_3_3;
   };
   haproxy = runTest ./haproxy.nix;
+  happier-server = runTest ./happier-server.nix;
   harmonia = runTest ./harmonia.nix;
   haste-server = runTest ./haste-server.nix;
   hbase2 = runTest {
diff --git a/nixos/tests/happier-server.nix b/nixos/tests/happier-server.nix
new file mode 100644
index 000000000000..822e9e3fdd75
--- /dev/null
+++ b/nixos/tests/happier-server.nix
@@ -0,0 +1,26 @@
+{ pkgs, lib, ... }:
+
+{
+  name = "happier-server";
+  meta.maintainers = with lib.maintainers; [ imalison ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.happier-server = {
+        enable = true;
+        masterSecretFile = pkgs.writeText "happier-server-master-secret" "happier-server-test-secret";
+      };
+
+      environment.systemPackages = [ pkgs.sqlite ];
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("happier-server.service")
+    machine.wait_for_open_port(3000)
+    machine.succeed("test -s /var/lib/happier-server/db/happier-server-light.sqlite")
+    machine.succeed("sqlite3 /var/lib/happier-server/db/happier-server-light.sqlite '.tables' | grep -w _prisma_migrations")
+  '';
+}
diff --git a/pkgs/by-name/ha/happier-server/package.nix b/pkgs/by-name/ha/happier-server/package.nix
new file mode 100644
index 000000000000..4b3aa3e07022
--- /dev/null
+++ b/pkgs/by-name/ha/happier-server/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  openssl,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  pname = "happier-server";
+  version = "0.2.0";
+
+  sources = {
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/happier-dev/happier/releases/download/server-v${version}/happier-server-v${version}-darwin-arm64.tar.gz";
+      hash = "sha256-TT1tZ0N5YvMPl4MuAz2gG5mOKZEBszVkpt74uHhwsbg=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/happier-dev/happier/releases/download/server-v${version}/happier-server-v${version}-linux-arm64.tar.gz";
+      hash = "sha256-EIRHvDL3GE+RgC18dWUo7v4gK/RhIbzcgnpWNa+jhjI=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://github.com/happier-dev/happier/releases/download/server-v${version}/happier-server-v${version}-darwin-x64.tar.gz";
+      hash = "sha256-Cw9bWPlIccqcUkpvQKMe4kScuRHopmWxKhAYmT7EoHM=";
+    };
+    x86_64-linux = fetchurl {
+      url = "https://github.com/happier-dev/happier/releases/download/server-v${version}/happier-server-v${version}-linux-x64.tar.gz";
+      hash = "sha256-ZAg+3bsYHM1KERNnApWUVnDXvdMLhqNC7Pa5iI6gvvI=";
+    };
+  };
+  platforms = builtins.attrNames sources;
+  prismaEngineName =
+    if stdenv.hostPlatform.isAarch64 then
+      "libquery_engine-linux-arm64-openssl-3.0.x.so.node"
+    else
+      "libquery_engine-debian-openssl-3.0.x.so.node";
+in
+
+stdenv.mkDerivation {
+  inherit pname version;
+
+  strictDeps = true;
+
+  src =
+    if builtins.elem system platforms then
+      sources.${system}
+    else
+      throw "Source for happier-server is not available for ${system}";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    openssl
+    stdenv.cc.cc.lib
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tar --warning=no-unknown-keyword -xzf $src
+    sourceRoot=happier-server-v${version}-${stdenv.hostPlatform.parsed.kernel.name}-${
+      if stdenv.hostPlatform.isAarch64 then "arm64" else "x64"
+    }
+
+    runHook postUnpack
+  '';
+
+  # strip removes the payload embedded in Bun standalone executables.
+  dontStrip = true;
+
+  postPatch = ''
+    find . -name '._*' -delete
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/happier-server
+    cp -r . $out/lib/happier-server/
+    ln -s $out/lib/happier-server/happier-server $out/bin/happier-server
+
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      for prismaClient in \
+        $out/lib/happier-server/generated/mysql-client \
+        $out/lib/happier-server/generated/sqlite-client \
+        $out/lib/happier-server/node_modules/.prisma/client
+      do
+        ln -s ${prismaEngineName} "$prismaClient/libquery_engine-linux-nixos.so.node"
+      done
+    ''}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Self-hostable relay server for Happier";
+    homepage = "https://github.com/happier-dev/happier";
+    changelog = "https://github.com/happier-dev/happier/releases/tag/server-v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ imalison ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    inherit platforms;
+    mainProgram = "happier-server";
+  };
+}
diff --git a/pkgs/by-name/ha/happier/package.nix b/pkgs/by-name/ha/happier/package.nix
new file mode 100644
index 000000000000..56a586ed8a8a
--- /dev/null
+++ b/pkgs/by-name/ha/happier/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  openssl,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  pname = "happier";
+  version = "0.2.1";
+
+  sources = {
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/happier-dev/happier/releases/download/cli-v${version}/happier-v${version}-darwin-arm64.tar.gz";
+      hash = "sha256-Sb4uQHnEzsm04ipwP/PaVMHQpTr4prBknt4Bn1+/fsg=";
+    };
+    aarch64-linux = fetchurl {
+      url = "https://github.com/happier-dev/happier/releases/download/cli-v${version}/happier-v${version}-linux-arm64.tar.gz";
+      hash = "sha256-gXLKHTEuTzuU4BlX56uuL4/IZDoVzofcrgbm/GQyKKU=";
+    };
+    x86_64-darwin = fetchurl {
+      url = "https://github.com/happier-dev/happier/releases/download/cli-v${version}/happier-v${version}-darwin-x64.tar.gz";
+      hash = "sha256-ymaKtVaYupPTmXHrTyuzJ34f62kkmnlXEytlJR5CfU4=";
+    };
+    x86_64-linux = fetchurl {
+      url = "https://github.com/happier-dev/happier/releases/download/cli-v${version}/happier-v${version}-linux-x64.tar.gz";
+      hash = "sha256-fH8EntUuvj6lXGEmqGqNfYnDC+Ng7o8pE2l5GdWpRnk=";
+    };
+  };
+  platforms = builtins.attrNames sources;
+in
+
+stdenv.mkDerivation {
+  inherit pname version;
+
+  strictDeps = true;
+
+  src =
+    if builtins.elem system platforms then
+      sources.${system}
+    else
+      throw "Source for happier is not available for ${system}";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    openssl
+    stdenv.cc.cc.lib
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tar --warning=no-unknown-keyword -xzf $src
+    sourceRoot=happier-v${version}-${stdenv.hostPlatform.parsed.kernel.name}-${
+      if stdenv.hostPlatform.isAarch64 then "arm64" else "x64"
+    }
+
+    runHook postUnpack
+  '';
+
+  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [
+    # Unused node-pty musl prebuild bundled in the upstream binary release.
+    "libc.musl-x86_64.so.1"
+  ];
+
+  # strip removes the payload embedded in Bun standalone executables.
+  dontStrip = true;
+
+  postPatch = ''
+    find . -name '._*' -delete
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib/happier
+    cp -r . $out/lib/happier/
+    ln -s $out/lib/happier/happier $out/bin/happier
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Mobile and web client for Claude Code, Codex, and other coding agents";
+    homepage = "https://github.com/happier-dev/happier";
+    changelog = "https://github.com/happier-dev/happier/releases/tag/cli-v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ imalison ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    inherit platforms;
+    mainProgram = "happier";
+  };
+}
