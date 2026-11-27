From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: 0-unstable-2026-11-17 -> 0-unstable-2026-11-24
Date: Fri, 27 Nov 2026 15:47:29 +0000
Message-ID: <594236.patch.db124aa49379@nixpkgs.nixlore.dev>
In-Reply-To: <594236@nixpkgs.nixlore.dev>
References: <594236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594236/commits/db124aa49379946b098064e2d8b9b27db1c0f563
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/hydra/compare/c7eee7d7635df188c4e6640b38036ce127457109...e181b587af32365897c215c443b0389657bfdc23

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 158386cb3f6b9f92775ce835e33fc7d25c880694)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../continuous-integration/hydra/builder.nix  |   6 +-
 .../continuous-integration/hydra/default.nix  |  95 +++++++--
 pkgs/by-name/hy/hydra-ad-hoc/package.nix      |   2 +-
 pkgs/by-name/hy/hydra-builder/package.nix     |   2 +-
 pkgs/by-name/hy/hydra-evaluator/package.nix   |   2 +-
 .../by-name/hy/hydra-queue-runner/package.nix |   2 +-
 pkgs/by-name/hy/hydra-ws/package.nix          |   2 +-
 pkgs/by-name/hy/hydra/package.nix             | 142 +++++++------
 pkgs/by-name/hy/hydra/programs.nix            | 200 ++++++++++++++++++
 10 files changed, 371 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/hy/hydra/programs.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 262419e87126..38d756c20f7d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -606,6 +606,8 @@
   - The queue runner, evaluator and the new `hydra-ws` log streaming service are configured via `services.hydra.queueRunner.settings`, [services.hydra.evaluatorSettings](#opt-services.hydra.evaluatorSettings) and `services.hydra.ws.settings` respectively, instead of `hydra.conf`.
   - The experimental `hydra-ad-hoc` service, which presents Hydra as a Nix daemon so that clients can submit builds directly, can be enabled with [services.hydra.adHoc.enable](#opt-services.hydra.adHoc.enable).
   - The queue runner, the builder and `hydra-ad-hoc` can export OpenTelemetry traces, see [services.hydra.queueRunner.otel.enable](#opt-services.hydra.queueRunner.otel.enable), [services.hydra-builder.otel.enable](#opt-services.hydra-builder.otel.enable) and [services.hydra.adHoc.otel.enable](#opt-services.hydra.adHoc.otel.enable).
+  - Jobsets are now evaluated by the Rust evaluator itself. `evaluator_workers`, `evaluator_max_memory_size`, `allow_import_from_derivation` and `eval_substituter` must be moved from `hydra.conf` to [services.hydra.evaluatorSettings](#opt-services.hydra.evaluatorSettings).
+  - Hydra no longer looks up the programs it runs on `PATH`. Commands run by the `RunCommand` plugin and external plugins only find the packages listed in [services.hydra.pluginPath](#opt-services.hydra.pluginPath) on their `PATH`.
   - [services.hydra.tracker](#opt-services.hydra.tracker) is now written to `hydra.conf`. It previously had no effect, since Hydra stopped reading `HYDRA_TRACKER` in 2022.
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
diff --git a/nixos/modules/services/continuous-integration/hydra/builder.nix b/nixos/modules/services/continuous-integration/hydra/builder.nix
index 3c146603117c..98e285360b21 100644
--- a/nixos/modules/services/continuous-integration/hydra/builder.nix
+++ b/nixos/modules/services/continuous-integration/hydra/builder.nix
@@ -207,6 +207,8 @@ in
 
   config = lib.mkIf cfg.enable {
     systemd.services.hydra-builder = {
+      # Hydra names every program it runs by its own variable, never by `PATH`.
+      enableDefaultPath = false;
       description = "Hydra build agent";
       requires = [ "nix-daemon.socket" ];
       after = [ "network.target" ];
@@ -218,11 +220,11 @@ in
         RUST_BACKTRACE = "1";
         # nix-store wants $HOME for its cache dir.
         HOME = "/run/hydra-builder";
+        # Hydra finds the programs it runs through these variables, not `PATH`.
+        HYDRA_PROGRAM_NIX = lib.getExe' config.nix.package "nix";
       }
       // otel.otelEnv cfg.otel;
 
-      path = [ config.nix.package ];
-
       serviceConfig = {
         Type = "notify";
         Restart = "always";
diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 556fc548b0ec..82486acfb760 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -36,6 +36,8 @@ let
   env = {
     NIX_REMOTE = "daemon";
     PGPASSFILE = "${baseDir}/pgpass";
+    # Only run when no transport is configured, e.g. through `smtpHost`.
+    HYDRA_PROGRAM_SENDMAIL = cfg.sendmail;
   }
   // lib.optionalAttrs (cfg.smtpHost != null) {
     EMAIL_SENDER_TRANSPORT = "SMTP";
@@ -57,6 +59,13 @@ let
 
   haveLocalDB = cfg.dbUrl == localDbUrl;
 
+  # Which programs each of Hydra's programs runs, with the Nix this machine uses.
+  hydraPrograms = cfg.package.hydraPrograms.override { nix = config.nix.package; };
+  evaluatorPrograms = hydraPrograms.programs.hydra-evaluator;
+
+  # What plugins from outside Hydra, and the commands `RunCommand` runs, find on `PATH`.
+  pluginPath = lib.makeBinPath cfg.pluginPath;
+
   hydra-package =
     let
       makeWrapperArgs = lib.concatStringsSep " " (
@@ -146,6 +155,16 @@ in
               default = 4;
               description = "How many jobsets to evaluate at once.";
             };
+
+            roots_dir = lib.mkOption {
+              type = lib.types.path;
+              default = cfg.gcRootsDir;
+              defaultText = lib.literalExpression "config.services.hydra.gcRootsDir";
+              description = ''
+                Where to root the evaluated derivations.
+                It must be the directory `hydra-update-gc-roots` tidies.
+              '';
+            };
           };
         };
       };
@@ -367,6 +386,28 @@ in
         '';
       };
 
+      sendmail = lib.mkOption {
+        type = lib.types.str;
+        default = "${config.security.wrapperDir}/sendmail";
+        defaultText = lib.literalExpression ''"''${config.security.wrapperDir}/sendmail"'';
+        description = ''
+          The `sendmail` program to send email with, when no
+          {option}`services.hydra.smtpHost` is set. The default is the
+          setuid wrapper that mail servers such as Postfix install.
+        '';
+      };
+
+      pluginPath = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [ ];
+        example = lib.literalExpression "[ pkgs.curl ]";
+        description = ''
+          Packages whose programs are on the `PATH` of the plugins from outside
+          Hydra and of the commands run by the `RunCommand` plugin, in the
+          evaluator and `hydra-notify`.
+        '';
+      };
+
       tracker = lib.mkOption {
         type = lib.types.str;
         default = "";
@@ -603,6 +644,16 @@ in
                 description = "Paths of the accepted authentication tokens.";
               };
 
+              uploadLocalOutputs = lib.mkOption {
+                type = lib.types.bool;
+                default = true;
+                description = ''
+                  Whether an output that the remote store lacks but the queue runner's local store holds
+                  is uploaded from the local store instead of built. If disabled, it will force a rebuild
+                  on the remote store instead of uploading from the local store.
+                '';
+              };
+
               enableFodChecker = lib.mkOption {
                 type = lib.types.bool;
                 default = false;
@@ -956,14 +1007,11 @@ in
     };
 
     systemd.services.hydra-server = {
+      # Hydra names every program it runs by its own variable, never by `PATH`.
+      enableDefaultPath = false;
       wantedBy = [ "multi-user.target" ];
       requires = [ "hydra-init.service" ];
       after = [ "hydra-init.service" ];
-      path = [
-        # these are used to serve logs if they are compressed with zstd or bzip2
-        pkgs.zstd
-        pkgs.bzip2
-      ];
       environment = serverEnv // {
         HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-server";
       };
@@ -981,6 +1029,8 @@ in
     };
 
     systemd.services.hydra-queue-runner = {
+      # Hydra names every program it runs by its own variable, never by `PATH`.
+      enableDefaultPath = false;
       description = "Hydra queue runner";
       wantedBy = [ "multi-user.target" ];
       requires = [
@@ -1000,6 +1050,8 @@ in
         RUST_BACKTRACE = "1";
         # nix-store wants $HOME for its cache dir.
         HOME = "/run/hydra-queue-runner";
+        # Hydra finds the programs it runs through these variables, not `PATH`.
+        HYDRA_PROGRAM_NIX = lib.getExe' config.nix.package "nix";
       }
       // lib.optionalAttrs (queueRunnerCfg.awsCredentialsFile != null) {
         AWS_SHARED_CREDENTIALS_FILE = queueRunnerCfg.awsCredentialsFile;
@@ -1110,6 +1162,8 @@ in
     );
 
     systemd.services.hydra-ws = lib.mkIf cfg.ws.enable {
+      # Hydra names every program it runs by its own variable, never by `PATH`.
+      enableDefaultPath = false;
       description = "Hydra WebSocket server";
       wantedBy = [ "multi-user.target" ];
       requires = [ "hydra-ws.socket" ];
@@ -1188,6 +1242,8 @@ in
     };
 
     systemd.services.hydra-ad-hoc = lib.mkIf cfg.adHoc.enable {
+      # Hydra names every program it runs by its own variable, never by `PATH`.
+      enableDefaultPath = false;
       description = "Hydra ad hoc build daemon";
       wantedBy = [ "multi-user.target" ];
       requires = [
@@ -1286,6 +1342,8 @@ in
     };
 
     systemd.services.hydra-evaluator = {
+      # Hydra names every program it runs by its own variable, never by `PATH`.
+      enableDefaultPath = false;
       wantedBy = [ "multi-user.target" ];
       requires = [ "hydra-init.service" ];
       wants = [ "network-online.target" ];
@@ -1294,17 +1352,20 @@ in
         "network.target"
         "network-online.target"
       ];
-      path = [
-        pkgs.hostname-debian
-        pkgs.jq
-        hydra-package # hydra-eval-jobset
-      ];
+      # `git` and `ssh` for Nix's git fetcher, `hostname` for `Sys::Hostname::Long`.
+      path = evaluatorPrograms.path ++ [ pkgs.hostname-debian ];
       # Not `hydra.conf`: only the Perl the evaluator runs reads it, and that
       # starts afresh for each evaluation.
       restartTriggers = [ config.environment.etc."hydra/evaluator.toml".source ];
-      environment = env // {
-        HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-evaluator";
-      };
+      environment =
+        env
+        // hydraPrograms.envFor {
+          localPath = name: "${hydra-package}/bin/${name}";
+        } evaluatorPrograms
+        // {
+          HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-evaluator";
+          HYDRA_PLUGIN_PATH = pluginPath;
+        };
       serviceConfig = {
         ExecStart = lib.escapeShellArgs [
           "@${lib.getExe cfg.evaluatorPackage}"
@@ -1329,6 +1390,8 @@ in
       toml.generate "evaluator.toml" cfg.evaluatorSettings;
 
     systemd.services.hydra-update-gc-roots = {
+      # Hydra names every program it runs by its own variable, never by `PATH`.
+      enableDefaultPath = false;
       requires = [ "hydra-init.service" ];
       after = [ "hydra-init.service" ];
       environment = env // {
@@ -1343,6 +1406,8 @@ in
     };
 
     systemd.services.hydra-send-stats = {
+      # Hydra names every program it runs by its own variable, never by `PATH`.
+      enableDefaultPath = false;
       wantedBy = [ "multi-user.target" ];
       after = [ "hydra-init.service" ];
       environment = env // {
@@ -1356,14 +1421,16 @@ in
     };
 
     systemd.services.hydra-notify = {
+      # Hydra names every program it runs by its own variable, never by `PATH`.
+      enableDefaultPath = false;
       wantedBy = [ "multi-user.target" ];
       requires = [ "hydra-init.service" ];
       after = [ "hydra-init.service" ];
       restartTriggers = [ hydraConf ];
-      path = [ pkgs.zstd ];
       environment = env // {
         PGPASSFILE = "${baseDir}/pgpass-queue-runner";
         HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-notify";
+        HYDRA_PLUGIN_PATH = pluginPath;
       };
       serviceConfig = {
         ExecStart = "@${hydra-package}/bin/hydra-notify hydra-notify";
diff --git a/pkgs/by-name/hy/hydra-ad-hoc/package.nix b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
index 5e172c536ef6..c607b00ba870 100644
--- a/pkgs/by-name/hy/hydra-ad-hoc/package.nix
+++ b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
+  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-builder/package.nix b/pkgs/by-name/hy/hydra-builder/package.nix
index b684e2de31af..7efd9f4e98be 100644
--- a/pkgs/by-name/hy/hydra-builder/package.nix
+++ b/pkgs/by-name/hy/hydra-builder/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
+  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-evaluator/package.nix b/pkgs/by-name/hy/hydra-evaluator/package.nix
index 107620bd07ae..3bca52ed3545 100644
--- a/pkgs/by-name/hy/hydra-evaluator/package.nix
+++ b/pkgs/by-name/hy/hydra-evaluator/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
+  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-queue-runner/package.nix b/pkgs/by-name/hy/hydra-queue-runner/package.nix
index 29a828f64f4e..79739fdbdf4a 100644
--- a/pkgs/by-name/hy/hydra-queue-runner/package.nix
+++ b/pkgs/by-name/hy/hydra-queue-runner/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
+  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra-ws/package.nix b/pkgs/by-name/hy/hydra-ws/package.nix
index d0c32ea871c9..1b8694b2468a 100644
--- a/pkgs/by-name/hy/hydra-ws/package.nix
+++ b/pkgs/by-name/hy/hydra-ws/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (hydra) version src;
   __structuredAttrs = true;
 
-  cargoHash = "sha256-wufDnVZf38d6dPKuAcOEIAQXACsRC/zSZg8kNZEph54=";
+  cargoHash = "sha256-1hBknwIWH2dDgnsbjOPZYwa/IHieYaOmq5J0KKPnNhE=";
 
   cargoBuildFlags = [
     "--package"
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 097e46f15e59..71324c7c64dc 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -17,43 +17,47 @@
   nukeReferences,
   unzip,
 
-  bzip2,
   perl,
-  pixz,
 
-  coreutils,
-  findutils,
-  gnused,
-  gnutar,
-  gzip,
-  openssh,
-  xz,
-
-  breezy,
-  darcs,
   gitMinimal,
-  mercurial,
-  subversion,
-  top-git,
-
-  cdrkit,
-  dpkg,
-  rpm,
 }:
 
 let
   # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
   nixComponents = nixVersions.nixComponents_2_35;
 
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "c7eee7d7635df188c4e6640b38036ce127457109";
-    hash = "sha256-8UBNpDE2Y1//nePVSESxKIX52wsiWKyAsGJxPAcTtxg=";
+    rev = "e181b587af32365897c215c443b0389657bfdc23";
+    hash = "sha256-KlxcjZs0EKhvAggPeTtr2vMj4hQUaTzdJCbL1HR+f6c=";
   };
 
+  # Which programs each of Hydra's programs runs, as `HYDRA_PROGRAM_<NAME>` variables.
+  hydraPrograms = callPackage ./programs.nix {
+    nix = nixComponents.nix-cli;
+    git = gitMinimal;
+  };
+
+  # Every script meson installs, except `hydra-dev-server`.
+  scripts = [
+    "hydra-backfill-ids"
+    "hydra-create-user"
+    "hydra-fetch-input"
+    "hydra-init"
+    "hydra-notify"
+    "hydra-prepare-declarative-jobset"
+    "hydra-s3-backup-collect-garbage"
+    "hydra-send-stats"
+    "hydra-server"
+    "hydra-update-gc-roots"
+    "nix-prefetch-bzr"
+    "nix-prefetch-git"
+    "nix-prefetch-hg"
+  ];
+
   nix-perl = callPackage ./nix-perl.nix {
     inherit src;
     inherit (nixComponents) nix-store;
@@ -173,34 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
     perlDeps
   ];
 
-  hydraPath = lib.makeBinPath (
-    [
-      breezy
-      bzip2
-      coreutils
-      darcs
-      findutils
-      gitMinimal
-      gnused
-      gnutar
-      gzip
-      mercurial
-      nix-eval-jobs
-      nixComponents.nix-cli
-      openssh
-      pixz
-      subversion
-      top-git
-      unzip
-      xz
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      cdrkit
-      dpkg
-      rpm
-    ]
-  );
-
   mesonBuildType = "release";
 
   postPatch = ''
@@ -220,22 +196,62 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $doc/share/doc/hydra $out/nix-support
     cp -r $NIX_BUILD_TOP/manual/. $doc/share/doc/hydra
     echo "doc manual $doc/share/doc/hydra" >> $out/nix-support/hydra-build-products
-
-    for i in $out/bin/*; do
-        read -n 4 chars < $i
-        if [[ $chars =~ ELF ]]; then continue; fi
-        wrapProgram $i \
-            --prefix PERL5LIB ':' "$out/libexec/hydra/lib:${perlPackages.makePerlPath [ perlDeps ]}" \
-            --prefix PATH ':' "$out/bin:$hydraPath" \
-            --set-default HYDRA_RELEASE ${finalAttrs.version} \
-            --set HYDRA_HOME $out/libexec/hydra \
-            --set NIX_RELEASE ${nixComponents.nix-cli.name or "unknown"} \
-            --set NIX_EVAL_JOBS_RELEASE ${nix-eval-jobs.name or "unknown"}
+  ''
+  # Upstream installs the scripts unwrapped in libexec, and finds every program
+  # they run through its own `HYDRA_PROGRAM_<NAME>` variable rather than `PATH`.
+  + ''
+    for script in $out/libexec/hydra/script/*; do
+      if [[ " ${toString scripts} " != *" $(basename "$script") "* ]]; then
+        echo "$script is not wrapped, add it to \`scripts'"
+        exit 1
+      fi
     done
-  '';
+
+    mkdir -p $out/bin
+  ''
+  + lib.concatMapStrings (
+    script:
+    lib.escapeShellArgs (
+      [
+        "makeWrapper"
+        "${placeholder "out"}/libexec/hydra/script/${script}"
+        "${placeholder "out"}/bin/${script}"
+        "--prefix"
+        "PERL5LIB"
+        ":"
+        "${placeholder "out"}/libexec/hydra/lib:${perlPackages.makePerlPath [ perlDeps ]}"
+        "--set-default"
+        "HYDRA_RELEASE"
+        finalAttrs.version
+        "--set"
+        "HYDRA_HOME"
+        "${placeholder "out"}/libexec/hydra"
+        "--set"
+        "NIX_RELEASE"
+        (nixComponents.nix-cli.name or "unknown")
+        "--set"
+        "NIX_EVAL_JOBS_RELEASE"
+        (nix-eval-jobs.name or "unknown")
+      ]
+      ++ lib.concatLists (
+        lib.mapAttrsToList
+          (name: value: [
+            "--set"
+            name
+            value
+          ])
+          (
+            hydraPrograms.envFor {
+              localPath = name: "${placeholder "out"}/bin/${name}";
+            } hydraPrograms.programs.${script}
+          )
+      )
+    )
+    + "\n"
+  ) scripts;
 
   passthru = {
-    inherit nix-perl perlDeps;
+    inherit hydraPrograms nix-perl perlDeps;
     nix = nixComponents.nix-cli;
     tests = { inherit (nixosTests) hydra; };
     updateScript = unstableGitUpdater { };
diff --git a/pkgs/by-name/hy/hydra/programs.nix b/pkgs/by-name/hy/hydra/programs.nix
new file mode 100644
index 000000000000..3f37b69198b5
--- /dev/null
+++ b/pkgs/by-name/hy/hydra/programs.nix
@@ -0,0 +1,200 @@
+# Vendored from upstream's `packaging/programs.nix`; keep in sync when updating.
+# The programs each of Hydra's programs runs, as data.
+#
+# Hydra finds every program it runs through its own `HYDRA_PROGRAM_<NAME>`
+# variable, never on `PATH` (see `Hydra::Helper::Exec` and the
+# `hydra-programs` crate). This says, for each of Hydra's programs, which:
+#
+# - `foreign`: name to the package providing `bin/<name>`.
+# - `local`: Hydra's own programs, by name. Where they are depends on who is
+#   asking -- a wrapper package, a NixOS unit, the source tree -- so `envFor`
+#   is told.
+# - `path`: what a foreign program needs on `PATH` itself, which Hydra can't
+#   tell it where to find.
+# - `env`: other variables, fixed.
+# - `runsPlugins`: whether plugins from outside Hydra run here, so that the
+#   deployment's plugin path, `HYDRA_PLUGIN_PATH`, belongs here too.
+#
+# It is used by the wrappers, the NixOS units, and the test suite, so that
+# they agree.
+{
+  lib,
+  stdenv,
+
+  nix,
+  nix-eval-jobs,
+
+  coreutils,
+  findutils,
+  gnused,
+
+  bzip2,
+  gnutar,
+  gzip,
+  pixz,
+  unzip,
+  xz,
+  zstd,
+  rpm,
+  dpkg,
+  cdrkit,
+
+  git,
+  openssh,
+  top-git,
+  mercurial,
+  subversion,
+  darcs,
+  breezy,
+}:
+
+let
+  programVar = name: "HYDRA_PROGRAM_" + lib.toUpper (lib.replaceStrings [ "-" ] [ "_" ] name);
+
+  nixTools = {
+    inherit nix;
+    nix-store = nix;
+  };
+
+  # For the web app's listings of build products, its log and closure
+  # downloads, and the log compression and backups the plugins do.
+  archiveTools = {
+    inherit
+      bzip2
+      gzip
+      pixz
+      unzip
+      xz
+      zstd
+      ;
+    find = findutils;
+    ls = coreutils;
+    tail = coreutils;
+    tar = gnutar;
+    xargs = findutils;
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    inherit rpm;
+    dpkg-deb = dpkg;
+    isoinfo = cdrkit;
+  };
+
+  # For the input plugins.
+  vcsTools = {
+    inherit darcs git;
+    bzr = breezy;
+    hg = mercurial;
+    nix-prefetch-url = nix;
+    rm = coreutils;
+    sed = gnused;
+    svn = subversion;
+    tg = top-git;
+  };
+
+  # The version control tools exec `ssh` themselves; those that can be told
+  # where it is are.
+  sshEnv = {
+    GIT_SSH = lib.getExe' openssh "ssh";
+    SVN_SSH = lib.getExe' openssh "ssh";
+  };
+
+  # Plugins may run anything Hydra knows of.
+  plugins = {
+    foreign = nixTools // archiveTools // vcsTools;
+    env = sshEnv;
+  };
+
+  # `git` and `hg` for `/api/scmdiff`, and for the commit listings the input
+  # plugins' `getCommits` give. The web app loads the plugins, but otherwise
+  # only asks the input plugins for `supportedInputTypes`, which must not run
+  # anything.
+  webApp = {
+    foreign = nixTools // archiveTools // { inherit (vcsTools) git hg; };
+    env = sshEnv;
+  };
+
+  prefetchTools = {
+    inherit (nixTools) nix-store;
+    nix-hash = nix;
+    mkdir = coreutils;
+    mktemp = coreutils;
+    rm = coreutils;
+  };
+in
+{
+  inherit programVar;
+
+  # The variables an entry calls for, given where Hydra's own programs are:
+  # `localPath name` is the path of the one called `name`.
+  envFor =
+    {
+      localPath ? name: throw "packaging/programs.nix: nowhere given for Hydra's own `${name}`",
+    }:
+    entry:
+    lib.mapAttrs' (name: pkg: lib.nameValuePair (programVar name) (lib.getExe' pkg name)) (
+      entry.foreign or { }
+    )
+    // lib.listToAttrs (
+      map (name: lib.nameValuePair (programVar name) (localPath name)) (entry.local or [ ])
+    )
+    // entry.env or { };
+
+  programs = {
+    # Perl, which the wrappers wrap.
+    hydra-backfill-ids = webApp;
+    hydra-create-user = webApp;
+    hydra-init = webApp;
+    hydra-s3-backup-collect-garbage = webApp;
+    hydra-send-stats = webApp;
+    hydra-server = webApp;
+    hydra-update-gc-roots = webApp;
+
+    hydra-notify = plugins // {
+      runsPlugins = true;
+    };
+    # Fetching inputs also runs the `nix-prefetch-*` scripts.
+    hydra-fetch-input = plugins // {
+      local = [
+        "nix-prefetch-bzr"
+        "nix-prefetch-git"
+        "nix-prefetch-hg"
+      ];
+    };
+    hydra-prepare-declarative-jobset = plugins;
+
+    nix-prefetch-git.foreign = prefetchTools // {
+      inherit (vcsTools) git sed tg;
+      find = findutils;
+      tr = coreutils;
+      xargs = findutils;
+    };
+    nix-prefetch-hg.foreign = prefetchTools // {
+      inherit (vcsTools) hg;
+    };
+    nix-prefetch-bzr.foreign = prefetchTools // {
+      inherit (vcsTools) bzr sed;
+    };
+
+    # Rust, which the NixOS units configure directly.
+    hydra-evaluator = {
+      local = [
+        "hydra-fetch-input"
+        "hydra-prepare-declarative-jobset"
+      ];
+      foreign = nixTools // {
+        inherit nix-eval-jobs;
+      };
+      # Nix's git fetcher execs `git` from `PATH`, which needs `ssh` for
+      # ssh:// remotes.
+      path = [
+        git
+        openssh
+      ];
+      runsPlugins = true;
+    };
+    hydra-queue-runner.foreign = { inherit (nixTools) nix; };
+    hydra-builder.foreign = { inherit (nixTools) nix; };
+    hydra-ad-hoc = { };
+    hydra-ws = { };
+  };
+}
