From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minuspod: init at 2.98.2
Date: Tue, 29 Sep 2026 18:31:45 +0000
Message-ID: <568344.patch.5e28b7574fcc@nixpkgs.nixlore.dev>
In-Reply-To: <568344@nixpkgs.nixlore.dev>
References: <568344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568344/commits/5e28b7574fccba1538c75e07a888d3f453f05afc
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/minuspod.nix      | 182 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/minuspod.nix                      |  24 +++
 pkgs/by-name/mi/minuspod/frontend.nix         |  49 +++++
 pkgs/by-name/mi/minuspod/package.nix          | 131 +++++++++++++
 7 files changed, 390 insertions(+)
 create mode 100644 nixos/modules/services/misc/minuspod.nix
 create mode 100644 nixos/tests/minuspod.nix
 create mode 100644 pkgs/by-name/mi/minuspod/frontend.nix
 create mode 100644 pkgs/by-name/mi/minuspod/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 7427d7232f42..a3c2911d8a18 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -74,6 +74,8 @@
 
 - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
 
+- [MinusPod](https://github.com/ttlequals0/MinusPod), a self-hosted server that removes ads from podcasts before you ever hit play. Available as [services.minuspod](#opt-services.minuspod.enable).
+
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
 
 - [P2Pool](https://github.com/SChernykh/p2pool), a decentralized mining pool for Monero. Available as [services.p2pool](#opt-services.p2pool.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2b0ad3963f2a..79724998a5dc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -949,6 +949,7 @@
   ./services/misc/mediatomb.nix
   ./services/misc/memos.nix
   ./services/misc/metabase.nix
+  ./services/misc/minuspod.nix
   ./services/misc/mollysocket.nix
   ./services/misc/moonraker.nix
   ./services/misc/mqtt2influxdb.nix
diff --git a/nixos/modules/services/misc/minuspod.nix b/nixos/modules/services/misc/minuspod.nix
new file mode 100644
index 000000000000..2936d4d63234
--- /dev/null
+++ b/nixos/modules/services/misc/minuspod.nix
@@ -0,0 +1,182 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.minuspod;
+in
+{
+  options = {
+    services.minuspod = {
+      enable = lib.mkEnableOption "MinusPod, self-hosted podcast ad-removal server";
+
+      package = lib.mkPackageOption pkgs "minuspod" { };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "minuspod";
+        description = "User account under which MinusPod runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "minuspod";
+        description = "Group under which MinusPod runs.";
+      };
+
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "minuspod";
+        description = ''
+          Path to MinusPod data (SQLite DB, downloads, cache) inside of /var/lib.
+        '';
+      };
+
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        example = "0.0.0.0";
+        description = ''
+          Host address which MinusPod listens on.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8000;
+        description = ''
+          TCP port MinusPod listens on.
+        '';
+      };
+
+      baseUrl = lib.mkOption {
+        type = lib.types.str;
+        default = "http://localhost:8000";
+        example = "https://podcasts.example.com";
+        description = ''
+          Public URL for generated feed links (`BASE_URL`).
+          Should match the externally reachable address.
+        '';
+      };
+
+      environment = lib.mkOption {
+        type = lib.types.attrsOf lib.types.str;
+        default = { };
+        example = {
+          LLM_PROVIDER = "ollama";
+          OPENAI_BASE_URL = "http://127.0.0.1:11434/v1";
+          OPENAI_MODEL = "qwen3:14b";
+          WHISPER_BACKEND = "openai-api";
+          WHISPER_API_BASE_URL = "https://api.groq.com/openai/v1";
+        };
+        description = ''
+          Extra environment variables for MinusPod.
+          Secrets should use `environmentFile`.
+          See <https://github.com/ttlequals0/MinusPod/blob/main/docs/environment-variables.md>
+          and `.env.example` for all options (`LLM_PROVIDER`,
+          `ANTHROPIC_API_KEY`, `OPENROUTER_API_KEY`, `OPENAI_BASE_URL`,
+          `OPENAI_MODEL`, `WHISPER_MODEL`, `WHISPER_BACKEND`, ...).
+        '';
+      };
+
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = "/var/lib/secrets/minuspod.env";
+        description = ''
+          Environment file with secrets (e.g. `ANTHROPIC_API_KEY`,
+          `OPENROUTER_API_KEY`, `MINUSPOD_MASTER_PASSPHRASE`,
+          `MINUSPOD_SETUP_TOKEN`), passed to systemd via `EnvironmentFile`.
+          Useful to prevent secrets from being world-readable in the Nix store.
+        '';
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Open ports in the firewall for the MinusPod web interface and feeds.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.minuspod = {
+      description = "MinusPod podcast ad-removal server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        DATA_DIR = "/var/lib/${cfg.dataDir}";
+        MINUSPOD_DATA_DIR = "/var/lib/${cfg.dataDir}";
+        HOME = "/var/lib/${cfg.dataDir}";
+        HF_HOME = "/var/lib/${cfg.dataDir}/.cache";
+        HUGGINGFACE_HUB_CACHE = "/var/lib/${cfg.dataDir}/.cache/hub";
+        XDG_CACHE_HOME = "/var/lib/${cfg.dataDir}/.cache";
+        BASE_URL = cfg.baseUrl;
+        MINUSPOD_PORT = toString cfg.port;
+        GUNICORN_BIND = "${cfg.host}:${toString cfg.port}";
+      }
+      // cfg.environment;
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = cfg.dataDir;
+        WorkingDirectory = "/var/lib/${cfg.dataDir}";
+        ExecStart = "${lib.getExe cfg.package}";
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
+        Restart = "on-failure";
+
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        CapabilityBoundingSet = "";
+        UMask = "0027";
+      };
+    };
+
+    users.users = lib.mkIf (cfg.user == "minuspod") {
+      minuspod = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = "/var/lib/${cfg.dataDir}";
+        description = "MinusPod service user";
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "minuspod") {
+      minuspod = { };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ tlvince ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5b2eb1e4fc9d..a3bbf16863ba 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1133,6 +1133,7 @@ in
   minidlna = runTest ./minidlna.nix;
   miniflux = runTest ./miniflux.nix;
   minio = runTest ./minio.nix;
+  minuspod = runTest ./minuspod.nix;
   miracle-wm = runTest ./miracle-wm.nix;
   miriway = runTest ./miriway.nix;
   misc = runTest ./misc.nix;
diff --git a/nixos/tests/minuspod.nix b/nixos/tests/minuspod.nix
new file mode 100644
index 000000000000..a249eb1648d4
--- /dev/null
+++ b/nixos/tests/minuspod.nix
@@ -0,0 +1,24 @@
+{ lib, ... }:
+{
+  name = "minuspod";
+  meta.maintainers = with lib.maintainers; [ tlvince ];
+
+  containers.machine =
+    { pkgs, ... }:
+    {
+      services.minuspod = {
+        enable = true;
+        host = "127.0.0.1";
+        port = 8000;
+        baseUrl = "http://localhost:8000";
+        environment.MINUSPOD_REQUIRE_AUTH = "false";
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("minuspod.service")
+    machine.wait_for_open_port(8000)
+    machine.succeed("curl --fail http://127.0.0.1:8000/api/v1/health")
+    machine.succeed("curl --fail http://127.0.0.1:8000/ui/ | grep -i minuspod")
+  '';
+}
diff --git a/pkgs/by-name/mi/minuspod/frontend.nix b/pkgs/by-name/mi/minuspod/frontend.nix
new file mode 100644
index 000000000000..8902d00fe6d4
--- /dev/null
+++ b/pkgs/by-name/mi/minuspod/frontend.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildNpmPackage,
+  nodejs_26,
+  src,
+  version,
+}:
+
+buildNpmPackage {
+  pname = "minuspod-frontend";
+  inherit src version;
+
+  sourceRoot = "source/frontend";
+
+  nodejs = nodejs_26;
+
+  npmDepsHash = "sha256-RMOfQ6dMSa9SDI0a6tMnWrGNmjglZ5QYpZqW8XLWd/Q=";
+
+  npmBuildScript = "build";
+
+  postPatch = ''
+    substituteInPlace vite.config.ts \
+      --replace-fail "'../static/ui'" "'dist'"
+  '';
+
+  env.CYPRESS_INSTALL_BINARY = "0";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/minuspod
+    cp -r dist $out/share/minuspod/ui
+
+    mkdir -p $out/share/minuspod/ui/swagger
+    cp node_modules/swagger-ui-dist/swagger-ui.css \
+       node_modules/swagger-ui-dist/swagger-ui-bundle.js \
+       node_modules/swagger-ui-dist/swagger-ui-standalone-preset.js \
+       $out/share/minuspod/ui/swagger/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "MinusPod frontend";
+    homepage = "https://github.com/ttlequals0/MinusPod";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/mi/minuspod/package.nix b/pkgs/by-name/mi/minuspod/package.nix
new file mode 100644
index 000000000000..1c418dfb169f
--- /dev/null
+++ b/pkgs/by-name/mi/minuspod/package.nix
@@ -0,0 +1,131 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  python3Packages,
+  ffmpeg-headless,
+  chromaprint,
+  makeWrapper,
+  nix-update-script,
+  nixosTests,
+  withLocalTranscription ? false,
+}:
+
+let
+  version = "2.98.2";
+
+  src = fetchFromGitHub {
+    owner = "ttlequals0";
+    repo = "MinusPod";
+    tag = "v${version}";
+    hash = "sha256-VhKEUoFTgaH9LrQbU9gmzhCajbz7gSr0OPIZr8eYEmg=";
+  };
+
+  frontend = callPackage ./frontend.nix {
+    inherit src version;
+  };
+
+  pythonPackages = python3Packages;
+
+  deps =
+    with pythonPackages;
+    [
+      anthropic
+      beautifulsoup4
+      cryptography
+      defusedxml
+      feedparser
+      flask
+      flask-compress
+      flask-limiter
+      gunicorn
+      huggingface-hub
+      nh3
+      numpy
+      openai
+      pillow
+      pyacoustid
+      pyjwt
+      python-slugify
+      rapidfuzz
+      redis
+      requests
+      scikit-learn
+      tldextract
+    ]
+    ++ lib.optionals withLocalTranscription [
+      ctranslate2
+      faster-whisper
+    ];
+
+  pythonPath = pythonPackages.makePythonPath deps;
+
+  runtimeBinPath = lib.makeBinPath [
+    ffmpeg-headless
+    chromaprint
+  ];
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
+  pname = "minuspod";
+  inherit version src;
+  format = "other";
+
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  dependencies = deps;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/minuspod
+
+    cp -r src $out/lib/minuspod/src
+    cp version.py $out/lib/minuspod/version.py
+    cp openapi.yaml $out/lib/minuspod/openapi.yaml
+    cp gunicorn.conf.py $out/lib/minuspod/gunicorn.conf.py
+    cp -r assets $out/lib/minuspod/assets
+    cp -r assets $out/lib/minuspod/assets_builtin
+
+    mkdir -p $out/lib/minuspod/static
+    cp -r ${frontend}/share/minuspod/ui $out/lib/minuspod/static/ui
+    chmod -R a+rX $out/lib/minuspod/static/ui
+
+    substituteInPlace $out/lib/minuspod/gunicorn.conf.py \
+      --replace-fail 'src_dir = "/app/src"' 'src_dir = os.path.join(os.path.dirname(os.path.abspath(__file__)), "src")'
+
+    mkdir -p $out/bin
+    makeWrapper ${pythonPackages.gunicorn}/bin/gunicorn $out/bin/minuspod \
+      --chdir $out/lib/minuspod/src \
+      --prefix PYTHONPATH : "$out/lib/minuspod/src:$out/lib/minuspod:${pythonPath}" \
+      --prefix PATH : "${runtimeBinPath}" \
+      --add-flags "-c $out/lib/minuspod/gunicorn.conf.py main_app:app"
+
+    runHook postInstall
+  '';
+
+  # Upstream tests require network access and LLM API keys.
+  doCheck = false;
+
+  passthru = {
+    inherit frontend;
+    tests.basic = nixosTests.minuspod;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Self-hosted server that removes ads from podcasts before you ever hit play";
+    homepage = "https://github.com/ttlequals0/MinusPod";
+    changelog = "https://github.com/ttlequals0/MinusPod/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tlvince ];
+    platforms = lib.platforms.linux;
+    mainProgram = "minuspod";
+  };
+})
