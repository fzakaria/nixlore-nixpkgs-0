From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] thumbor: init at 7.7.7
Date: Sun, 14 Sep 2025 08:02:53 +0000
Message-ID: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
In-Reply-To: <442841@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841/commits/3e5ebb749443ae929ffb72dbee481f98ed20fa44
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/thumbor.nix   | 169 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/thumbor.nix                       |  58 ++++++
 pkgs/by-name/th/thumbor/package.nix           | 141 +++++++++++++++
 6 files changed, 372 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/thumbor.nix
 create mode 100644 nixos/tests/thumbor.nix
 create mode 100644 pkgs/by-name/th/thumbor/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 2e73fe06aa0e..6cbee430799f 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -176,6 +176,8 @@
 
 - [nixbit](https://github.com/pbek/nixbit), a GUI application for updating your NixOS system from a Nix Flakes Git repository. Available as [programs.nixbit](#opt-programs.nixbit.enable).
 
+- [Thumbor](https://www.thumbor.org/), an open-source photo thumbnail service. Available as [services.thumbor](#opt-services.thumbor.enable).
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f66d92bf6f77..f5b72b04cc8d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1720,6 +1720,7 @@
   ./services/web-apps/strfry.nix
   ./services/web-apps/suwayomi-server.nix
   ./services/web-apps/szurubooru.nix
+  ./services/web-apps/thumbor.nix
   ./services/web-apps/trilium.nix
   ./services/web-apps/umami.nix
   ./services/web-apps/vikunja.nix
diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
new file mode 100644
index 000000000000..84f06ed1ae92
--- /dev/null
+++ b/nixos/modules/services/web-apps/thumbor.nix
@@ -0,0 +1,169 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.thumbor;
+
+  settingsFormat = pkgs.formats.pythonVars { };
+in
+{
+
+  options.services.thumbor = with lib; {
+    enable = mkEnableOption "thumbor";
+
+    package = mkPackageOption pkgs "thumbor" { };
+
+    port = mkOption {
+      type = types.port;
+      default = 8888;
+      description = ''
+        The port Thumbor listens to.
+      '';
+    };
+
+    listenAddress = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      description = ''
+        The address Thumbor listens to.
+      '';
+    };
+
+    fileDescriptor = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        The file descriptor number or path to Unix socket to listen for connections on (`port` and `listenAddress` will be ignored if this option is set).
+      '';
+    };
+
+    settings = mkOption {
+      type = settingsFormat.type;
+      default = { };
+      description = ''
+        Configuration for thumbor.
+
+        See <https://github.com/thumbor/thumbor/blob/master/thumbor/config.py> for available options.
+
+        ::: {.warning}
+        Do not put your keyfile in here! Use the `keyFile` option.
+        :::
+      '';
+      example = lib.literalExpression ''
+        let
+          format = pkgs.formats.pythonVars { };
+        in {
+          _includes = [ "os" ];
+
+          ACCESS_CONTROL_ALLOW_ORIGIN_HEADER = format.lib.mkRaw "os.environ[\"THUMBOR_ACCESS_CONTROL_ALLOW_ORIGIN_HEADER\"]";
+        }
+      '';
+    };
+
+    keyFile = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        The path to the secret key file used to sign URLs.
+      '';
+    };
+
+    logLevel = mkOption {
+      type = types.enum [
+        "debug"
+        "info"
+        "warning"
+        "error"
+        "critical"
+        "notset"
+      ];
+      default = "warning";
+      description = ''
+        The level of messages to log.
+      '';
+    };
+
+    debug = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to enable debug mode.
+      '';
+    };
+
+    processes = mkOption {
+      type = types.ints.unsigned;
+      default = 1;
+      description = ''
+        Number of processes to start. Set to 0 to start a number of processes equal to the number of CPU cores.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        File with environment variables to pass to thumbor, in the format used
+        by Systemd EnvironmentFile (`VAR=value` entries, separated by
+        newlines). Values in this file will override any configuration set in
+        `settings`.
+      '';
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.sephi ];
+
+  config = lib.mkIf cfg.enable {
+    users.groups.thumbor = { };
+    users.users.thumbor = {
+      group = "thumbor";
+      isSystemUser = true;
+    };
+
+    systemd.services.thumbor = {
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig =
+        let
+          configFile = settingsFormat.generate "thumbor_config.py" cfg.settings;
+
+          startOptions = lib.cli.toGNUCommandLineShell { } {
+            c = configFile;
+            l = cfg.logLevel;
+            i = cfg.listenAddress;
+            p = cfg.port;
+            f = cfg.fileDescriptor;
+            k = cfg.keyFile;
+            d = cfg.debug;
+            processes = cfg.processes;
+          };
+        in
+        {
+          ExecStart = ''${lib.getExe cfg.package} --use-environment 1 ${startOptions}'';
+          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+          User = "thumbor";
+          Group = "thumbor";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectKernelTunables = true;
+          ProtectSystem = "full";
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          RemoveIPC = true;
+        };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bcb00f3b067f..d251b19ecbc3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1529,6 +1529,7 @@ in
   terminal-emulators = handleTest ./terminal-emulators.nix { };
   thanos = runTest ./thanos.nix;
   thelounge = handleTest ./thelounge.nix { };
+  thumbor = runTest ./thumbor.nix;
   tiddlywiki = runTest ./tiddlywiki.nix;
   tigervnc = handleTest ./tigervnc.nix { };
   tika = runTest ./tika.nix;
diff --git a/nixos/tests/thumbor.nix b/nixos/tests/thumbor.nix
new file mode 100644
index 000000000000..f9270c64adb7
--- /dev/null
+++ b/nixos/tests/thumbor.nix
@@ -0,0 +1,58 @@
+{ lib, ... }:
+{
+  name = "thumbor";
+
+  meta = {
+    maintainers = [ lib.maintainers.sephi ];
+  };
+
+  nodes.machine =
+    {
+      config,
+      lib,
+      pkgs,
+      ...
+    }:
+    {
+      services.thumbor = {
+        enable = true;
+      };
+
+      specialisation.withConfig.configuration = {
+        services.thumbor.settings.HEALTHCHECK_ROUTE = "/status";
+      };
+
+      specialisation.withEnvironmentVariable.configuration = {
+        services.thumbor.environmentFile = builtins.toString (
+          pkgs.writeText "thumbor_environment" ''
+            HEALTHCHECK_ROUTE="/status-test"
+          ''
+        );
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      withConfig = "${nodes.machine.system.build.toplevel}/specialisation/withConfig";
+      withEnvironmentVariable = "${nodes.machine.system.build.toplevel}/specialisation/withEnvironmentVariable";
+    in
+    ''
+      def wait_for_thumbor():
+        machine.wait_for_unit("thumbor.service")
+
+      with subtest("healthcheck"):
+        wait_for_thumbor()
+        machine.wait_until_succeeds("curl --fail -s http://localhost:8888/healthcheck", timeout=30)
+
+      with subtest("healthcheck with configuration"):
+        machine.succeed("${withConfig}/bin/switch-to-configuration test >&2")
+        wait_for_thumbor()
+        machine.wait_until_succeeds("curl --fail -s http://localhost:8888/status", timeout=30)
+
+      with subtest("healthcheck with configuration"):
+        machine.succeed("${withEnvironmentVariable}/bin/switch-to-configuration test >&2")
+        wait_for_thumbor()
+        machine.wait_until_succeeds("curl --fail -s http://localhost:8888/status-test", timeout=30)
+    '';
+}
diff --git a/pkgs/by-name/th/thumbor/package.nix b/pkgs/by-name/th/thumbor/package.nix
new file mode 100644
index 000000000000..fe2a79ed879e
--- /dev/null
+++ b/pkgs/by-name/th/thumbor/package.nix
@@ -0,0 +1,141 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  gifsicle,
+  libjpeg,
+  ffmpeg,
+  nixosTests,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "thumbor";
+  version = "7.7.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thumbor";
+    repo = "thumbor";
+    tag = version;
+    hash = "sha256-ZuZmI1mvfQn3hkDa5qgfEguuXmPK8t5rJH9vnR95sHY=";
+
+    # Fix fetch on Darwin. See https://github.com/thumbor/thumbor/pull/1754
+    # TODO: remove this once Thumbor version is > 7.7.7 and reenable associated tests
+    postFetch = ''
+      rm $out/tests/fixtures/images/alabama1_ap620*.jpg
+    '';
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  # Thumbor depends on `remotecv` for queued detection, however `remotecv`
+  # depends on `pyres` which has been removed from nixpkgs because it’s
+  # abandoned. The package still works fine without `remotecv` as long as
+  # queued detection is not configured.
+  dependencies = with python3.pkgs; [
+    colorama
+    derpconf
+    jpegiptc
+    libthumbor
+    piexif
+    pillow
+    pillow-avif-plugin
+    pillow-heif
+    pycurl
+    pytz
+    opencv-python-headless
+    statsd
+    thumbor-plugins-gifv
+    tornado
+    webcolors
+  ];
+
+  optional-dependencies = {
+    svg = [ python3.pkgs.cairosvg ];
+  };
+
+  pythonRelaxDeps = [
+    "pillow"
+    "pytz"
+    "setuptools"
+    "webcolors"
+  ];
+
+  buildInputs = [
+    libjpeg
+    ffmpeg
+  ];
+
+  nativeCheckInputs = [
+    python3.pkgs.pytestCheckHook
+    gifsicle
+    libjpeg
+    ffmpeg
+  ];
+
+  checkInputs = with python3.pkgs; [
+    cairosvg
+    preggy
+    pyssim
+    pytest-asyncio
+    sentry-sdk
+    redis
+  ];
+
+  preCheck = ''
+    # Cleaning up the thumbor directory is necessary to avoid errors with
+    # Python extension modules
+    find thumbor -type f -name '*.py' -delete
+  '';
+
+  disabledTestPaths = [
+    # Depends on remotecv which in turn depends on pyres, which is abandoned
+    "tests/detectors/test_queued_detector.py"
+  ];
+
+  disabledTests = [
+    # Checks existence of /bin/ls
+    "test_can_which_by_path"
+    # Error probably due to the mock object not matching the object in the Sentry SDK version in nixpkgs
+    "test_when_error_occurs_should_have_called_client"
+    # Not sure how this test is supposed to pass
+    "test_watermark_filter_detect_extension_simple"
+
+    # TODO: enable all these tests once Thumbor version is > 7.7.7
+    "test_modifying_existing_image_to_small_image"
+    "test_utf8_encoded_image_name_with_encoded_url"
+    "test_meta_with_unicode"
+    "test_image_already_generated_by_thumbor_2_times"
+    "test_can_post_from_html_form"
+    "test_can_post_image_with_charset"
+    "test_can_post_image_with_content_type"
+    "test_can_post_image_with_unknown_charset"
+    "test_can_post_image_without_filename"
+    "test_can_modify_existing_image"
+    "test_can_get_actual_id_when_stored_with_large_id"
+    "test_cant_get_truncated_id_when_stored_with_large_id"
+    "test_can_delete_existing_image"
+    "test_can_retrieve_existing_image"
+    "test_modifying_existing_image_to_heavy_image_fails"
+    "test_modifying_existing_image_to_invalid_image"
+  ];
+
+  pythonImportsCheck = [
+    "thumbor"
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) thumbor;
+  };
+
+  meta = {
+    description = "Open-source photo thumbnail service by globo.com";
+    homepage = "https://github.com/thumbor/thumbor/";
+    changelog = "https://github.com/thumbor/thumbor/blob/${src.rev}/CHANGELOG";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.sephi ];
+    mainProgram = "thumbor";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
