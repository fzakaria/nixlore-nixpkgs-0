From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/gitlab: move into seperate directory
Date: Fri, 31 Jul 2026 15:28:09 +0000
Message-ID: <547800.patch.6bb50fe1a499@nixpkgs.nixlore.dev>
In-Reply-To: <547800@nixpkgs.nixlore.dev>
References: <547800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547800/commits/6bb50fe1a4998e9e5638f8642b98d41aaf0b8daa
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 922b7f2537b48708b1d2012a047c391f9532524a)
---
 nixos/modules/module-list.nix                 |    2 +-
 nixos/modules/services/misc/gitlab.md         |  234 --
 nixos/modules/services/misc/gitlab.nix        | 1915 -----------------
 nixos/modules/services/misc/gitlab/default.md |  234 ++
 .../modules/services/misc/gitlab/default.nix  | 1915 +++++++++++++++++
 5 files changed, 2150 insertions(+), 2150 deletions(-)
 delete mode 100644 nixos/modules/services/misc/gitlab.md
 delete mode 100644 nixos/modules/services/misc/gitlab.nix
 create mode 100644 nixos/modules/services/misc/gitlab/default.md
 create mode 100644 nixos/modules/services/misc/gitlab/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 05183e91e7b5..734a25de6539 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -873,7 +873,7 @@
   ./services/misc/gammu-smsd.nix
   ./services/misc/geoipupdate.nix
   ./services/misc/gitea.nix
-  ./services/misc/gitlab.nix
+  ./services/misc/gitlab/default.nix
   ./services/misc/gitolite.nix
   ./services/misc/gitweb.nix
   ./services/misc/gollum.nix
diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
deleted file mode 100644
index f37feb9df6fe..000000000000
--- a/nixos/modules/services/misc/gitlab.md
+++ /dev/null
@@ -1,234 +0,0 @@
-# GitLab {#module-services-gitlab}
-
-GitLab is a feature-rich git hosting service.
-
-## Prerequisites {#module-services-gitlab-prerequisites}
-
-The `gitlab` service exposes only an Unix socket at
-`/run/gitlab/gitlab-workhorse.socket`. You need to
-configure a webserver to proxy HTTP requests to the socket.
-
-For instance, the following configuration could be used to use nginx as
-frontend proxy:
-
-```nix
-{
-  services.nginx = {
-    enable = true;
-    recommendedGzipSettings = true;
-    recommendedOptimisation = true;
-    recommendedProxySettings = true;
-    recommendedTlsSettings = true;
-    virtualHosts."git.example.com" = {
-      enableACME = true;
-      forceSSL = true;
-      locations."/" = {
-        proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
-        proxyWebsockets = true;
-      };
-    };
-  };
-}
-```
-
-## Configuring {#module-services-gitlab-configuring}
-
-GitLab depends on both PostgreSQL and Redis and will automatically enable
-both services. In the case of PostgreSQL, a database and a role will be
-created.
-
-The default state dir is `/var/gitlab/state`. This is where
-all data like the repositories and uploads will be stored.
-
-A basic configuration with some custom settings could look like this:
-
-```nix
-{
-  services.gitlab = {
-    enable = true;
-    databasePasswordFile = "/var/keys/gitlab/db_password";
-    initialRootPasswordFile = "/var/keys/gitlab/root_password";
-    https = true;
-    host = "git.example.com";
-    port = 443;
-    user = "git";
-    group = "git";
-    smtp = {
-      enable = true;
-      address = "localhost";
-      port = 25;
-    };
-    secrets = {
-      dbFile = "/var/keys/gitlab/db";
-      secretFile = "/var/keys/gitlab/secret";
-      otpFile = "/var/keys/gitlab/otp";
-      jwsFile = "/var/keys/gitlab/jws";
-    };
-    extraConfig = {
-      gitlab = {
-        email_from = "gitlab-no-reply@example.com";
-        email_display_name = "Example GitLab";
-        email_reply_to = "gitlab-no-reply@example.com";
-        default_projects_features = {
-          builds = false;
-        };
-      };
-    };
-  };
-}
-```
-
-If you're setting up a new GitLab instance, generate new
-secrets. You for instance use
-`tr -dc A-Za-z0-9 < /dev/urandom | head -c 128 > /var/keys/gitlab/db` to
-generate a new db secret. Make sure the files can be read by, and
-only by, the user specified by
-[services.gitlab.user](#opt-services.gitlab.user). GitLab
-encrypts sensitive data stored in the database. If you're restoring
-an existing GitLab instance, you must specify the secrets secret
-from `config/secrets.yml` located in your GitLab
-state folder.
-
-When `incoming_mail.enabled` is set to `true`
-in [extraConfig](#opt-services.gitlab.extraConfig) an additional
-service called `gitlab-mailroom` is enabled for fetching incoming mail.
-
-Refer to [](#ch-options) for all available configuration
-options for the [services.gitlab](#opt-services.gitlab.enable) module.
-
-## Maintenance {#module-services-gitlab-maintenance}
-
-### Backups {#module-services-gitlab-maintenance-backups}
-
-Backups can be configured with the options in
-[services.gitlab.backup](#opt-services.gitlab.backup.keepTime). Use
-the [services.gitlab.backup.startAt](#opt-services.gitlab.backup.startAt)
-option to configure regular backups.
-
-To run a manual backup, start the `gitlab-backup` service:
-
-```ShellSession
-$ systemctl start gitlab-backup.service
-```
-
-### Rake tasks {#module-services-gitlab-maintenance-rake}
-
-You can run GitLab's rake tasks with `gitlab-rake`
-which will be available on the system when GitLab is enabled. You
-will have to run the command as the user that you configured to run
-GitLab with.
-
-A list of all available rake tasks can be obtained by running:
-
-```ShellSession
-$ sudo -u git -H gitlab-rake -T
-```
-
-## Runner {#module-services-gitlab-runner}
-
-GitLab Runner is a CI runner which is an executable which you can host yourself.
-A Gitlab pipeline runs operations over a Gitlab Runner. These can include
-building an executable, running a test suite, pushing a docker image, etc. The
-Gitlab Runner receives jobs from Gitlab which it then dispatches to the
-configured executors
-([`docker` (`podman`), or `shell` or `kubernetes`](https://docs.gitlab.com/runner/executors)).
-
-The
-[services.gitlab-runner.services](https://search.nixos.org/options?query=services.gitlab-runner.services)
-documents a number of typical setups to configure multiple runners with
-different executors.
-
-The [below example](#ex-gitlab-runner-podman) gives a **more elaborate** example how to
-configure a Gitlab Runner with caching and reasonably good security practices.
-
-::: {#ex-gitlab-runner-podman .example}
-
-## Gitlab Runner with `podman` and Nix Store Caching
-
-The [VM tested `podman-runner`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gitlab/runner/podman-runner/default.nix)
-(a NixOS module for reuse) configures an advanced Gitlab runner with the following features:
-
-- The executor is `podman` which gives you better additional safety than
-  `docker`. That means every job is run in a `podman` container.
-
-- The following container **images** are built with Nix:
-
-  **Container Images for Gitlab Jobs**:
-  - `local/alpine`: An image based on Alpine with a Nix installation
-    (attribute `jobImages.alpine`).
-  - `local/ubuntu`: An image based on Ubuntu with a Nix installation
-    (attribute `jobImages.ubuntu`).
-  - `local/nix`: An image based on Nix which only comes with `nix`
-    installed (attribute `jobImages.nix`).
-
-  **Images for VM Setup**:
-  - `local/nix-daemon-image`: An image with a Nix daemon which is
-    used to share the `/nix/store` across jobs (variable `nixDaemonImage`) setup with some essentials derivations `bootstrapPkgs`.
-  - `local/podman-daemon-image`: An image with `podman` running as a daemon which is
-    used to run `podman` inside the above job containers images
-    (variable `podmanDaemonImage`).
-
-- Every job container runs in a `podman` container instance based by default on
-  `jobImage.ubuntu`. A pipeline job can override this with `image: local/alpine`.
-  - Each job container will have the `/nix/store` mounted from the container
-    `nix-daemon-container` (see registration flags
-    `--docker-volumes-from "nix-daemon-container:ro"`).
-
-    The `nix-daemon-container` is a single container instance of a
-    `nixDaemonImage`. This enables caching of `/nix/store` paths across all jobs
-    in **all** runners. This makes **the host VM's `/nix/store` independent of the
-    Nix store used in the jobs**, which is good.
-
-    ::: {.note}
-    **Security:** If you don't want this you need multiple `nixDaemonImage`
-    containers for each registered runner (`gitlab-runner.services.<name>`).
-    :::
-
-  - Each job container will have the `/run/podman/podman.sock` socket mounted from the
-    `podman-daemon-container`.
-
-    The `podman-daemon-container` is a single container of a `podmanDaemonImage` which runs
-    `podman` as a daemon. Job containers can use this daemon to spawn nested containers as well (podman-in-podman).
-    **Keep in mind that `bind` mounts are local to the `podman-daemon-container`**
-    and can be be worked around with a `podman volume create <vol>` and manual copy-to/copy-from this volume `<vol>`.
-
-    If you only need to build containers you don't need this feature (`podman-daemon-container`), see below point.
-
-    Container configuration files (`auxRootFiles`) are copied to all containers to
-    ensure `podman` works consistently inside the job containers.
-
-  - The job containers do **not** mount the `podman` socket from the host (NixOS
-    VM) mounted for security reasons.
-
-    ::: {.note}
-    Building container images with `buildah` (stripped
-    `podman` for building images) inside a job which runs `jobImage.alpine`
-    is still possible.
-    :::
-
-  - **Cleanup Disk Space**:
-
-    With this setup its really easy to clean the `nix-daemon-container`
-    (e.g. if you run out of disk space), then reboot and have the runner in a clean state.
-    You can do the following to effectively clean everything and start with fresh volumes safely:
-
-    ```bash
-    # Stop the Gitlab runner.
-    systemctl stop gitlab-runner.service
-    # Stop `systemd`-managed containers, such that they get not recreated
-    # when deleting below.
-    systemctl stop podman-podman-daemon-container.service \
-                  podman-nix-daemon-container.service \
-                  podman-nix-container.service \
-                  podman-alpine-container.service \
-                  podman-ubuntu-container.service || true
-
-    podman container rm -f --all
-    podman image rm -f --all
-    podman volumes rm -f --all
-
-    reboot
-    # Systemd will restart all containers and create volumes etc.
-    ```
-
-:::
diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
deleted file mode 100644
index 0601454e9b2e..000000000000
--- a/nixos/modules/services/misc/gitlab.nix
+++ /dev/null
@@ -1,1915 +0,0 @@
-{
-  config,
-  lib,
-  options,
-  pkgs,
-  utils,
-  ...
-}:
-
-with lib;
-
-let
-  cfg = config.services.gitlab;
-  opt = options.services.gitlab;
-
-  toml = pkgs.formats.toml { };
-  yaml = pkgs.formats.yaml { };
-
-  git = cfg.packages.gitaly.git;
-
-  postgresqlPackage =
-    if config.services.postgresql.enable then
-      config.services.postgresql.package
-    else
-      pkgs.postgresql_16;
-
-  gitlabSocket = "${cfg.statePath}/tmp/sockets/gitlab.socket";
-  gitalySocket = "${cfg.statePath}/tmp/sockets/gitaly.socket";
-  pathUrlQuote = url: replaceStrings [ "/" ] [ "%2F" ] url;
-
-  gitlabVersionAtLeast = version: lib.versionAtLeast (lib.getVersion cfg.packages.gitlab) version;
-
-  databaseConfig =
-    let
-      val = {
-        adapter = "postgresql";
-        database = cfg.databaseName;
-        host = cfg.databaseHost;
-        username = cfg.databaseUsername;
-        encoding = "utf8";
-        pool = cfg.databasePool;
-      }
-      // cfg.extraDatabaseConfig;
-    in
-    {
-      production =
-        (if (gitlabVersionAtLeast "15.0") then { main = val; } else val)
-        // lib.optionalAttrs (gitlabVersionAtLeast "15.9") {
-          ci = val // {
-            database_tasks = false;
-          };
-        };
-    };
-
-  # We only want to create a database if we're actually going to connect to it.
-  databaseActuallyCreateLocally = cfg.databaseCreateLocally && cfg.databaseHost == "";
-
-  gitalyToml = pkgs.writeText "gitaly.toml" ''
-    socket_path = "${lib.escape [ "\"" ] gitalySocket}"
-    runtime_dir = "/run/gitaly"
-    bin_dir = "${cfg.packages.gitaly}/bin"
-    prometheus_listen_addr = "localhost:9236"
-
-    [git]
-    bin_path = "${git}/bin/git"
-
-    [gitlab-shell]
-    dir = "${cfg.packages.gitlab-shell}"
-
-    [hooks]
-    custom_hooks_dir = "${cfg.statePath}/custom_hooks"
-
-    [gitlab]
-    secret_file = "${cfg.statePath}/gitlab_shell_secret"
-    url = "http+unix://${pathUrlQuote gitlabSocket}"
-
-    [gitlab.http-settings]
-    self_signed_cert = false
-
-    ${concatStringsSep "\n" (
-      attrValues (
-        mapAttrs (k: v: ''
-          [[storage]]
-          name = "${lib.escape [ "\"" ] k}"
-          path = "${lib.escape [ "\"" ] v.path}"
-        '') gitlabConfig.production.repositories.storages
-      )
-    )}
-  '';
-
-  gitlabShellConfig = flip recursiveUpdate cfg.extraShellConfig {
-    user = cfg.user;
-    gitlab_url = "http+unix://${pathUrlQuote gitlabSocket}";
-    http_settings.self_signed_cert = false;
-    repos_path = "${cfg.statePath}/repositories";
-    secret_file = "${cfg.statePath}/gitlab_shell_secret";
-    log_file = "${cfg.statePath}/log/gitlab-shell.log";
-  };
-
-  redisConfig.production.url = cfg.redisUrl;
-
-  cableYml = yaml.generate "cable.yml" {
-    production = {
-      adapter = "redis";
-      url = cfg.redisUrl;
-      channel_prefix = "gitlab_production";
-    };
-  };
-
-  # Redis configuration file
-  resqueYml = pkgs.writeText "resque.yml" (builtins.toJSON redisConfig);
-
-  gitlabConfig = {
-    # These are the default settings from config/gitlab.example.yml
-    production = flip recursiveUpdate cfg.extraConfig {
-      gitlab = {
-        host = cfg.host;
-        port = cfg.port;
-        https = cfg.https;
-        user = cfg.user;
-        email_enabled = true;
-        email_display_name = "GitLab";
-        email_reply_to = "noreply@localhost";
-        default_theme = 2;
-        default_projects_features = {
-          issues = true;
-          merge_requests = true;
-          wiki = true;
-          snippets = true;
-          builds = true;
-          container_registry = true;
-        };
-      };
-      repositories.storages.default.path = "${cfg.statePath}/repositories";
-      repositories.storages.default.gitaly_address = "unix:${gitalySocket}";
-      artifacts.enabled = true;
-      lfs.enabled = true;
-      gravatar.enabled = true;
-      cron_jobs = { };
-      gitlab_ci.builds_path = "${cfg.statePath}/builds";
-      ldap.enabled = false;
-      omniauth.enabled = false;
-      shared.path = "${cfg.statePath}/shared";
-      gitaly.client_path = "${cfg.packages.gitaly}/bin";
-      backup = {
-        gitaly_backup_path = "${cfg.packages.gitaly}/bin/gitaly-backup";
-        path = cfg.backup.path;
-        keep_time = cfg.backup.keepTime;
-      }
-      // (optionalAttrs (cfg.backup.uploadOptions != { }) {
-        upload = cfg.backup.uploadOptions;
-      });
-      gitlab_shell = {
-        path = "${cfg.packages.gitlab-shell}";
-        hooks_path = "${cfg.statePath}/shell/hooks";
-        secret_file = "${cfg.statePath}/gitlab_shell_secret";
-        upload_pack = true;
-        receive_pack = true;
-      };
-      workhorse.secret_file = "${cfg.statePath}/.gitlab_workhorse_secret";
-      gitlab_kas.secret_file = "${cfg.statePath}/.gitlab_kas_secret";
-      git.bin_path = "git";
-      monitoring = {
-        ip_whitelist = [
-          "127.0.0.0/8"
-          "::1/128"
-        ];
-        sidekiq_exporter = {
-          enable = true;
-          address = "localhost";
-          port = 3807;
-        };
-      };
-      registry = lib.optionalAttrs cfg.registry.enable {
-        enabled = true;
-        host = cfg.registry.externalAddress;
-        port = cfg.registry.externalPort;
-        key = cfg.registry.keyFile;
-        api_url = "http://${config.services.dockerRegistry.listenAddress}:${toString config.services.dockerRegistry.port}/";
-        issuer = cfg.registry.issuer;
-      };
-      elasticsearch.indexer_path = "${pkgs.gitlab-elasticsearch-indexer}/bin/gitlab-elasticsearch-indexer";
-      extra = { };
-      uploads.storage_path = cfg.statePath;
-      pages = optionalAttrs cfg.pages.enable {
-        enabled = cfg.pages.enable;
-        port = 8090;
-        host = cfg.pages.settings.pages-domain;
-        secret_file = cfg.pages.settings.api-secret-key;
-      };
-    };
-  };
-
-  gitlabEnv =
-    cfg.packages.gitlab.gitlabEnv
-    // {
-      HOME = "${cfg.statePath}/home";
-      PUMA_PATH = "${cfg.statePath}/";
-      GITLAB_PATH = "${cfg.packages.gitlab}/share/gitlab/";
-      SCHEMA = "${cfg.statePath}/db/structure.sql";
-      GITLAB_UPLOADS_PATH = "${cfg.statePath}/uploads";
-      GITLAB_LOG_PATH = "${cfg.statePath}/log";
-      prometheus_multiproc_dir = "/run/gitlab";
-      RAILS_ENV = "production";
-      MALLOC_ARENA_MAX = "2";
-      # allow to use bundler version from nixpkgs
-      # rather than version listed in Gemfile.lock
-      BUNDLER_VERSION = pkgs.bundler.version;
-    }
-    // cfg.extraEnv;
-
-  runtimeDeps = [
-    git
-  ]
-  ++ (with pkgs; [
-    nodejs
-    gzip
-    gnutar
-    postgresqlPackage
-    coreutils
-    procps
-    findutils # Needed for gitlab:cleanup:orphan_job_artifact_files
-  ]);
-
-  gitlab-rake = pkgs.stdenv.mkDerivation {
-    name = "gitlab-rake";
-    nativeBuildInputs = [ pkgs.makeWrapper ];
-    dontBuild = true;
-    dontUnpack = true;
-    installPhase = ''
-      mkdir -p $out/bin
-      makeWrapper ${cfg.packages.gitlab.rubyEnv}/bin/rake $out/bin/gitlab-rake \
-          ${concatStrings (mapAttrsToList (name: value: "--set ${name} '${value}' ") gitlabEnv)} \
-          --set PATH '${lib.makeBinPath runtimeDeps}:$PATH' \
-          --set RAKEOPT '-f ${cfg.packages.gitlab}/share/gitlab/Rakefile' \
-          --chdir '${cfg.packages.gitlab}/share/gitlab'
-    '';
-  };
-
-  gitlab-rails = pkgs.stdenv.mkDerivation {
-    name = "gitlab-rails";
-    nativeBuildInputs = [ pkgs.makeWrapper ];
-    dontBuild = true;
-    dontUnpack = true;
-    installPhase = ''
-      mkdir -p $out/bin
-      makeWrapper ${cfg.packages.gitlab.rubyEnv}/bin/rails $out/bin/gitlab-rails \
-          ${concatStrings (mapAttrsToList (name: value: "--set ${name} '${value}' ") gitlabEnv)} \
-          --set PATH '${lib.makeBinPath runtimeDeps}:$PATH' \
-          --chdir '${cfg.packages.gitlab}/share/gitlab'
-    '';
-  };
-
-  extraGitlabRb = pkgs.writeText "extra-gitlab.rb" cfg.extraGitlabRb;
-
-  smtpSettings = pkgs.writeText "gitlab-smtp-settings.rb" ''
-    if Rails.env.production?
-      Rails.application.config.action_mailer.delivery_method = :smtp
-
-      ActionMailer::Base.delivery_method = :smtp
-      ActionMailer::Base.smtp_settings = {
-        address: "${cfg.smtp.address}",
-        port: ${toString cfg.smtp.port},
-        ${optionalString (cfg.smtp.username != null) ''user_name: "${cfg.smtp.username}",''}
-        ${optionalString (cfg.smtp.passwordFile != null) ''password: "@smtpPassword@",''}
-        domain: "${cfg.smtp.domain}",
-        ${optionalString (
-          cfg.smtp.authentication != null
-        ) "authentication: :${cfg.smtp.authentication},"}
-        enable_starttls_auto: ${boolToString cfg.smtp.enableStartTLSAuto},
-        tls: ${boolToString cfg.smtp.tls},
-        ca_file: "${config.security.pki.caBundle}",
-        openssl_verify_mode: '${cfg.smtp.opensslVerifyMode}'
-      }
-    end
-  '';
-
-in
-{
-
-  imports = [
-    (mkRenamedOptionModule [ "services" "gitlab" "stateDir" ] [ "services" "gitlab" "statePath" ])
-    (mkRenamedOptionModule [ "services" "gitlab" "backupPath" ] [ "services" "gitlab" "backup" "path" ])
-    (mkRemovedOptionModule [ "services" "gitlab" "satelliteDir" ] "")
-    (mkRemovedOptionModule [
-      "services"
-      "gitlab"
-      "logrotate"
-      "extraConfig"
-    ] "Modify services.logrotate.settings.gitlab directly instead")
-    (mkRemovedOptionModule [
-      "services"
-      "gitlab"
-      "pagesExtraArgs"
-    ] "Use services.gitlab.pages.settings instead")
-  ];
-
-  options = {
-    services.gitlab = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable the gitlab service.
-        '';
-      };
-
-      packages.gitlab = mkPackageOption pkgs "gitlab" {
-        example = "gitlab-ee";
-      };
-
-      packages.gitlab-shell = mkPackageOption pkgs "gitlab-shell" { };
-
-      packages.gitlab-workhorse = mkPackageOption pkgs "gitlab-workhorse" { };
-
-      packages.gitaly = mkPackageOption pkgs "gitaly" { };
-
-      packages.pages = mkPackageOption pkgs "gitlab-pages" { };
-
-      statePath = mkOption {
-        type = types.str;
-        default = "/var/gitlab/state";
-        description = ''
-          GitLab state directory. Configuration, repositories and
-          logs, among other things, are stored here.
-
-          The directory will be created automatically if it doesn't
-          exist already. Its parent directories must be owned by
-          either `root` or the user set in
-          {option}`services.gitlab.user`.
-        '';
-      };
-
-      extraEnv = mkOption {
-        type = types.attrsOf types.str;
-        default = { };
-        description = ''
-          Additional environment variables for the GitLab environment.
-        '';
-      };
-
-      backup.startAt = mkOption {
-        type = with types; either str (listOf str);
-        default = [ ];
-        example = "03:00";
-        description = ''
-          The time(s) to run automatic backup of GitLab
-          state. Specified in systemd's time format; see
-          {manpage}`systemd.time(7)`.
-        '';
-      };
-
-      backup.path = mkOption {
-        type = types.str;
-        default = cfg.statePath + "/backup";
-        defaultText = literalExpression ''config.${opt.statePath} + "/backup"'';
-        description = "GitLab path for backups.";
-      };
-
-      backup.keepTime = mkOption {
-        type = types.int;
-        default = 0;
-        example = 48;
-        apply = x: x * 60 * 60;
-        description = ''
-          How long to keep the backups around, in
-          hours. `0` means “keep forever”.
-        '';
-      };
-
-      backup.skip = mkOption {
-        type =
-          with types;
-          let
-            value = enum [
-              "db"
-              "uploads"
-              "builds"
-              "artifacts"
-              "lfs"
-              "registry"
-              "pages"
-              "repositories"
-              "tar"
-            ];
-          in
-          either value (listOf value);
-        default = [ ];
-        example = [
-          "artifacts"
-          "lfs"
-        ];
-        apply = x: if isString x then x else concatStringsSep "," x;
-        description = ''
-          Directories to exclude from the backup. The example excludes
-          CI artifacts and LFS objects from the backups. The
-          `tar` option skips the creation of a tar
-          file.
-
-          Refer to <https://docs.gitlab.com/ee/raketasks/backup_restore.html#excluding-specific-directories-from-the-backup>
-          for more information.
-        '';
-      };
-
-      backup.uploadOptions = mkOption {
-        type = types.attrs;
-        default = { };
-        example = literalExpression ''
-          {
-            # Fog storage connection settings, see http://fog.io/storage/
-            connection = {
-              provider = "AWS";
-              region = "eu-north-1";
-              aws_access_key_id = "AKIAXXXXXXXXXXXXXXXX";
-              aws_secret_access_key = { _secret = config.deployment.keys.aws_access_key.path; };
-            };
-
-            # The remote 'directory' to store your backups in.
-            # For S3, this would be the bucket name.
-            remote_directory = "my-gitlab-backups";
-
-            # Use multipart uploads when file size reaches 100MB, see
-            # http://docs.aws.amazon.com/AmazonS3/latest/dev/uploadobjusingmpu.html
-            multipart_chunk_size = 104857600;
-
-            # Turns on AWS Server-Side Encryption with Amazon S3-Managed Keys for backups, this is optional
-            encryption = "AES256";
-
-            # Specifies Amazon S3 storage class to use for backups, this is optional
-            storage_class = "STANDARD";
-          };
-        '';
-        description = ''
-          GitLab automatic upload specification. Tells GitLab to
-          upload the backup to a remote location when done.
-
-          Attributes specified here are added under
-          `production -> backup -> upload` in
-          {file}`config/gitlab.yml`.
-        '';
-      };
-
-      databaseHost = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          GitLab database hostname. An empty string means
-          “use local unix socket connection”.
-        '';
-      };
-
-      databasePasswordFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = ''
-          File containing the GitLab database user password.
-
-          This should be a string, not a nix path, since nix paths are
-          copied into the world-readable nix store.
-        '';
-      };
-
-      databaseCreateLocally = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether a database should be automatically created on the
-          local host. Set this to `false` if you plan
-          on provisioning a local database yourself. This has no effect
-          if {option}`services.gitlab.databaseHost` is customized.
-        '';
-      };
-
-      databaseName = mkOption {
-        type = types.str;
-        default = "gitlab";
-        description = "GitLab database name.";
-      };
-
-      databaseUsername = mkOption {
-        type = types.str;
-        default = "gitlab";
-        description = "GitLab database user.";
-      };
-
-      databasePool = mkOption {
-        type = types.int;
-        default = 5;
-        description = "Database connection pool size.";
-      };
-
-      extraDatabaseConfig = mkOption {
-        type = types.attrs;
-        default = { };
-        description = "Extra configuration in config/database.yml.";
-      };
-
-      redisUrl = mkOption {
-        type = types.str;
-        default = "unix:/run/gitlab/redis.sock";
-        example = "redis://localhost:6379/";
-        description = "Redis URL for all GitLab services.";
-      };
-
-      extraGitlabRb = mkOption {
-        type = types.str;
-        default = "";
-        example = ''
-          if Rails.env.production?
-            Rails.application.config.action_mailer.delivery_method = :sendmail
-            ActionMailer::Base.delivery_method = :sendmail
-            ActionMailer::Base.sendmail_settings = {
-              location: "/run/wrappers/bin/sendmail",
-              arguments: "-i -t"
-            }
-          end
-        '';
-        description = ''
-          Extra configuration to be placed in config/extra-gitlab.rb. This can
-          be used to add configuration not otherwise exposed through this module's
-          options.
-        '';
-      };
-
-      host = mkOption {
-        type = types.str;
-        default = config.networking.hostName;
-        defaultText = literalExpression "config.networking.hostName";
-        description = "GitLab host name. Used e.g. for copy-paste URLs.";
-      };
-
-      port = mkOption {
-        type = types.port;
-        default = 8080;
-        description = ''
-          GitLab server port for copy-paste URLs, e.g. 80 or 443 if you're
-          service over https.
-        '';
-      };
-
-      https = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Whether gitlab prints URLs with https as scheme.";
-      };
-
-      user = mkOption {
-        type = types.str;
-        default = "gitlab";
-        description = "User to run gitlab and all related services.";
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "gitlab";
-        description = "Group to run gitlab and all related services.";
-      };
-
-      initialRootEmail = mkOption {
-        type = types.str;
-        default = "admin@local.host";
-        description = ''
-          Initial email address of the root account if this is a new install.
-        '';
-      };
-
-      initialRootPasswordFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = ''
-          File containing the initial password of the root account if
-          this is a new install.
-
-          This should be a string, not a nix path, since nix paths are
-          copied into the world-readable nix store.
-        '';
-      };
-
-      registry = {
-        enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Enable GitLab container registry.";
-        };
-        package = mkOption {
-          type = types.package;
-          default =
-            if versionAtLeast config.system.stateVersion "23.11" then
-              pkgs.gitlab-container-registry
-            else
-              pkgs.distribution;
-          defaultText = literalExpression "pkgs.distribution";
-          description = ''
-            Container registry package to use.
-
-            External container registries such as `pkgs.distribution` are not supported
-            anymore since GitLab 16.0.0.
-          '';
-        };
-        host = mkOption {
-          type = types.str;
-          default = config.services.gitlab.host;
-          defaultText = literalExpression "config.services.gitlab.host";
-          description = "GitLab container registry host name.";
-        };
-        port = mkOption {
-          type = types.port;
-          default = 4567;
-          description = "GitLab container registry port.";
-        };
-        certFile = mkOption {
-          type = types.path;
-          description = "Path to GitLab container registry certificate.";
-        };
-        keyFile = mkOption {
-          type = types.path;
-          description = "Path to GitLab container registry certificate-key.";
-        };
-        defaultForProjects = mkOption {
-          type = types.bool;
-          default = cfg.registry.enable;
-          defaultText = literalExpression "config.${opt.registry.enable}";
-          description = "If GitLab container registry should be enabled by default for projects.";
-        };
-        issuer = mkOption {
-          type = types.str;
-          default = "gitlab-issuer";
-          description = "GitLab container registry issuer.";
-        };
-        serviceName = mkOption {
-          type = types.str;
-          default = "container_registry";
-          description = "GitLab container registry service name.";
-        };
-        externalAddress = mkOption {
-          type = types.str;
-          default = "";
-          description = "External address used to access registry from the internet";
-        };
-        externalPort = mkOption {
-          type = types.port;
-          description = "External port used to access registry from the internet";
-        };
-      };
-
-      smtp = {
-        enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Enable gitlab mail delivery over SMTP.";
-        };
-
-        address = mkOption {
-          type = types.str;
-          default = "localhost";
-          description = "Address of the SMTP server for GitLab.";
-        };
-
-        port = mkOption {
-          type = types.port;
-          default = 25;
-          description = "Port of the SMTP server for GitLab.";
-        };
-
-        username = mkOption {
-          type = with types; nullOr str;
-          default = null;
-          description = "Username of the SMTP server for GitLab.";
-        };
-
-        passwordFile = mkOption {
-          type = types.nullOr types.path;
-          default = null;
-          description = ''
-            File containing the password of the SMTP server for GitLab.
-
-            This should be a string, not a nix path, since nix paths
-            are copied into the world-readable nix store.
-          '';
-        };
-
-        domain = mkOption {
-          type = types.str;
-          default = "localhost";
-          description = "HELO domain to use for outgoing mail.";
-        };
-
-        authentication = mkOption {
-          type = with types; nullOr str;
-          default = null;
-          description = "Authentication type to use, see <http://api.rubyonrails.org/classes/ActionMailer/Base.html>";
-        };
-
-        enableStartTLSAuto = mkOption {
-          type = types.bool;
-          default = true;
-          description = "Whether to try to use StartTLS.";
-        };
-
-        tls = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Whether to use TLS wrapper-mode.";
-        };
-
-        opensslVerifyMode = mkOption {
-          type = types.str;
-          default = "peer";
-          description = "How OpenSSL checks the certificate, see <http://api.rubyonrails.org/classes/ActionMailer/Base.html>";
-        };
-      };
-
-      pages.enable = mkEnableOption "the GitLab Pages service";
-
-      pages.settings = mkOption {
-        example = literalExpression ''
-          {
-            pages-domain = "example.com";
-            auth-client-id = "generated-id-xxxxxxx";
-            auth-client-secret = { _secret = "/var/keys/auth-client-secret"; };
-            auth-redirect-uri = "https://projects.example.com/auth";
-            auth-secret = { _secret = "/var/keys/auth-secret"; };
-            auth-server = "https://gitlab.example.com";
-          }
-        '';
-
-        description = ''
-          Configuration options to set in the GitLab Pages config
-          file.
-
-          Options containing secret data should be set to an attribute
-          set containing the attribute `_secret` - a string pointing
-          to a file containing the value the option should be set
-          to. See the example to get a better picture of this: in the
-          resulting configuration file, the `auth-client-secret` and
-          `auth-secret` keys will be set to the contents of the
-          {file}`/var/keys/auth-client-secret` and
-          {file}`/var/keys/auth-secret` files respectively.
-        '';
-
-        type = types.submodule {
-          freeformType =
-            with types;
-            attrsOf (
-              nullOr (oneOf [
-                str
-                int
-                bool
-                attrs
-              ])
-            );
-
-          options = {
-            listen-http = mkOption {
-              type = with types; listOf str;
-              apply = x: if x == [ ] then null else lib.concatStringsSep "," x;
-              default = [ ];
-              description = ''
-                The address(es) to listen on for HTTP requests.
-              '';
-            };
-
-            listen-https = mkOption {
-              type = with types; listOf str;
-              apply = x: if x == [ ] then null else lib.concatStringsSep "," x;
-              default = [ ];
-              description = ''
-                The address(es) to listen on for HTTPS requests.
-              '';
-            };
-
-            listen-proxy = mkOption {
-              type = with types; listOf str;
-              apply = x: if x == [ ] then null else lib.concatStringsSep "," x;
-              default = [ "127.0.0.1:8090" ];
-              description = ''
-                The address(es) to listen on for proxy requests.
-              '';
-            };
-
-            artifacts-server = mkOption {
-              type = with types; nullOr str;
-              default = "http${optionalString cfg.https "s"}://${cfg.host}/api/v4";
-              defaultText = "http(s)://<services.gitlab.host>/api/v4";
-              example = "https://gitlab.example.com/api/v4";
-              description = ''
-                API URL to proxy artifact requests to.
-              '';
-            };
-
-            gitlab-server = mkOption {
-              type = with types; nullOr str;
-              default = "http${optionalString cfg.https "s"}://${cfg.host}";
-              defaultText = "http(s)://<services.gitlab.host>";
-              example = "https://gitlab.example.com";
-              description = ''
-                Public GitLab server URL.
-              '';
-            };
-
-            internal-gitlab-server = mkOption {
-              type = with types; nullOr str;
-              default = null;
-              defaultText = "http(s)://<services.gitlab.host>";
-              example = "https://gitlab.example.internal";
-              description = ''
-                Internal GitLab server used for API requests, useful
-                if you want to send that traffic over an internal load
-                balancer. By default, the value of
-                `services.gitlab.pages.settings.gitlab-server` is
-                used.
-              '';
-            };
-
-            api-secret-key = mkOption {
-              type = with types; nullOr str;
-              default = "${cfg.statePath}/gitlab_pages_secret";
-              internal = true;
-              description = ''
-                File with secret key used to authenticate with the
-                GitLab API.
-              '';
-            };
-
-            pages-domain = mkOption {
-              type = with types; nullOr str;
-              example = "example.com";
-              description = ''
-                The domain to serve static pages on.
-              '';
-            };
-
-            pages-root = mkOption {
-              type = types.str;
-              default = "${gitlabConfig.production.shared.path}/pages";
-              defaultText = literalExpression ''config.${opt.extraConfig}.production.shared.path + "/pages"'';
-              description = ''
-                The directory where pages are stored.
-              '';
-            };
-          };
-        };
-      };
-
-      secrets.secretFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = ''
-          A file containing the secret used to encrypt variables in
-          the DB. If you change or lose this key you will be unable to
-          access variables stored in database.
-
-          Make sure the secret is at least 32 characters and all random,
-          no regular words or you'll be exposed to dictionary attacks.
-
-          This should be a string, not a nix path, since nix paths are
-          copied into the world-readable nix store.
-        '';
-      };
-
-      secrets.dbFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = ''
-          A file containing the secret used to encrypt variables in
-          the DB. If you change or lose this key you will be unable to
-          access variables stored in database.
-
-          Make sure the secret is at least 32 characters and all random,
-          no regular words or you'll be exposed to dictionary attacks.
-
-          This should be a string, not a nix path, since nix paths are
-          copied into the world-readable nix store.
-        '';
-      };
-
-      secrets.otpFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = ''
-          A file containing the secret used to encrypt secrets for OTP
-          tokens. If you change or lose this key, users which have 2FA
-          enabled for login won't be able to login anymore.
-
-          Make sure the secret is at least 32 characters and all random,
-          no regular words or you'll be exposed to dictionary attacks.
-
-          This should be a string, not a nix path, since nix paths are
-          copied into the world-readable nix store.
-        '';
-      };
-
-      secrets.jwsFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = ''
-          A file containing the secret used to encrypt session
-          keys. If you change or lose this key, users will be
-          disconnected.
-
-          Make sure the secret is an RSA private key in PEM format. You can
-          generate one with
-
-          openssl genrsa 2048
-
-          This should be a string, not a nix path, since nix paths are
-          copied into the world-readable nix store.
-        '';
-      };
-
-      secrets.activeRecordPrimaryKeyFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = ''
-          A file containing the secret used to encrypt some rails data
-          in the DB. This should not be the same as `services.gitlab.secrets.activeRecordDeterministicKeyFile`!
-
-          Make sure the secret is at ideally 32 characters and all random,
-          no regular words or you'll be exposed to dictionary attacks.
-
-          This should be a string, not a nix path, since nix paths are
-          copied into the world-readable nix store.
-        '';
-      };
-
-      secrets.activeRecordDeterministicKeyFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = ''
-          A file containing the secret used to encrypt some rails data in a deterministic way
-          in the DB. This should not be the same as `services.gitlab.secrets.activeRecordPrimaryKeyFile`!
-
-          Make sure the secret is at ideally 32 characters and all random,
-          no regular words or you'll be exposed to dictionary attacks.
-
-          This should be a string, not a nix path, since nix paths are
-          copied into the world-readable nix store.
-        '';
-      };
-
-      secrets.activeRecordSaltFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        description = ''
-          A file containing the salt for active record encryption in the DB.
-
-          Make sure the secret is at ideally 32 characters and all random,
-          no regular words or you'll be exposed to dictionary attacks.
-
-          This should be a string, not a nix path, since nix paths are
-          copied into the world-readable nix store.
-        '';
-      };
-
-      extraShellConfig = mkOption {
-        type = types.attrs;
-        default = { };
-        description = "Extra configuration to merge into shell-config.yml";
-      };
-
-      puma.workers = mkOption {
-        type = types.int;
-        default = 2;
-        apply = x: toString x;
-        description = ''
-          The number of worker processes Puma should spawn. This
-          controls the amount of parallel Ruby code can be
-          executed. GitLab recommends `Number of CPU cores - 1`, but at least two.
-
-          ::: {.note}
-          Each worker consumes quite a bit of memory, so
-          be careful when increasing this.
-          :::
-        '';
-      };
-
-      puma.threadsMin = mkOption {
-        type = types.int;
-        default = 0;
-        apply = x: toString x;
-        description = ''
-          The minimum number of threads Puma should use per
-          worker.
-
-          ::: {.note}
-          Each thread consumes memory and contributes to Global VM
-          Lock contention, so be careful when increasing this.
-          :::
-        '';
-      };
-
-      puma.threadsMax = mkOption {
-        type = types.int;
-        default = 4;
-        apply = x: toString x;
-        description = ''
-          The maximum number of threads Puma should use per
-          worker. This limits how many threads Puma will automatically
-          spawn in response to requests. In contrast to workers,
-          threads will never be able to run Ruby code in parallel, but
-          give higher IO parallelism.
-
-          ::: {.note}
-          Each thread consumes memory and contributes to Global VM
-          Lock contention, so be careful when increasing this.
-          :::
-        '';
-      };
-
-      sidekiq.concurrency = mkOption {
-        type = with types; nullOr int;
-        default = null;
-        description = ''
-          How many processor threads to use for processing sidekiq background job queues. When null, the GitLab default is used.
-
-          See <https://docs.gitlab.com/ee/administration/sidekiq/extra_sidekiq_processes.html#manage-thread-counts-explicitly> for details.
-        '';
-      };
-
-      sidekiq.memoryKiller.enable = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether the Sidekiq MemoryKiller should be turned
-          on. MemoryKiller kills Sidekiq when its memory consumption
-          exceeds a certain limit.
-
-          See <https://docs.gitlab.com/ee/administration/operations/sidekiq_memory_killer.html>
-          for details.
-        '';
-      };
-
-      sidekiq.memoryKiller.maxMemory = mkOption {
-        type = types.int;
-        default = 2000;
-        apply = x: toString (x * 1024);
-        description = ''
-          The maximum amount of memory, in MiB, a Sidekiq worker is
-          allowed to consume before being killed.
-        '';
-      };
-
-      sidekiq.memoryKiller.graceTime = mkOption {
-        type = types.int;
-        default = 900;
-        apply = x: toString x;
-        description = ''
-          The time MemoryKiller waits after noticing excessive memory
-          consumption before killing Sidekiq.
-        '';
-      };
-
-      sidekiq.memoryKiller.shutdownWait = mkOption {
-        type = types.int;
-        default = 30;
-        apply = x: toString x;
-        description = ''
-          The time allowed for all jobs to finish before Sidekiq is
-          killed forcefully.
-        '';
-      };
-
-      logrotate = {
-        enable = mkOption {
-          type = types.bool;
-          default = true;
-          description = ''
-            Enable rotation of log files.
-          '';
-        };
-
-        frequency = mkOption {
-          type = types.str;
-          default = "daily";
-          description = "How often to rotate the logs.";
-        };
-
-        keep = mkOption {
-          type = types.int;
-          default = 30;
-          description = "How many rotations to keep.";
-        };
-      };
-
-      workhorse.config = mkOption {
-        type = toml.type;
-        default = { };
-        example = literalExpression ''
-          {
-            object_storage.provider = "AWS";
-            object_storage.s3 = {
-              aws_access_key_id = "AKIAXXXXXXXXXXXXXXXX";
-              aws_secret_access_key = { _secret = "/var/keys/aws_secret_access_key"; };
-            };
-          };
-        '';
-        description = ''
-          Configuration options to add to Workhorse's configuration
-          file.
-
-          See
-          <https://gitlab.com/gitlab-org/gitlab/-/blob/master/workhorse/config.toml.example>
-          and
-          <https://docs.gitlab.com/ee/development/workhorse/configuration.html>
-          for examples and option documentation.
-
-          Options containing secret data should be set to an attribute
-          set containing the attribute `_secret` - a string pointing
-          to a file containing the value the option should be set
-          to. See the example to get a better picture of this: in the
-          resulting configuration file, the
-          `object_storage.s3.aws_secret_access_key` key will be set to
-          the contents of the {file}`/var/keys/aws_secret_access_key`
-          file.
-        '';
-      };
-
-      extraConfig = mkOption {
-        type = yaml.type;
-        default = { };
-        example = literalExpression ''
-          {
-            gitlab = {
-              default_projects_features = {
-                builds = false;
-              };
-            };
-            omniauth = {
-              enabled = true;
-              auto_sign_in_with_provider = "openid_connect";
-              allow_single_sign_on = ["openid_connect"];
-              block_auto_created_users = false;
-              providers = [
-                {
-                  name = "openid_connect";
-                  label = "OpenID Connect";
-                  args = {
-                    name = "openid_connect";
-                    scope = ["openid" "profile"];
-                    response_type = "code";
-                    issuer = "https://keycloak.example.com/auth/realms/My%20Realm";
-                    discovery = true;
-                    client_auth_method = "query";
-                    uid_field = "preferred_username";
-                    client_options = {
-                      identifier = "gitlab";
-                      secret = { _secret = "/var/keys/gitlab_oidc_secret"; };
-                      redirect_uri = "https://git.example.com/users/auth/openid_connect/callback";
-                    };
-                  };
-                }
-              ];
-            };
-          };
-        '';
-        description = ''
-          Extra options to be added under
-          `production` in
-          {file}`config/gitlab.yml`, as a nix attribute
-          set.
-
-          Options containing secret data should be set to an attribute
-          set containing the attribute `_secret` - a
-          string pointing to a file containing the value the option
-          should be set to. See the example to get a better picture of
-          this: in the resulting
-          {file}`config/gitlab.yml` file, the
-          `production.omniauth.providers[0].args.client_options.secret`
-          key will be set to the contents of the
-          {file}`/var/keys/gitlab_oidc_secret` file.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    warnings = [
-      (mkIf
-        (
-          cfg.registry.enable
-          && versionAtLeast (getVersion cfg.packages.gitlab) "16.0.0"
-          && cfg.registry.package == pkgs.distribution
-        )
-        ''
-          Support for container registries other than gitlab-container-registry has ended since GitLab 16.0.0 and is scheduled for removal in a future release.
-          Please back up your data and migrate to the gitlab-container-registry package.''
-      )
-      (mkIf
-        (
-          versionAtLeast (getVersion cfg.packages.gitlab) "16.2.0"
-          && versionOlder (getVersion cfg.packages.gitlab) "16.5.0"
-        )
-        ''
-          GitLab instances created or updated between versions [15.11.0, 15.11.2] have an incorrect database schema.
-          Check the upstream documentation for a workaround: https://docs.gitlab.com/ee/update/versions/gitlab_16_changes.html#undefined-column-error-upgrading-to-162-or-later''
-      )
-    ];
-
-    assertions = [
-      {
-        assertion = databaseActuallyCreateLocally -> (cfg.user == cfg.databaseUsername);
-        message = ''For local automatic database provisioning (services.gitlab.databaseCreateLocally == true) with peer authentication (services.gitlab.databaseHost == "") to work services.gitlab.user and services.gitlab.databaseUsername must be identical.'';
-      }
-      {
-        assertion = (cfg.databaseHost != "") -> (cfg.databasePasswordFile != null);
-        message = "When services.gitlab.databaseHost is customized, services.gitlab.databasePasswordFile must be set!";
-      }
-      {
-        assertion = cfg.initialRootPasswordFile != null;
-        message = "services.gitlab.initialRootPasswordFile must be set!";
-      }
-      {
-        assertion = cfg.secrets.secretFile != null;
-        message = "services.gitlab.secrets.secretFile must be set!";
-      }
-      {
-        assertion = cfg.secrets.dbFile != null;
-        message = "services.gitlab.secrets.dbFile must be set!";
-      }
-      {
-        assertion = cfg.secrets.otpFile != null;
-        message = "services.gitlab.secrets.otpFile must be set!";
-      }
-      {
-        assertion = cfg.secrets.jwsFile != null;
-        message = "services.gitlab.secrets.jwsFile must be set!";
-      }
-      {
-        assertion = cfg.secrets.activeRecordPrimaryKeyFile != null;
-        message = "services.gitlab.secrets.activeRecordPrimaryKeyFile must be set!";
-      }
-      {
-        assertion = cfg.secrets.activeRecordDeterministicKeyFile != null;
-        message = "services.gitlab.secrets.activeRecordDeterministicKeyFile must be set!";
-      }
-      {
-        assertion = cfg.secrets.activeRecordSaltFile != null;
-        message = "services.gitlab.secrets.activeRecordSaltFile must be set!";
-      }
-      {
-        assertion = versionAtLeast postgresqlPackage.version "16";
-        message = "PostgreSQL >= 16 is required to run GitLab 18. Follow the instructions in the manual section for upgrading PostgreSQL here: https://nixos.org/manual/nixos/stable/index.html#module-services-postgres-upgrading";
-      }
-    ];
-
-    environment.systemPackages = [
-      gitlab-rake
-      gitlab-rails
-      cfg.packages.gitlab-shell
-    ];
-
-    systemd.slices.system-gitlab = {
-      description = "GitLab DevOps Platform Slice";
-      documentation = [ "https://docs.gitlab.com/" ];
-    };
-
-    systemd.targets.gitlab = {
-      description = "Common target for all GitLab services.";
-      wantedBy = [ "multi-user.target" ];
-    };
-
-    # Redis is required for the sidekiq queue runner.
-    services.redis.servers.gitlab = {
-      enable = mkDefault true;
-      user = mkDefault cfg.user;
-      unixSocket = mkDefault "/run/gitlab/redis.sock";
-      unixSocketPerm = mkDefault 770;
-    };
-
-    # We use postgres as the main data store.
-    services.postgresql = optionalAttrs databaseActuallyCreateLocally {
-      enable = true;
-      ensureUsers = singleton { name = cfg.databaseUsername; };
-    };
-
-    # Enable rotation of log files
-    services.logrotate = {
-      enable = cfg.logrotate.enable;
-      settings = {
-        gitlab = {
-          files = "${cfg.statePath}/log/*.log";
-          su = "${cfg.user} ${cfg.group}";
-          frequency = cfg.logrotate.frequency;
-          rotate = cfg.logrotate.keep;
-          copytruncate = true;
-          compress = true;
-        };
-      };
-    };
-
-    # The postgresql module doesn't currently support concepts like
-    # objects owners and extensions; for now we tack on what's needed
-    # here.
-    systemd.services.gitlab-postgresql =
-      let
-        pgsql = config.services.postgresql;
-      in
-      mkIf databaseActuallyCreateLocally {
-        after = [ "postgresql.target" ];
-        bindsTo = [ "postgresql.target" ];
-        wantedBy = [ "gitlab.target" ];
-        partOf = [ "gitlab.target" ];
-        path = [
-          pgsql.package
-          pkgs.util-linux
-        ];
-        script = ''
-          set -eu
-
-          PSQL() {
-              psql --port=${toString pgsql.settings.port} "$@"
-          }
-
-          PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.databaseName}'" | grep -q 1 || PSQL -tAc 'CREATE DATABASE "${cfg.databaseName}" OWNER "${cfg.databaseUsername}"'
-          current_owner=$(PSQL -tAc "SELECT pg_catalog.pg_get_userbyid(datdba) FROM pg_catalog.pg_database WHERE datname = '${cfg.databaseName}'")
-          if [[ "$current_owner" != "${cfg.databaseUsername}" ]]; then
-              PSQL -tAc 'ALTER DATABASE "${cfg.databaseName}" OWNER TO "${cfg.databaseUsername}"'
-              if [[ -e "${config.services.postgresql.dataDir}/.reassigning_${cfg.databaseName}" ]]; then
-                  echo "Reassigning ownership of database ${cfg.databaseName} to user ${cfg.databaseUsername} failed on last boot. Failing..."
-                  exit 1
-              fi
-              touch "${config.services.postgresql.dataDir}/.reassigning_${cfg.databaseName}"
-              PSQL "${cfg.databaseName}" -tAc "REASSIGN OWNED BY \"$current_owner\" TO \"${cfg.databaseUsername}\""
-              rm "${config.services.postgresql.dataDir}/.reassigning_${cfg.databaseName}"
-          fi
-          PSQL '${cfg.databaseName}' -tAc "CREATE EXTENSION IF NOT EXISTS pg_trgm"
-          PSQL '${cfg.databaseName}' -tAc "CREATE EXTENSION IF NOT EXISTS btree_gist;"
-        '';
-
-        serviceConfig = {
-          Slice = "system-gitlab.slice";
-          User = pgsql.superUser;
-          Type = "oneshot";
-          RemainAfterExit = true;
-        };
-      };
-
-    systemd.services.gitlab-registry-cert = optionalAttrs cfg.registry.enable {
-      path = with pkgs; [ openssl ];
-
-      script = ''
-        mkdir -p $(dirname ${cfg.registry.keyFile})
-        mkdir -p $(dirname ${cfg.registry.certFile})
-        openssl req -nodes -newkey rsa:4096 -keyout ${cfg.registry.keyFile} -out /tmp/registry-auth.csr -subj "/CN=${cfg.registry.issuer}"
-        openssl x509 -in /tmp/registry-auth.csr -out ${cfg.registry.certFile} -req -signkey ${cfg.registry.keyFile} -days 3650
-        chown ${cfg.user}:${cfg.group} $(dirname ${cfg.registry.keyFile})
-        chown ${cfg.user}:${cfg.group} $(dirname ${cfg.registry.certFile})
-        chown ${cfg.user}:${cfg.group} ${cfg.registry.keyFile}
-        chown ${cfg.user}:${cfg.group} ${cfg.registry.certFile}
-      '';
-
-      unitConfig = {
-        ConditionPathExists = "!${cfg.registry.certFile}";
-      };
-      serviceConfig = {
-        Type = "oneshot";
-        Slice = "system-gitlab.slice";
-      };
-    };
-
-    # Ensure Docker Registry launches after the certificate generation job
-    systemd.services.docker-registry = optionalAttrs cfg.registry.enable {
-      wants = [ "gitlab-registry-cert.service" ];
-      after = [ "gitlab-registry-cert.service" ];
-    };
-
-    # Enable Docker Registry, if GitLab-Container Registry is enabled
-    services.dockerRegistry = optionalAttrs cfg.registry.enable {
-      enable = true;
-      enableDelete = true; # This must be true, otherwise GitLab won't manage it correctly
-      package = cfg.registry.package;
-      port = cfg.registry.port;
-      extraConfig = {
-        auth.token = {
-          realm = "http${optionalString (cfg.https == true) "s"}://${cfg.host}/jwt/auth";
-          service = cfg.registry.serviceName;
-          issuer = cfg.registry.issuer;
-          rootcertbundle = cfg.registry.certFile;
-        };
-      };
-    };
-
-    # Use postfix to send out mails.
-    services.postfix.enable = mkDefault (cfg.smtp.enable && cfg.smtp.address == "localhost");
-
-    users.users.${cfg.user} = {
-      group = cfg.group;
-      home = "${cfg.statePath}/home";
-      shell = "${pkgs.bash}/bin/bash";
-      uid = config.ids.uids.gitlab;
-    };
-
-    users.groups.${cfg.group}.gid = config.ids.gids.gitlab;
-
-    systemd.tmpfiles.rules = [
-      "d /run/gitlab 0755 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabEnv.HOME} 0750 ${cfg.user} ${cfg.group} -"
-      "z ${gitlabEnv.HOME}/.ssh/authorized_keys 0600 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.backup.path} 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath} 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/builds 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/config 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/db 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/log 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/repositories 2770 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/shell 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/tmp 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/tmp/pids 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/tmp/sockets 0750 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/uploads 0700 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/custom_hooks 0700 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/custom_hooks/pre-receive.d 0700 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/custom_hooks/post-receive.d 0700 ${cfg.user} ${cfg.group} -"
-      "d ${cfg.statePath}/custom_hooks/update.d 0700 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabConfig.production.shared.path} 0750 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabConfig.production.shared.path}/artifacts 0750 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabConfig.production.shared.path}/lfs-objects 0750 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabConfig.production.shared.path}/packages 0750 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabConfig.production.shared.path}/pages 0750 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabConfig.production.shared.path}/registry 0750 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabConfig.production.shared.path}/terraform_state 0750 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabConfig.production.shared.path}/ci_secure_files 0750 ${cfg.user} ${cfg.group} -"
-      "d ${gitlabConfig.production.shared.path}/external-diffs 0750 ${cfg.user} ${cfg.group} -"
-      "L+ /run/gitlab/config - - - - ${cfg.statePath}/config"
-      "L+ /run/gitlab/log - - - - ${cfg.statePath}/log"
-      "L+ /run/gitlab/tmp - - - - ${cfg.statePath}/tmp"
-      "L+ /run/gitlab/uploads - - - - ${cfg.statePath}/uploads"
-
-      "L+ /run/gitlab/shell-config.yml - - - - ${pkgs.writeText "config.yml" (builtins.toJSON gitlabShellConfig)}"
-    ];
-
-    systemd.services.gitlab-config = {
-      wantedBy = [ "gitlab.target" ];
-      partOf = [ "gitlab.target" ];
-      path = [
-        git
-      ]
-      ++ (with pkgs; [
-        jq
-        openssl
-        replace-secret
-      ]);
-      serviceConfig = {
-        Type = "oneshot";
-        User = cfg.user;
-        Group = cfg.group;
-        TimeoutSec = "infinity";
-        Restart = "on-failure";
-        WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
-        Slice = "system-gitlab.slice";
-        RemainAfterExit = true;
-
-        ExecStartPre =
-          let
-            preStartFullPrivileges = ''
-              set -o errexit -o pipefail -o nounset
-              shopt -s dotglob nullglob inherit_errexit
-
-              chown --no-dereference '${cfg.user}':'${cfg.group}' '${cfg.statePath}'/*
-              if [[ -n "$(ls -A '${cfg.statePath}'/config/)" ]]; then
-                chown --no-dereference '${cfg.user}':'${cfg.group}' '${cfg.statePath}'/config/*
-              fi
-            '';
-          in
-          "+${pkgs.writeShellScript "gitlab-pre-start-full-privileges" preStartFullPrivileges}";
-
-        ExecStart = pkgs.writeShellScript "gitlab-config" ''
-          set -o errexit -o pipefail -o nounset
-          shopt -s inherit_errexit
-
-          umask u=rwx,g=rx,o=
-
-          cp -f ${cfg.packages.gitlab}/share/gitlab/VERSION ${cfg.statePath}/VERSION
-          rm -rf ${cfg.statePath}/db/*
-          rm -f ${cfg.statePath}/lib
-          find '${cfg.statePath}/config/' -maxdepth 1 -mindepth 1 -type d -execdir rm -rf {} \;
-          cp -rf --no-preserve=mode ${cfg.packages.gitlab}/share/gitlab/config.dist/* ${cfg.statePath}/config
-          cp -rf --no-preserve=mode ${cfg.packages.gitlab}/share/gitlab/db/* ${cfg.statePath}/db
-          ln -sf ${extraGitlabRb} ${cfg.statePath}/config/initializers/extra-gitlab.rb
-          ln -sf ${cableYml} ${cfg.statePath}/config/cable.yml
-          ln -sf ${resqueYml} ${cfg.statePath}/config/resque.yml
-
-          ${cfg.packages.gitlab-shell}/support/make_necessary_dirs
-
-          ${optionalString cfg.smtp.enable ''
-            install -m u=rw ${smtpSettings} ${cfg.statePath}/config/initializers/smtp_settings.rb
-            ${optionalString (cfg.smtp.passwordFile != null) ''
-              replace-secret '@smtpPassword@' '${cfg.smtp.passwordFile}' '${cfg.statePath}/config/initializers/smtp_settings.rb'
-            ''}
-          ''}
-
-          (
-            umask u=rwx,g=,o=
-
-            openssl rand -hex 32 > ${cfg.statePath}/gitlab_shell_secret
-            ${optionalString cfg.pages.enable ''
-              openssl rand -base64 32 > ${cfg.pages.settings.api-secret-key}
-            ''}
-
-            rm -f '${cfg.statePath}/config/database.yml'
-
-            ${lib.optionalString (cfg.databasePasswordFile != null) ''
-              db_password="$(<'${cfg.databasePasswordFile}')"
-              export db_password
-
-              if [[ -z "$db_password" ]]; then
-                >&2 echo "Database password was an empty string!"
-                exit 1
-              fi
-            ''}
-
-            # GitLab expects the `production.main` section to be the first entry in the file.
-            jq <${pkgs.writeText "database.yml" (builtins.toJSON databaseConfig)} '{
-              production: [
-                ${
-                  lib.optionalString (cfg.databasePasswordFile != null) (
-                    builtins.concatStringsSep "\n      " (
-                      [
-                        ".production${lib.optionalString (gitlabVersionAtLeast "15.0") ".main"}.password = $ENV.db_password"
-                      ]
-                      ++ lib.optional (gitlabVersionAtLeast "15.9") "| .production.ci.password = $ENV.db_password"
-                      ++ [ "|" ]
-                    )
-                  )
-                } .production
-                | to_entries[]
-              ]
-              | sort_by(.key)
-              | reverse
-              | from_entries
-            }' >'${cfg.statePath}/config/database.yml'
-
-            ${utils.genJqSecretsReplacementSnippet gitlabConfig "${cfg.statePath}/config/gitlab.yml"}
-
-            rm -f '${cfg.statePath}/config/secrets.yml'
-
-            secret="$(<'${cfg.secrets.secretFile}')"
-            db="$(<'${cfg.secrets.dbFile}')"
-            otp="$(<'${cfg.secrets.otpFile}')"
-            jws="$(<'${cfg.secrets.jwsFile}')"
-            arprimary="$(<'${cfg.secrets.activeRecordPrimaryKeyFile}')"
-            ardeterministic="$(<'${cfg.secrets.activeRecordDeterministicKeyFile}')"
-            arsalt="$(<'${cfg.secrets.activeRecordSaltFile}')"
-            export secret db otp jws arprimary ardeterministic arsalt
-            jq -n '{production: {secret_key_base: $ENV.secret,
-                    otp_key_base: $ENV.otp,
-                    db_key_base: $ENV.db,
-                    openid_connect_signing_key: $ENV.jws,
-                    active_record_encryption_primary_key: $ENV.arprimary,
-                    active_record_encryption_deterministic_key: $ENV.ardeterministic,
-                    active_record_encryption_key_derivation_salt: $ENV.arsalt}}' \
-               > '${cfg.statePath}/config/secrets.yml'
-          )
-
-          # We remove potentially broken links to old gitlab-shell versions
-          rm -Rf ${cfg.statePath}/repositories/**/*.git/hooks
-
-          git config --global core.autocrlf "input"
-        '';
-      };
-    };
-
-    systemd.services.gitlab-db-config = {
-      after = [
-        "gitlab-config.service"
-        "gitlab-postgresql.target"
-        "postgresql.target"
-      ];
-      wants =
-        optional (cfg.databaseHost == "") "postgresql.target"
-        ++ optional databaseActuallyCreateLocally "gitlab-postgresql.target";
-      bindsTo = [ "gitlab-config.service" ];
-      wantedBy = [ "gitlab.target" ];
-      partOf = [ "gitlab.target" ];
-      serviceConfig = {
-        Type = "oneshot";
-        User = cfg.user;
-        Group = cfg.group;
-        TimeoutSec = "infinity";
-        Restart = "on-failure";
-        WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
-        Slice = "system-gitlab.slice";
-        RemainAfterExit = true;
-
-        ExecStart = pkgs.writeShellScript "gitlab-db-config" ''
-          set -o errexit -o pipefail -o nounset
-          shopt -s inherit_errexit
-          umask u=rwx,g=rx,o=
-
-          initial_root_password="$(<'${cfg.initialRootPasswordFile}')"
-          ${gitlab-rake}/bin/gitlab-rake gitlab:db:configure GITLAB_ROOT_PASSWORD="$initial_root_password" \
-                                                             GITLAB_ROOT_EMAIL='${cfg.initialRootEmail}' > /dev/null
-        '';
-      };
-    };
-
-    systemd.services.gitlab-sidekiq = {
-      after = [
-        "network.target"
-        "redis-gitlab.service"
-        "postgresql.target"
-        "gitlab-config.service"
-        "gitlab-db-config.service"
-      ];
-      bindsTo = [
-        "gitlab-config.service"
-        "gitlab-db-config.service"
-      ];
-      wants = [ "redis-gitlab.service" ] ++ optional (cfg.databaseHost == "") "postgresql.target";
-      wantedBy = [ "gitlab.target" ];
-      partOf = [ "gitlab.target" ];
-      environment =
-        gitlabEnv
-        // (optionalAttrs cfg.sidekiq.memoryKiller.enable {
-          SIDEKIQ_MEMORY_KILLER_MAX_RSS = cfg.sidekiq.memoryKiller.maxMemory;
-          SIDEKIQ_MEMORY_KILLER_GRACE_TIME = cfg.sidekiq.memoryKiller.graceTime;
-          SIDEKIQ_MEMORY_KILLER_SHUTDOWN_WAIT = cfg.sidekiq.memoryKiller.shutdownWait;
-        });
-      path = [
-        git
-      ]
-      ++ (with pkgs; [
-        postgresqlPackage
-        ruby
-        openssh
-        nodejs
-        gnupg
-
-        # We currently use the bundled sidekiq, if we use upstream sidekiq again, this needs to include the version
-        "${cfg.packages.gitlab}/share/gitlab/vendor/gems/sidekiq"
-
-        # Needed for GitLab project imports
-        gnutar
-        gzip
-
-        procps # Sidekiq MemoryKiller
-      ]);
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        TimeoutSec = "infinity";
-        Restart = "always";
-        WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
-        Slice = "system-gitlab.slice";
-        ExecStart = utils.escapeSystemdExecArgs (
-          [
-            "${cfg.packages.gitlab}/share/gitlab/bin/sidekiq-cluster"
-            "*" # all queue groups
-          ]
-          ++ lib.optionals (cfg.sidekiq.concurrency != null) [
-            "--concurrency"
-            (toString cfg.sidekiq.concurrency)
-          ]
-          ++ [
-            "--environment"
-            "production"
-            "--require"
-            "."
-          ]
-        );
-      };
-    };
-
-    systemd.services.gitaly = {
-      after = [
-        "network.target"
-        "gitlab-config.service"
-      ];
-      bindsTo = [ "gitlab-config.service" ];
-      wantedBy = [ "gitlab.target" ];
-      partOf = [ "gitlab.target" ];
-      path = [
-        git
-      ]
-      ++ (with pkgs; [
-        openssh
-        gzip
-        bzip2
-      ]);
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        TimeoutSec = "infinity";
-        Restart = "on-failure";
-        WorkingDirectory = gitlabEnv.HOME;
-        RuntimeDirectory = "gitaly";
-        Slice = "system-gitlab.slice";
-        ExecStart = "${cfg.packages.gitaly}/bin/gitaly ${gitalyToml}";
-      };
-    };
-
-    services.gitlab.pages.settings = {
-      api-secret-key = "${cfg.statePath}/gitlab_pages_secret";
-    };
-
-    systemd.services.gitlab-pages =
-      let
-        filteredConfig = filterAttrs (_: v: v != null) cfg.pages.settings;
-        isSecret = v: isAttrs v && v ? _secret && isString v._secret;
-        mkPagesKeyValue = lib.generators.toKeyValue {
-          mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
-            mkValueString =
-              v:
-              if isInt v then
-                toString v
-              else if isString v then
-                v
-              else if true == v then
-                "true"
-              else if false == v then
-                "false"
-              else if isSecret v then
-                builtins.hashString "sha256" v._secret
-              else
-                throw "unsupported type ${builtins.typeOf v}: ${(lib.generators.toPretty { }) v}";
-          };
-        };
-        secretPaths = lib.catAttrs "_secret" (lib.collect isSecret filteredConfig);
-        mkSecretReplacement = file: ''
-          replace-secret ${
-            lib.escapeShellArgs [
-              (builtins.hashString "sha256" file)
-              file
-              "/run/gitlab-pages/gitlab-pages.conf"
-            ]
-          }
-        '';
-        secretReplacements = lib.concatMapStrings mkSecretReplacement secretPaths;
-        configFile = pkgs.writeText "gitlab-pages.conf" (mkPagesKeyValue filteredConfig);
-      in
-      mkIf cfg.pages.enable {
-        description = "GitLab static pages daemon";
-        after = [
-          "network.target"
-          "gitlab-config.service"
-          "gitlab.service"
-        ];
-        bindsTo = [
-          "gitlab-config.service"
-          "gitlab.service"
-        ];
-        wantedBy = [ "gitlab.target" ];
-        partOf = [ "gitlab.target" ];
-
-        path = with pkgs; [
-          unzip
-          replace-secret
-        ];
-
-        serviceConfig = {
-          Type = "simple";
-          TimeoutSec = "infinity";
-          Restart = "on-failure";
-
-          User = cfg.user;
-          Group = cfg.group;
-
-          ExecStartPre = pkgs.writeShellScript "gitlab-pages-pre-start" ''
-            set -o errexit -o pipefail -o nounset
-            shopt -s dotglob nullglob inherit_errexit
-
-            install -m u=rw ${configFile} /run/gitlab-pages/gitlab-pages.conf
-            ${secretReplacements}
-          '';
-          ExecStart = "${cfg.packages.pages}/bin/gitlab-pages -config=/run/gitlab-pages/gitlab-pages.conf";
-          WorkingDirectory = gitlabEnv.HOME;
-          RuntimeDirectory = "gitlab-pages";
-          RuntimeDirectoryMode = "0700";
-          Slice = "system-gitlab.slice";
-        };
-      };
-
-    systemd.services.gitlab-workhorse = {
-      after = [ "network.target" ];
-      wantedBy = [ "gitlab.target" ];
-      partOf = [ "gitlab.target" ];
-      path = [
-        git
-      ]
-      ++ (with pkgs; [
-        remarshal
-        exiftool
-        git
-        gnutar
-        gzip
-        openssh
-        cfg.packages.gitlab-workhorse
-      ]);
-      serviceConfig = {
-        Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
-        TimeoutSec = "infinity";
-        Restart = "on-failure";
-        WorkingDirectory = gitlabEnv.HOME;
-        Slice = "system-gitlab.slice";
-        ExecStartPre = pkgs.writeShellScript "gitlab-workhorse-pre-start" ''
-          set -o errexit -o pipefail -o nounset
-          shopt -s dotglob nullglob inherit_errexit
-
-          ${utils.genJqSecretsReplacementSnippet cfg.workhorse.config "${cfg.statePath}/config/gitlab-workhorse.json"}
-
-          json2toml "${cfg.statePath}/config/gitlab-workhorse.json" "${cfg.statePath}/config/gitlab-workhorse.toml"
-          rm "${cfg.statePath}/config/gitlab-workhorse.json"
-        '';
-        ExecStart =
-          "${cfg.packages.gitlab-workhorse}/bin/${optionalString (lib.versionAtLeast (lib.getVersion cfg.packages.gitlab-workhorse) "16.10") "gitlab-"}workhorse "
-          + "-listenUmask 0 "
-          + "-listenNetwork unix "
-          + "-listenAddr /run/gitlab/gitlab-workhorse.socket "
-          + "-authSocket ${gitlabSocket} "
-          + "-documentRoot ${cfg.packages.gitlab}/share/gitlab/public "
-          + "-config ${cfg.statePath}/config/gitlab-workhorse.toml "
-          + "-secretPath ${cfg.statePath}/.gitlab_workhorse_secret";
-      };
-    };
-
-    systemd.services.gitlab-mailroom = mkIf (gitlabConfig.production.incoming_email.enabled or false) {
-      description = "GitLab incoming mail daemon";
-      after = [
-        "network.target"
-        "redis-gitlab.service"
-        "gitlab-config.service"
-      ];
-      bindsTo = [ "gitlab-config.service" ];
-      wantedBy = [ "gitlab.target" ];
-      partOf = [ "gitlab.target" ];
-      environment = gitlabEnv;
-      serviceConfig = {
-        Type = "simple";
-        TimeoutSec = "infinity";
-        Restart = "on-failure";
-
-        User = cfg.user;
-        Group = cfg.group;
-        ExecStart = "${cfg.packages.gitlab.rubyEnv}/bin/bundle exec mail_room -c ${cfg.statePath}/config/mail_room.yml";
-        WorkingDirectory = gitlabEnv.HOME;
-        Slice = "system-gitlab.slice";
-      };
-    };
-
-    systemd.services.gitlab = {
-      after = [
-        "gitlab-workhorse.service"
-        "network.target"
-        "redis-gitlab.service"
-        "gitlab-config.service"
-        "gitlab-db-config.service"
-      ];
-      bindsTo = [
-        "gitlab-config.service"
-        "gitlab-db-config.service"
-      ];
-      wants = [ "redis-gitlab.service" ] ++ optional (cfg.databaseHost == "") "postgresql.target";
-      requiredBy = [ "gitlab.target" ];
-      partOf = [ "gitlab.target" ];
-      environment = gitlabEnv;
-      path = [
-        git
-      ]
-      ++ (with pkgs; [
-        postgresqlPackage
-        openssh
-        nodejs
-        procps
-        gnupg
-        gzip
-      ]);
-      serviceConfig = {
-        Type = "notify";
-        User = cfg.user;
-        Group = cfg.group;
-        TimeoutSec = "infinity";
-        Restart = "on-failure";
-        WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
-        Slice = "system-gitlab.slice";
-        ExecStart = concatStringsSep " " [
-          "${cfg.packages.gitlab.rubyEnv}/bin/bundle"
-          "exec"
-          "puma"
-          "-e production"
-          "-C ${cfg.statePath}/config/puma.rb"
-          "-w ${cfg.puma.workers}"
-          "-t ${cfg.puma.threadsMin}:${cfg.puma.threadsMax}"
-        ];
-      };
-
-    };
-
-    systemd.services.gitlab-backup = {
-      after = [ "gitlab.service" ];
-      bindsTo = [ "gitlab.service" ];
-      startAt = cfg.backup.startAt;
-      environment = {
-        RAILS_ENV = "production";
-        CRON = "1";
-      }
-      // optionalAttrs (stringLength cfg.backup.skip > 0) {
-        SKIP = cfg.backup.skip;
-      };
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        Slice = "system-gitlab.slice";
-        ExecStart = "${gitlab-rake}/bin/gitlab-rake gitlab:backup:create";
-      };
-    };
-
-  };
-
-  meta.doc = ./gitlab.md;
-  meta.teams = [ teams.gitlab ];
-}
diff --git a/nixos/modules/services/misc/gitlab/default.md b/nixos/modules/services/misc/gitlab/default.md
new file mode 100644
index 000000000000..f37feb9df6fe
--- /dev/null
+++ b/nixos/modules/services/misc/gitlab/default.md
@@ -0,0 +1,234 @@
+# GitLab {#module-services-gitlab}
+
+GitLab is a feature-rich git hosting service.
+
+## Prerequisites {#module-services-gitlab-prerequisites}
+
+The `gitlab` service exposes only an Unix socket at
+`/run/gitlab/gitlab-workhorse.socket`. You need to
+configure a webserver to proxy HTTP requests to the socket.
+
+For instance, the following configuration could be used to use nginx as
+frontend proxy:
+
+```nix
+{
+  services.nginx = {
+    enable = true;
+    recommendedGzipSettings = true;
+    recommendedOptimisation = true;
+    recommendedProxySettings = true;
+    recommendedTlsSettings = true;
+    virtualHosts."git.example.com" = {
+      enableACME = true;
+      forceSSL = true;
+      locations."/" = {
+        proxyPass = "http://unix:/run/gitlab/gitlab-workhorse.socket";
+        proxyWebsockets = true;
+      };
+    };
+  };
+}
+```
+
+## Configuring {#module-services-gitlab-configuring}
+
+GitLab depends on both PostgreSQL and Redis and will automatically enable
+both services. In the case of PostgreSQL, a database and a role will be
+created.
+
+The default state dir is `/var/gitlab/state`. This is where
+all data like the repositories and uploads will be stored.
+
+A basic configuration with some custom settings could look like this:
+
+```nix
+{
+  services.gitlab = {
+    enable = true;
+    databasePasswordFile = "/var/keys/gitlab/db_password";
+    initialRootPasswordFile = "/var/keys/gitlab/root_password";
+    https = true;
+    host = "git.example.com";
+    port = 443;
+    user = "git";
+    group = "git";
+    smtp = {
+      enable = true;
+      address = "localhost";
+      port = 25;
+    };
+    secrets = {
+      dbFile = "/var/keys/gitlab/db";
+      secretFile = "/var/keys/gitlab/secret";
+      otpFile = "/var/keys/gitlab/otp";
+      jwsFile = "/var/keys/gitlab/jws";
+    };
+    extraConfig = {
+      gitlab = {
+        email_from = "gitlab-no-reply@example.com";
+        email_display_name = "Example GitLab";
+        email_reply_to = "gitlab-no-reply@example.com";
+        default_projects_features = {
+          builds = false;
+        };
+      };
+    };
+  };
+}
+```
+
+If you're setting up a new GitLab instance, generate new
+secrets. You for instance use
+`tr -dc A-Za-z0-9 < /dev/urandom | head -c 128 > /var/keys/gitlab/db` to
+generate a new db secret. Make sure the files can be read by, and
+only by, the user specified by
+[services.gitlab.user](#opt-services.gitlab.user). GitLab
+encrypts sensitive data stored in the database. If you're restoring
+an existing GitLab instance, you must specify the secrets secret
+from `config/secrets.yml` located in your GitLab
+state folder.
+
+When `incoming_mail.enabled` is set to `true`
+in [extraConfig](#opt-services.gitlab.extraConfig) an additional
+service called `gitlab-mailroom` is enabled for fetching incoming mail.
+
+Refer to [](#ch-options) for all available configuration
+options for the [services.gitlab](#opt-services.gitlab.enable) module.
+
+## Maintenance {#module-services-gitlab-maintenance}
+
+### Backups {#module-services-gitlab-maintenance-backups}
+
+Backups can be configured with the options in
+[services.gitlab.backup](#opt-services.gitlab.backup.keepTime). Use
+the [services.gitlab.backup.startAt](#opt-services.gitlab.backup.startAt)
+option to configure regular backups.
+
+To run a manual backup, start the `gitlab-backup` service:
+
+```ShellSession
+$ systemctl start gitlab-backup.service
+```
+
+### Rake tasks {#module-services-gitlab-maintenance-rake}
+
+You can run GitLab's rake tasks with `gitlab-rake`
+which will be available on the system when GitLab is enabled. You
+will have to run the command as the user that you configured to run
+GitLab with.
+
+A list of all available rake tasks can be obtained by running:
+
+```ShellSession
+$ sudo -u git -H gitlab-rake -T
+```
+
+## Runner {#module-services-gitlab-runner}
+
+GitLab Runner is a CI runner which is an executable which you can host yourself.
+A Gitlab pipeline runs operations over a Gitlab Runner. These can include
+building an executable, running a test suite, pushing a docker image, etc. The
+Gitlab Runner receives jobs from Gitlab which it then dispatches to the
+configured executors
+([`docker` (`podman`), or `shell` or `kubernetes`](https://docs.gitlab.com/runner/executors)).
+
+The
+[services.gitlab-runner.services](https://search.nixos.org/options?query=services.gitlab-runner.services)
+documents a number of typical setups to configure multiple runners with
+different executors.
+
+The [below example](#ex-gitlab-runner-podman) gives a **more elaborate** example how to
+configure a Gitlab Runner with caching and reasonably good security practices.
+
+::: {#ex-gitlab-runner-podman .example}
+
+## Gitlab Runner with `podman` and Nix Store Caching
+
+The [VM tested `podman-runner`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gitlab/runner/podman-runner/default.nix)
+(a NixOS module for reuse) configures an advanced Gitlab runner with the following features:
+
+- The executor is `podman` which gives you better additional safety than
+  `docker`. That means every job is run in a `podman` container.
+
+- The following container **images** are built with Nix:
+
+  **Container Images for Gitlab Jobs**:
+  - `local/alpine`: An image based on Alpine with a Nix installation
+    (attribute `jobImages.alpine`).
+  - `local/ubuntu`: An image based on Ubuntu with a Nix installation
+    (attribute `jobImages.ubuntu`).
+  - `local/nix`: An image based on Nix which only comes with `nix`
+    installed (attribute `jobImages.nix`).
+
+  **Images for VM Setup**:
+  - `local/nix-daemon-image`: An image with a Nix daemon which is
+    used to share the `/nix/store` across jobs (variable `nixDaemonImage`) setup with some essentials derivations `bootstrapPkgs`.
+  - `local/podman-daemon-image`: An image with `podman` running as a daemon which is
+    used to run `podman` inside the above job containers images
+    (variable `podmanDaemonImage`).
+
+- Every job container runs in a `podman` container instance based by default on
+  `jobImage.ubuntu`. A pipeline job can override this with `image: local/alpine`.
+  - Each job container will have the `/nix/store` mounted from the container
+    `nix-daemon-container` (see registration flags
+    `--docker-volumes-from "nix-daemon-container:ro"`).
+
+    The `nix-daemon-container` is a single container instance of a
+    `nixDaemonImage`. This enables caching of `/nix/store` paths across all jobs
+    in **all** runners. This makes **the host VM's `/nix/store` independent of the
+    Nix store used in the jobs**, which is good.
+
+    ::: {.note}
+    **Security:** If you don't want this you need multiple `nixDaemonImage`
+    containers for each registered runner (`gitlab-runner.services.<name>`).
+    :::
+
+  - Each job container will have the `/run/podman/podman.sock` socket mounted from the
+    `podman-daemon-container`.
+
+    The `podman-daemon-container` is a single container of a `podmanDaemonImage` which runs
+    `podman` as a daemon. Job containers can use this daemon to spawn nested containers as well (podman-in-podman).
+    **Keep in mind that `bind` mounts are local to the `podman-daemon-container`**
+    and can be be worked around with a `podman volume create <vol>` and manual copy-to/copy-from this volume `<vol>`.
+
+    If you only need to build containers you don't need this feature (`podman-daemon-container`), see below point.
+
+    Container configuration files (`auxRootFiles`) are copied to all containers to
+    ensure `podman` works consistently inside the job containers.
+
+  - The job containers do **not** mount the `podman` socket from the host (NixOS
+    VM) mounted for security reasons.
+
+    ::: {.note}
+    Building container images with `buildah` (stripped
+    `podman` for building images) inside a job which runs `jobImage.alpine`
+    is still possible.
+    :::
+
+  - **Cleanup Disk Space**:
+
+    With this setup its really easy to clean the `nix-daemon-container`
+    (e.g. if you run out of disk space), then reboot and have the runner in a clean state.
+    You can do the following to effectively clean everything and start with fresh volumes safely:
+
+    ```bash
+    # Stop the Gitlab runner.
+    systemctl stop gitlab-runner.service
+    # Stop `systemd`-managed containers, such that they get not recreated
+    # when deleting below.
+    systemctl stop podman-podman-daemon-container.service \
+                  podman-nix-daemon-container.service \
+                  podman-nix-container.service \
+                  podman-alpine-container.service \
+                  podman-ubuntu-container.service || true
+
+    podman container rm -f --all
+    podman image rm -f --all
+    podman volumes rm -f --all
+
+    reboot
+    # Systemd will restart all containers and create volumes etc.
+    ```
+
+:::
diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix
new file mode 100644
index 000000000000..2a2105d76112
--- /dev/null
+++ b/nixos/modules/services/misc/gitlab/default.nix
@@ -0,0 +1,1915 @@
+{
+  config,
+  lib,
+  options,
+  pkgs,
+  utils,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.gitlab;
+  opt = options.services.gitlab;
+
+  toml = pkgs.formats.toml { };
+  yaml = pkgs.formats.yaml { };
+
+  git = cfg.packages.gitaly.git;
+
+  postgresqlPackage =
+    if config.services.postgresql.enable then
+      config.services.postgresql.package
+    else
+      pkgs.postgresql_16;
+
+  gitlabSocket = "${cfg.statePath}/tmp/sockets/gitlab.socket";
+  gitalySocket = "${cfg.statePath}/tmp/sockets/gitaly.socket";
+  pathUrlQuote = url: replaceStrings [ "/" ] [ "%2F" ] url;
+
+  gitlabVersionAtLeast = version: lib.versionAtLeast (lib.getVersion cfg.packages.gitlab) version;
+
+  databaseConfig =
+    let
+      val = {
+        adapter = "postgresql";
+        database = cfg.databaseName;
+        host = cfg.databaseHost;
+        username = cfg.databaseUsername;
+        encoding = "utf8";
+        pool = cfg.databasePool;
+      }
+      // cfg.extraDatabaseConfig;
+    in
+    {
+      production =
+        (if (gitlabVersionAtLeast "15.0") then { main = val; } else val)
+        // lib.optionalAttrs (gitlabVersionAtLeast "15.9") {
+          ci = val // {
+            database_tasks = false;
+          };
+        };
+    };
+
+  # We only want to create a database if we're actually going to connect to it.
+  databaseActuallyCreateLocally = cfg.databaseCreateLocally && cfg.databaseHost == "";
+
+  gitalyToml = pkgs.writeText "gitaly.toml" ''
+    socket_path = "${lib.escape [ "\"" ] gitalySocket}"
+    runtime_dir = "/run/gitaly"
+    bin_dir = "${cfg.packages.gitaly}/bin"
+    prometheus_listen_addr = "localhost:9236"
+
+    [git]
+    bin_path = "${git}/bin/git"
+
+    [gitlab-shell]
+    dir = "${cfg.packages.gitlab-shell}"
+
+    [hooks]
+    custom_hooks_dir = "${cfg.statePath}/custom_hooks"
+
+    [gitlab]
+    secret_file = "${cfg.statePath}/gitlab_shell_secret"
+    url = "http+unix://${pathUrlQuote gitlabSocket}"
+
+    [gitlab.http-settings]
+    self_signed_cert = false
+
+    ${concatStringsSep "\n" (
+      attrValues (
+        mapAttrs (k: v: ''
+          [[storage]]
+          name = "${lib.escape [ "\"" ] k}"
+          path = "${lib.escape [ "\"" ] v.path}"
+        '') gitlabConfig.production.repositories.storages
+      )
+    )}
+  '';
+
+  gitlabShellConfig = flip recursiveUpdate cfg.extraShellConfig {
+    user = cfg.user;
+    gitlab_url = "http+unix://${pathUrlQuote gitlabSocket}";
+    http_settings.self_signed_cert = false;
+    repos_path = "${cfg.statePath}/repositories";
+    secret_file = "${cfg.statePath}/gitlab_shell_secret";
+    log_file = "${cfg.statePath}/log/gitlab-shell.log";
+  };
+
+  redisConfig.production.url = cfg.redisUrl;
+
+  cableYml = yaml.generate "cable.yml" {
+    production = {
+      adapter = "redis";
+      url = cfg.redisUrl;
+      channel_prefix = "gitlab_production";
+    };
+  };
+
+  # Redis configuration file
+  resqueYml = pkgs.writeText "resque.yml" (builtins.toJSON redisConfig);
+
+  gitlabConfig = {
+    # These are the default settings from config/gitlab.example.yml
+    production = flip recursiveUpdate cfg.extraConfig {
+      gitlab = {
+        host = cfg.host;
+        port = cfg.port;
+        https = cfg.https;
+        user = cfg.user;
+        email_enabled = true;
+        email_display_name = "GitLab";
+        email_reply_to = "noreply@localhost";
+        default_theme = 2;
+        default_projects_features = {
+          issues = true;
+          merge_requests = true;
+          wiki = true;
+          snippets = true;
+          builds = true;
+          container_registry = true;
+        };
+      };
+      repositories.storages.default.path = "${cfg.statePath}/repositories";
+      repositories.storages.default.gitaly_address = "unix:${gitalySocket}";
+      artifacts.enabled = true;
+      lfs.enabled = true;
+      gravatar.enabled = true;
+      cron_jobs = { };
+      gitlab_ci.builds_path = "${cfg.statePath}/builds";
+      ldap.enabled = false;
+      omniauth.enabled = false;
+      shared.path = "${cfg.statePath}/shared";
+      gitaly.client_path = "${cfg.packages.gitaly}/bin";
+      backup = {
+        gitaly_backup_path = "${cfg.packages.gitaly}/bin/gitaly-backup";
+        path = cfg.backup.path;
+        keep_time = cfg.backup.keepTime;
+      }
+      // (optionalAttrs (cfg.backup.uploadOptions != { }) {
+        upload = cfg.backup.uploadOptions;
+      });
+      gitlab_shell = {
+        path = "${cfg.packages.gitlab-shell}";
+        hooks_path = "${cfg.statePath}/shell/hooks";
+        secret_file = "${cfg.statePath}/gitlab_shell_secret";
+        upload_pack = true;
+        receive_pack = true;
+      };
+      workhorse.secret_file = "${cfg.statePath}/.gitlab_workhorse_secret";
+      gitlab_kas.secret_file = "${cfg.statePath}/.gitlab_kas_secret";
+      git.bin_path = "git";
+      monitoring = {
+        ip_whitelist = [
+          "127.0.0.0/8"
+          "::1/128"
+        ];
+        sidekiq_exporter = {
+          enable = true;
+          address = "localhost";
+          port = 3807;
+        };
+      };
+      registry = lib.optionalAttrs cfg.registry.enable {
+        enabled = true;
+        host = cfg.registry.externalAddress;
+        port = cfg.registry.externalPort;
+        key = cfg.registry.keyFile;
+        api_url = "http://${config.services.dockerRegistry.listenAddress}:${toString config.services.dockerRegistry.port}/";
+        issuer = cfg.registry.issuer;
+      };
+      elasticsearch.indexer_path = "${pkgs.gitlab-elasticsearch-indexer}/bin/gitlab-elasticsearch-indexer";
+      extra = { };
+      uploads.storage_path = cfg.statePath;
+      pages = optionalAttrs cfg.pages.enable {
+        enabled = cfg.pages.enable;
+        port = 8090;
+        host = cfg.pages.settings.pages-domain;
+        secret_file = cfg.pages.settings.api-secret-key;
+      };
+    };
+  };
+
+  gitlabEnv =
+    cfg.packages.gitlab.gitlabEnv
+    // {
+      HOME = "${cfg.statePath}/home";
+      PUMA_PATH = "${cfg.statePath}/";
+      GITLAB_PATH = "${cfg.packages.gitlab}/share/gitlab/";
+      SCHEMA = "${cfg.statePath}/db/structure.sql";
+      GITLAB_UPLOADS_PATH = "${cfg.statePath}/uploads";
+      GITLAB_LOG_PATH = "${cfg.statePath}/log";
+      prometheus_multiproc_dir = "/run/gitlab";
+      RAILS_ENV = "production";
+      MALLOC_ARENA_MAX = "2";
+      # allow to use bundler version from nixpkgs
+      # rather than version listed in Gemfile.lock
+      BUNDLER_VERSION = pkgs.bundler.version;
+    }
+    // cfg.extraEnv;
+
+  runtimeDeps = [
+    git
+  ]
+  ++ (with pkgs; [
+    nodejs
+    gzip
+    gnutar
+    postgresqlPackage
+    coreutils
+    procps
+    findutils # Needed for gitlab:cleanup:orphan_job_artifact_files
+  ]);
+
+  gitlab-rake = pkgs.stdenv.mkDerivation {
+    name = "gitlab-rake";
+    nativeBuildInputs = [ pkgs.makeWrapper ];
+    dontBuild = true;
+    dontUnpack = true;
+    installPhase = ''
+      mkdir -p $out/bin
+      makeWrapper ${cfg.packages.gitlab.rubyEnv}/bin/rake $out/bin/gitlab-rake \
+          ${concatStrings (mapAttrsToList (name: value: "--set ${name} '${value}' ") gitlabEnv)} \
+          --set PATH '${lib.makeBinPath runtimeDeps}:$PATH' \
+          --set RAKEOPT '-f ${cfg.packages.gitlab}/share/gitlab/Rakefile' \
+          --chdir '${cfg.packages.gitlab}/share/gitlab'
+    '';
+  };
+
+  gitlab-rails = pkgs.stdenv.mkDerivation {
+    name = "gitlab-rails";
+    nativeBuildInputs = [ pkgs.makeWrapper ];
+    dontBuild = true;
+    dontUnpack = true;
+    installPhase = ''
+      mkdir -p $out/bin
+      makeWrapper ${cfg.packages.gitlab.rubyEnv}/bin/rails $out/bin/gitlab-rails \
+          ${concatStrings (mapAttrsToList (name: value: "--set ${name} '${value}' ") gitlabEnv)} \
+          --set PATH '${lib.makeBinPath runtimeDeps}:$PATH' \
+          --chdir '${cfg.packages.gitlab}/share/gitlab'
+    '';
+  };
+
+  extraGitlabRb = pkgs.writeText "extra-gitlab.rb" cfg.extraGitlabRb;
+
+  smtpSettings = pkgs.writeText "gitlab-smtp-settings.rb" ''
+    if Rails.env.production?
+      Rails.application.config.action_mailer.delivery_method = :smtp
+
+      ActionMailer::Base.delivery_method = :smtp
+      ActionMailer::Base.smtp_settings = {
+        address: "${cfg.smtp.address}",
+        port: ${toString cfg.smtp.port},
+        ${optionalString (cfg.smtp.username != null) ''user_name: "${cfg.smtp.username}",''}
+        ${optionalString (cfg.smtp.passwordFile != null) ''password: "@smtpPassword@",''}
+        domain: "${cfg.smtp.domain}",
+        ${optionalString (
+          cfg.smtp.authentication != null
+        ) "authentication: :${cfg.smtp.authentication},"}
+        enable_starttls_auto: ${boolToString cfg.smtp.enableStartTLSAuto},
+        tls: ${boolToString cfg.smtp.tls},
+        ca_file: "${config.security.pki.caBundle}",
+        openssl_verify_mode: '${cfg.smtp.opensslVerifyMode}'
+      }
+    end
+  '';
+
+in
+{
+
+  imports = [
+    (mkRenamedOptionModule [ "services" "gitlab" "stateDir" ] [ "services" "gitlab" "statePath" ])
+    (mkRenamedOptionModule [ "services" "gitlab" "backupPath" ] [ "services" "gitlab" "backup" "path" ])
+    (mkRemovedOptionModule [ "services" "gitlab" "satelliteDir" ] "")
+    (mkRemovedOptionModule [
+      "services"
+      "gitlab"
+      "logrotate"
+      "extraConfig"
+    ] "Modify services.logrotate.settings.gitlab directly instead")
+    (mkRemovedOptionModule [
+      "services"
+      "gitlab"
+      "pagesExtraArgs"
+    ] "Use services.gitlab.pages.settings instead")
+  ];
+
+  options = {
+    services.gitlab = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable the gitlab service.
+        '';
+      };
+
+      packages.gitlab = mkPackageOption pkgs "gitlab" {
+        example = "gitlab-ee";
+      };
+
+      packages.gitlab-shell = mkPackageOption pkgs "gitlab-shell" { };
+
+      packages.gitlab-workhorse = mkPackageOption pkgs "gitlab-workhorse" { };
+
+      packages.gitaly = mkPackageOption pkgs "gitaly" { };
+
+      packages.pages = mkPackageOption pkgs "gitlab-pages" { };
+
+      statePath = mkOption {
+        type = types.str;
+        default = "/var/gitlab/state";
+        description = ''
+          GitLab state directory. Configuration, repositories and
+          logs, among other things, are stored here.
+
+          The directory will be created automatically if it doesn't
+          exist already. Its parent directories must be owned by
+          either `root` or the user set in
+          {option}`services.gitlab.user`.
+        '';
+      };
+
+      extraEnv = mkOption {
+        type = types.attrsOf types.str;
+        default = { };
+        description = ''
+          Additional environment variables for the GitLab environment.
+        '';
+      };
+
+      backup.startAt = mkOption {
+        type = with types; either str (listOf str);
+        default = [ ];
+        example = "03:00";
+        description = ''
+          The time(s) to run automatic backup of GitLab
+          state. Specified in systemd's time format; see
+          {manpage}`systemd.time(7)`.
+        '';
+      };
+
+      backup.path = mkOption {
+        type = types.str;
+        default = cfg.statePath + "/backup";
+        defaultText = literalExpression ''config.${opt.statePath} + "/backup"'';
+        description = "GitLab path for backups.";
+      };
+
+      backup.keepTime = mkOption {
+        type = types.int;
+        default = 0;
+        example = 48;
+        apply = x: x * 60 * 60;
+        description = ''
+          How long to keep the backups around, in
+          hours. `0` means “keep forever”.
+        '';
+      };
+
+      backup.skip = mkOption {
+        type =
+          with types;
+          let
+            value = enum [
+              "db"
+              "uploads"
+              "builds"
+              "artifacts"
+              "lfs"
+              "registry"
+              "pages"
+              "repositories"
+              "tar"
+            ];
+          in
+          either value (listOf value);
+        default = [ ];
+        example = [
+          "artifacts"
+          "lfs"
+        ];
+        apply = x: if isString x then x else concatStringsSep "," x;
+        description = ''
+          Directories to exclude from the backup. The example excludes
+          CI artifacts and LFS objects from the backups. The
+          `tar` option skips the creation of a tar
+          file.
+
+          Refer to <https://docs.gitlab.com/ee/raketasks/backup_restore.html#excluding-specific-directories-from-the-backup>
+          for more information.
+        '';
+      };
+
+      backup.uploadOptions = mkOption {
+        type = types.attrs;
+        default = { };
+        example = literalExpression ''
+          {
+            # Fog storage connection settings, see http://fog.io/storage/
+            connection = {
+              provider = "AWS";
+              region = "eu-north-1";
+              aws_access_key_id = "AKIAXXXXXXXXXXXXXXXX";
+              aws_secret_access_key = { _secret = config.deployment.keys.aws_access_key.path; };
+            };
+
+            # The remote 'directory' to store your backups in.
+            # For S3, this would be the bucket name.
+            remote_directory = "my-gitlab-backups";
+
+            # Use multipart uploads when file size reaches 100MB, see
+            # http://docs.aws.amazon.com/AmazonS3/latest/dev/uploadobjusingmpu.html
+            multipart_chunk_size = 104857600;
+
+            # Turns on AWS Server-Side Encryption with Amazon S3-Managed Keys for backups, this is optional
+            encryption = "AES256";
+
+            # Specifies Amazon S3 storage class to use for backups, this is optional
+            storage_class = "STANDARD";
+          };
+        '';
+        description = ''
+          GitLab automatic upload specification. Tells GitLab to
+          upload the backup to a remote location when done.
+
+          Attributes specified here are added under
+          `production -> backup -> upload` in
+          {file}`config/gitlab.yml`.
+        '';
+      };
+
+      databaseHost = mkOption {
+        type = types.str;
+        default = "";
+        description = ''
+          GitLab database hostname. An empty string means
+          “use local unix socket connection”.
+        '';
+      };
+
+      databasePasswordFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = ''
+          File containing the GitLab database user password.
+
+          This should be a string, not a nix path, since nix paths are
+          copied into the world-readable nix store.
+        '';
+      };
+
+      databaseCreateLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether a database should be automatically created on the
+          local host. Set this to `false` if you plan
+          on provisioning a local database yourself. This has no effect
+          if {option}`services.gitlab.databaseHost` is customized.
+        '';
+      };
+
+      databaseName = mkOption {
+        type = types.str;
+        default = "gitlab";
+        description = "GitLab database name.";
+      };
+
+      databaseUsername = mkOption {
+        type = types.str;
+        default = "gitlab";
+        description = "GitLab database user.";
+      };
+
+      databasePool = mkOption {
+        type = types.int;
+        default = 5;
+        description = "Database connection pool size.";
+      };
+
+      extraDatabaseConfig = mkOption {
+        type = types.attrs;
+        default = { };
+        description = "Extra configuration in config/database.yml.";
+      };
+
+      redisUrl = mkOption {
+        type = types.str;
+        default = "unix:/run/gitlab/redis.sock";
+        example = "redis://localhost:6379/";
+        description = "Redis URL for all GitLab services.";
+      };
+
+      extraGitlabRb = mkOption {
+        type = types.str;
+        default = "";
+        example = ''
+          if Rails.env.production?
+            Rails.application.config.action_mailer.delivery_method = :sendmail
+            ActionMailer::Base.delivery_method = :sendmail
+            ActionMailer::Base.sendmail_settings = {
+              location: "/run/wrappers/bin/sendmail",
+              arguments: "-i -t"
+            }
+          end
+        '';
+        description = ''
+          Extra configuration to be placed in config/extra-gitlab.rb. This can
+          be used to add configuration not otherwise exposed through this module's
+          options.
+        '';
+      };
+
+      host = mkOption {
+        type = types.str;
+        default = config.networking.hostName;
+        defaultText = literalExpression "config.networking.hostName";
+        description = "GitLab host name. Used e.g. for copy-paste URLs.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 8080;
+        description = ''
+          GitLab server port for copy-paste URLs, e.g. 80 or 443 if you're
+          service over https.
+        '';
+      };
+
+      https = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether gitlab prints URLs with https as scheme.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "gitlab";
+        description = "User to run gitlab and all related services.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "gitlab";
+        description = "Group to run gitlab and all related services.";
+      };
+
+      initialRootEmail = mkOption {
+        type = types.str;
+        default = "admin@local.host";
+        description = ''
+          Initial email address of the root account if this is a new install.
+        '';
+      };
+
+      initialRootPasswordFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = ''
+          File containing the initial password of the root account if
+          this is a new install.
+
+          This should be a string, not a nix path, since nix paths are
+          copied into the world-readable nix store.
+        '';
+      };
+
+      registry = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Enable GitLab container registry.";
+        };
+        package = mkOption {
+          type = types.package;
+          default =
+            if versionAtLeast config.system.stateVersion "23.11" then
+              pkgs.gitlab-container-registry
+            else
+              pkgs.distribution;
+          defaultText = literalExpression "pkgs.distribution";
+          description = ''
+            Container registry package to use.
+
+            External container registries such as `pkgs.distribution` are not supported
+            anymore since GitLab 16.0.0.
+          '';
+        };
+        host = mkOption {
+          type = types.str;
+          default = config.services.gitlab.host;
+          defaultText = literalExpression "config.services.gitlab.host";
+          description = "GitLab container registry host name.";
+        };
+        port = mkOption {
+          type = types.port;
+          default = 4567;
+          description = "GitLab container registry port.";
+        };
+        certFile = mkOption {
+          type = types.path;
+          description = "Path to GitLab container registry certificate.";
+        };
+        keyFile = mkOption {
+          type = types.path;
+          description = "Path to GitLab container registry certificate-key.";
+        };
+        defaultForProjects = mkOption {
+          type = types.bool;
+          default = cfg.registry.enable;
+          defaultText = literalExpression "config.${opt.registry.enable}";
+          description = "If GitLab container registry should be enabled by default for projects.";
+        };
+        issuer = mkOption {
+          type = types.str;
+          default = "gitlab-issuer";
+          description = "GitLab container registry issuer.";
+        };
+        serviceName = mkOption {
+          type = types.str;
+          default = "container_registry";
+          description = "GitLab container registry service name.";
+        };
+        externalAddress = mkOption {
+          type = types.str;
+          default = "";
+          description = "External address used to access registry from the internet";
+        };
+        externalPort = mkOption {
+          type = types.port;
+          description = "External port used to access registry from the internet";
+        };
+      };
+
+      smtp = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Enable gitlab mail delivery over SMTP.";
+        };
+
+        address = mkOption {
+          type = types.str;
+          default = "localhost";
+          description = "Address of the SMTP server for GitLab.";
+        };
+
+        port = mkOption {
+          type = types.port;
+          default = 25;
+          description = "Port of the SMTP server for GitLab.";
+        };
+
+        username = mkOption {
+          type = with types; nullOr str;
+          default = null;
+          description = "Username of the SMTP server for GitLab.";
+        };
+
+        passwordFile = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = ''
+            File containing the password of the SMTP server for GitLab.
+
+            This should be a string, not a nix path, since nix paths
+            are copied into the world-readable nix store.
+          '';
+        };
+
+        domain = mkOption {
+          type = types.str;
+          default = "localhost";
+          description = "HELO domain to use for outgoing mail.";
+        };
+
+        authentication = mkOption {
+          type = with types; nullOr str;
+          default = null;
+          description = "Authentication type to use, see <http://api.rubyonrails.org/classes/ActionMailer/Base.html>";
+        };
+
+        enableStartTLSAuto = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Whether to try to use StartTLS.";
+        };
+
+        tls = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Whether to use TLS wrapper-mode.";
+        };
+
+        opensslVerifyMode = mkOption {
+          type = types.str;
+          default = "peer";
+          description = "How OpenSSL checks the certificate, see <http://api.rubyonrails.org/classes/ActionMailer/Base.html>";
+        };
+      };
+
+      pages.enable = mkEnableOption "the GitLab Pages service";
+
+      pages.settings = mkOption {
+        example = literalExpression ''
+          {
+            pages-domain = "example.com";
+            auth-client-id = "generated-id-xxxxxxx";
+            auth-client-secret = { _secret = "/var/keys/auth-client-secret"; };
+            auth-redirect-uri = "https://projects.example.com/auth";
+            auth-secret = { _secret = "/var/keys/auth-secret"; };
+            auth-server = "https://gitlab.example.com";
+          }
+        '';
+
+        description = ''
+          Configuration options to set in the GitLab Pages config
+          file.
+
+          Options containing secret data should be set to an attribute
+          set containing the attribute `_secret` - a string pointing
+          to a file containing the value the option should be set
+          to. See the example to get a better picture of this: in the
+          resulting configuration file, the `auth-client-secret` and
+          `auth-secret` keys will be set to the contents of the
+          {file}`/var/keys/auth-client-secret` and
+          {file}`/var/keys/auth-secret` files respectively.
+        '';
+
+        type = types.submodule {
+          freeformType =
+            with types;
+            attrsOf (
+              nullOr (oneOf [
+                str
+                int
+                bool
+                attrs
+              ])
+            );
+
+          options = {
+            listen-http = mkOption {
+              type = with types; listOf str;
+              apply = x: if x == [ ] then null else lib.concatStringsSep "," x;
+              default = [ ];
+              description = ''
+                The address(es) to listen on for HTTP requests.
+              '';
+            };
+
+            listen-https = mkOption {
+              type = with types; listOf str;
+              apply = x: if x == [ ] then null else lib.concatStringsSep "," x;
+              default = [ ];
+              description = ''
+                The address(es) to listen on for HTTPS requests.
+              '';
+            };
+
+            listen-proxy = mkOption {
+              type = with types; listOf str;
+              apply = x: if x == [ ] then null else lib.concatStringsSep "," x;
+              default = [ "127.0.0.1:8090" ];
+              description = ''
+                The address(es) to listen on for proxy requests.
+              '';
+            };
+
+            artifacts-server = mkOption {
+              type = with types; nullOr str;
+              default = "http${optionalString cfg.https "s"}://${cfg.host}/api/v4";
+              defaultText = "http(s)://<services.gitlab.host>/api/v4";
+              example = "https://gitlab.example.com/api/v4";
+              description = ''
+                API URL to proxy artifact requests to.
+              '';
+            };
+
+            gitlab-server = mkOption {
+              type = with types; nullOr str;
+              default = "http${optionalString cfg.https "s"}://${cfg.host}";
+              defaultText = "http(s)://<services.gitlab.host>";
+              example = "https://gitlab.example.com";
+              description = ''
+                Public GitLab server URL.
+              '';
+            };
+
+            internal-gitlab-server = mkOption {
+              type = with types; nullOr str;
+              default = null;
+              defaultText = "http(s)://<services.gitlab.host>";
+              example = "https://gitlab.example.internal";
+              description = ''
+                Internal GitLab server used for API requests, useful
+                if you want to send that traffic over an internal load
+                balancer. By default, the value of
+                `services.gitlab.pages.settings.gitlab-server` is
+                used.
+              '';
+            };
+
+            api-secret-key = mkOption {
+              type = with types; nullOr str;
+              default = "${cfg.statePath}/gitlab_pages_secret";
+              internal = true;
+              description = ''
+                File with secret key used to authenticate with the
+                GitLab API.
+              '';
+            };
+
+            pages-domain = mkOption {
+              type = with types; nullOr str;
+              example = "example.com";
+              description = ''
+                The domain to serve static pages on.
+              '';
+            };
+
+            pages-root = mkOption {
+              type = types.str;
+              default = "${gitlabConfig.production.shared.path}/pages";
+              defaultText = literalExpression ''config.${opt.extraConfig}.production.shared.path + "/pages"'';
+              description = ''
+                The directory where pages are stored.
+              '';
+            };
+          };
+        };
+      };
+
+      secrets.secretFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = ''
+          A file containing the secret used to encrypt variables in
+          the DB. If you change or lose this key you will be unable to
+          access variables stored in database.
+
+          Make sure the secret is at least 32 characters and all random,
+          no regular words or you'll be exposed to dictionary attacks.
+
+          This should be a string, not a nix path, since nix paths are
+          copied into the world-readable nix store.
+        '';
+      };
+
+      secrets.dbFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = ''
+          A file containing the secret used to encrypt variables in
+          the DB. If you change or lose this key you will be unable to
+          access variables stored in database.
+
+          Make sure the secret is at least 32 characters and all random,
+          no regular words or you'll be exposed to dictionary attacks.
+
+          This should be a string, not a nix path, since nix paths are
+          copied into the world-readable nix store.
+        '';
+      };
+
+      secrets.otpFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = ''
+          A file containing the secret used to encrypt secrets for OTP
+          tokens. If you change or lose this key, users which have 2FA
+          enabled for login won't be able to login anymore.
+
+          Make sure the secret is at least 32 characters and all random,
+          no regular words or you'll be exposed to dictionary attacks.
+
+          This should be a string, not a nix path, since nix paths are
+          copied into the world-readable nix store.
+        '';
+      };
+
+      secrets.jwsFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = ''
+          A file containing the secret used to encrypt session
+          keys. If you change or lose this key, users will be
+          disconnected.
+
+          Make sure the secret is an RSA private key in PEM format. You can
+          generate one with
+
+          openssl genrsa 2048
+
+          This should be a string, not a nix path, since nix paths are
+          copied into the world-readable nix store.
+        '';
+      };
+
+      secrets.activeRecordPrimaryKeyFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = ''
+          A file containing the secret used to encrypt some rails data
+          in the DB. This should not be the same as `services.gitlab.secrets.activeRecordDeterministicKeyFile`!
+
+          Make sure the secret is at ideally 32 characters and all random,
+          no regular words or you'll be exposed to dictionary attacks.
+
+          This should be a string, not a nix path, since nix paths are
+          copied into the world-readable nix store.
+        '';
+      };
+
+      secrets.activeRecordDeterministicKeyFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = ''
+          A file containing the secret used to encrypt some rails data in a deterministic way
+          in the DB. This should not be the same as `services.gitlab.secrets.activeRecordPrimaryKeyFile`!
+
+          Make sure the secret is at ideally 32 characters and all random,
+          no regular words or you'll be exposed to dictionary attacks.
+
+          This should be a string, not a nix path, since nix paths are
+          copied into the world-readable nix store.
+        '';
+      };
+
+      secrets.activeRecordSaltFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        description = ''
+          A file containing the salt for active record encryption in the DB.
+
+          Make sure the secret is at ideally 32 characters and all random,
+          no regular words or you'll be exposed to dictionary attacks.
+
+          This should be a string, not a nix path, since nix paths are
+          copied into the world-readable nix store.
+        '';
+      };
+
+      extraShellConfig = mkOption {
+        type = types.attrs;
+        default = { };
+        description = "Extra configuration to merge into shell-config.yml";
+      };
+
+      puma.workers = mkOption {
+        type = types.int;
+        default = 2;
+        apply = x: toString x;
+        description = ''
+          The number of worker processes Puma should spawn. This
+          controls the amount of parallel Ruby code can be
+          executed. GitLab recommends `Number of CPU cores - 1`, but at least two.
+
+          ::: {.note}
+          Each worker consumes quite a bit of memory, so
+          be careful when increasing this.
+          :::
+        '';
+      };
+
+      puma.threadsMin = mkOption {
+        type = types.int;
+        default = 0;
+        apply = x: toString x;
+        description = ''
+          The minimum number of threads Puma should use per
+          worker.
+
+          ::: {.note}
+          Each thread consumes memory and contributes to Global VM
+          Lock contention, so be careful when increasing this.
+          :::
+        '';
+      };
+
+      puma.threadsMax = mkOption {
+        type = types.int;
+        default = 4;
+        apply = x: toString x;
+        description = ''
+          The maximum number of threads Puma should use per
+          worker. This limits how many threads Puma will automatically
+          spawn in response to requests. In contrast to workers,
+          threads will never be able to run Ruby code in parallel, but
+          give higher IO parallelism.
+
+          ::: {.note}
+          Each thread consumes memory and contributes to Global VM
+          Lock contention, so be careful when increasing this.
+          :::
+        '';
+      };
+
+      sidekiq.concurrency = mkOption {
+        type = with types; nullOr int;
+        default = null;
+        description = ''
+          How many processor threads to use for processing sidekiq background job queues. When null, the GitLab default is used.
+
+          See <https://docs.gitlab.com/ee/administration/sidekiq/extra_sidekiq_processes.html#manage-thread-counts-explicitly> for details.
+        '';
+      };
+
+      sidekiq.memoryKiller.enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether the Sidekiq MemoryKiller should be turned
+          on. MemoryKiller kills Sidekiq when its memory consumption
+          exceeds a certain limit.
+
+          See <https://docs.gitlab.com/ee/administration/operations/sidekiq_memory_killer.html>
+          for details.
+        '';
+      };
+
+      sidekiq.memoryKiller.maxMemory = mkOption {
+        type = types.int;
+        default = 2000;
+        apply = x: toString (x * 1024);
+        description = ''
+          The maximum amount of memory, in MiB, a Sidekiq worker is
+          allowed to consume before being killed.
+        '';
+      };
+
+      sidekiq.memoryKiller.graceTime = mkOption {
+        type = types.int;
+        default = 900;
+        apply = x: toString x;
+        description = ''
+          The time MemoryKiller waits after noticing excessive memory
+          consumption before killing Sidekiq.
+        '';
+      };
+
+      sidekiq.memoryKiller.shutdownWait = mkOption {
+        type = types.int;
+        default = 30;
+        apply = x: toString x;
+        description = ''
+          The time allowed for all jobs to finish before Sidekiq is
+          killed forcefully.
+        '';
+      };
+
+      logrotate = {
+        enable = mkOption {
+          type = types.bool;
+          default = true;
+          description = ''
+            Enable rotation of log files.
+          '';
+        };
+
+        frequency = mkOption {
+          type = types.str;
+          default = "daily";
+          description = "How often to rotate the logs.";
+        };
+
+        keep = mkOption {
+          type = types.int;
+          default = 30;
+          description = "How many rotations to keep.";
+        };
+      };
+
+      workhorse.config = mkOption {
+        type = toml.type;
+        default = { };
+        example = literalExpression ''
+          {
+            object_storage.provider = "AWS";
+            object_storage.s3 = {
+              aws_access_key_id = "AKIAXXXXXXXXXXXXXXXX";
+              aws_secret_access_key = { _secret = "/var/keys/aws_secret_access_key"; };
+            };
+          };
+        '';
+        description = ''
+          Configuration options to add to Workhorse's configuration
+          file.
+
+          See
+          <https://gitlab.com/gitlab-org/gitlab/-/blob/master/workhorse/config.toml.example>
+          and
+          <https://docs.gitlab.com/ee/development/workhorse/configuration.html>
+          for examples and option documentation.
+
+          Options containing secret data should be set to an attribute
+          set containing the attribute `_secret` - a string pointing
+          to a file containing the value the option should be set
+          to. See the example to get a better picture of this: in the
+          resulting configuration file, the
+          `object_storage.s3.aws_secret_access_key` key will be set to
+          the contents of the {file}`/var/keys/aws_secret_access_key`
+          file.
+        '';
+      };
+
+      extraConfig = mkOption {
+        type = yaml.type;
+        default = { };
+        example = literalExpression ''
+          {
+            gitlab = {
+              default_projects_features = {
+                builds = false;
+              };
+            };
+            omniauth = {
+              enabled = true;
+              auto_sign_in_with_provider = "openid_connect";
+              allow_single_sign_on = ["openid_connect"];
+              block_auto_created_users = false;
+              providers = [
+                {
+                  name = "openid_connect";
+                  label = "OpenID Connect";
+                  args = {
+                    name = "openid_connect";
+                    scope = ["openid" "profile"];
+                    response_type = "code";
+                    issuer = "https://keycloak.example.com/auth/realms/My%20Realm";
+                    discovery = true;
+                    client_auth_method = "query";
+                    uid_field = "preferred_username";
+                    client_options = {
+                      identifier = "gitlab";
+                      secret = { _secret = "/var/keys/gitlab_oidc_secret"; };
+                      redirect_uri = "https://git.example.com/users/auth/openid_connect/callback";
+                    };
+                  };
+                }
+              ];
+            };
+          };
+        '';
+        description = ''
+          Extra options to be added under
+          `production` in
+          {file}`config/gitlab.yml`, as a nix attribute
+          set.
+
+          Options containing secret data should be set to an attribute
+          set containing the attribute `_secret` - a
+          string pointing to a file containing the value the option
+          should be set to. See the example to get a better picture of
+          this: in the resulting
+          {file}`config/gitlab.yml` file, the
+          `production.omniauth.providers[0].args.client_options.secret`
+          key will be set to the contents of the
+          {file}`/var/keys/gitlab_oidc_secret` file.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    warnings = [
+      (mkIf
+        (
+          cfg.registry.enable
+          && versionAtLeast (getVersion cfg.packages.gitlab) "16.0.0"
+          && cfg.registry.package == pkgs.distribution
+        )
+        ''
+          Support for container registries other than gitlab-container-registry has ended since GitLab 16.0.0 and is scheduled for removal in a future release.
+          Please back up your data and migrate to the gitlab-container-registry package.''
+      )
+      (mkIf
+        (
+          versionAtLeast (getVersion cfg.packages.gitlab) "16.2.0"
+          && versionOlder (getVersion cfg.packages.gitlab) "16.5.0"
+        )
+        ''
+          GitLab instances created or updated between versions [15.11.0, 15.11.2] have an incorrect database schema.
+          Check the upstream documentation for a workaround: https://docs.gitlab.com/ee/update/versions/gitlab_16_changes.html#undefined-column-error-upgrading-to-162-or-later''
+      )
+    ];
+
+    assertions = [
+      {
+        assertion = databaseActuallyCreateLocally -> (cfg.user == cfg.databaseUsername);
+        message = ''For local automatic database provisioning (services.gitlab.databaseCreateLocally == true) with peer authentication (services.gitlab.databaseHost == "") to work services.gitlab.user and services.gitlab.databaseUsername must be identical.'';
+      }
+      {
+        assertion = (cfg.databaseHost != "") -> (cfg.databasePasswordFile != null);
+        message = "When services.gitlab.databaseHost is customized, services.gitlab.databasePasswordFile must be set!";
+      }
+      {
+        assertion = cfg.initialRootPasswordFile != null;
+        message = "services.gitlab.initialRootPasswordFile must be set!";
+      }
+      {
+        assertion = cfg.secrets.secretFile != null;
+        message = "services.gitlab.secrets.secretFile must be set!";
+      }
+      {
+        assertion = cfg.secrets.dbFile != null;
+        message = "services.gitlab.secrets.dbFile must be set!";
+      }
+      {
+        assertion = cfg.secrets.otpFile != null;
+        message = "services.gitlab.secrets.otpFile must be set!";
+      }
+      {
+        assertion = cfg.secrets.jwsFile != null;
+        message = "services.gitlab.secrets.jwsFile must be set!";
+      }
+      {
+        assertion = cfg.secrets.activeRecordPrimaryKeyFile != null;
+        message = "services.gitlab.secrets.activeRecordPrimaryKeyFile must be set!";
+      }
+      {
+        assertion = cfg.secrets.activeRecordDeterministicKeyFile != null;
+        message = "services.gitlab.secrets.activeRecordDeterministicKeyFile must be set!";
+      }
+      {
+        assertion = cfg.secrets.activeRecordSaltFile != null;
+        message = "services.gitlab.secrets.activeRecordSaltFile must be set!";
+      }
+      {
+        assertion = versionAtLeast postgresqlPackage.version "16";
+        message = "PostgreSQL >= 16 is required to run GitLab 18. Follow the instructions in the manual section for upgrading PostgreSQL here: https://nixos.org/manual/nixos/stable/index.html#module-services-postgres-upgrading";
+      }
+    ];
+
+    environment.systemPackages = [
+      gitlab-rake
+      gitlab-rails
+      cfg.packages.gitlab-shell
+    ];
+
+    systemd.slices.system-gitlab = {
+      description = "GitLab DevOps Platform Slice";
+      documentation = [ "https://docs.gitlab.com/" ];
+    };
+
+    systemd.targets.gitlab = {
+      description = "Common target for all GitLab services.";
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    # Redis is required for the sidekiq queue runner.
+    services.redis.servers.gitlab = {
+      enable = mkDefault true;
+      user = mkDefault cfg.user;
+      unixSocket = mkDefault "/run/gitlab/redis.sock";
+      unixSocketPerm = mkDefault 770;
+    };
+
+    # We use postgres as the main data store.
+    services.postgresql = optionalAttrs databaseActuallyCreateLocally {
+      enable = true;
+      ensureUsers = singleton { name = cfg.databaseUsername; };
+    };
+
+    # Enable rotation of log files
+    services.logrotate = {
+      enable = cfg.logrotate.enable;
+      settings = {
+        gitlab = {
+          files = "${cfg.statePath}/log/*.log";
+          su = "${cfg.user} ${cfg.group}";
+          frequency = cfg.logrotate.frequency;
+          rotate = cfg.logrotate.keep;
+          copytruncate = true;
+          compress = true;
+        };
+      };
+    };
+
+    # The postgresql module doesn't currently support concepts like
+    # objects owners and extensions; for now we tack on what's needed
+    # here.
+    systemd.services.gitlab-postgresql =
+      let
+        pgsql = config.services.postgresql;
+      in
+      mkIf databaseActuallyCreateLocally {
+        after = [ "postgresql.target" ];
+        bindsTo = [ "postgresql.target" ];
+        wantedBy = [ "gitlab.target" ];
+        partOf = [ "gitlab.target" ];
+        path = [
+          pgsql.package
+          pkgs.util-linux
+        ];
+        script = ''
+          set -eu
+
+          PSQL() {
+              psql --port=${toString pgsql.settings.port} "$@"
+          }
+
+          PSQL -tAc "SELECT 1 FROM pg_database WHERE datname = '${cfg.databaseName}'" | grep -q 1 || PSQL -tAc 'CREATE DATABASE "${cfg.databaseName}" OWNER "${cfg.databaseUsername}"'
+          current_owner=$(PSQL -tAc "SELECT pg_catalog.pg_get_userbyid(datdba) FROM pg_catalog.pg_database WHERE datname = '${cfg.databaseName}'")
+          if [[ "$current_owner" != "${cfg.databaseUsername}" ]]; then
+              PSQL -tAc 'ALTER DATABASE "${cfg.databaseName}" OWNER TO "${cfg.databaseUsername}"'
+              if [[ -e "${config.services.postgresql.dataDir}/.reassigning_${cfg.databaseName}" ]]; then
+                  echo "Reassigning ownership of database ${cfg.databaseName} to user ${cfg.databaseUsername} failed on last boot. Failing..."
+                  exit 1
+              fi
+              touch "${config.services.postgresql.dataDir}/.reassigning_${cfg.databaseName}"
+              PSQL "${cfg.databaseName}" -tAc "REASSIGN OWNED BY \"$current_owner\" TO \"${cfg.databaseUsername}\""
+              rm "${config.services.postgresql.dataDir}/.reassigning_${cfg.databaseName}"
+          fi
+          PSQL '${cfg.databaseName}' -tAc "CREATE EXTENSION IF NOT EXISTS pg_trgm"
+          PSQL '${cfg.databaseName}' -tAc "CREATE EXTENSION IF NOT EXISTS btree_gist;"
+        '';
+
+        serviceConfig = {
+          Slice = "system-gitlab.slice";
+          User = pgsql.superUser;
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+      };
+
+    systemd.services.gitlab-registry-cert = optionalAttrs cfg.registry.enable {
+      path = with pkgs; [ openssl ];
+
+      script = ''
+        mkdir -p $(dirname ${cfg.registry.keyFile})
+        mkdir -p $(dirname ${cfg.registry.certFile})
+        openssl req -nodes -newkey rsa:4096 -keyout ${cfg.registry.keyFile} -out /tmp/registry-auth.csr -subj "/CN=${cfg.registry.issuer}"
+        openssl x509 -in /tmp/registry-auth.csr -out ${cfg.registry.certFile} -req -signkey ${cfg.registry.keyFile} -days 3650
+        chown ${cfg.user}:${cfg.group} $(dirname ${cfg.registry.keyFile})
+        chown ${cfg.user}:${cfg.group} $(dirname ${cfg.registry.certFile})
+        chown ${cfg.user}:${cfg.group} ${cfg.registry.keyFile}
+        chown ${cfg.user}:${cfg.group} ${cfg.registry.certFile}
+      '';
+
+      unitConfig = {
+        ConditionPathExists = "!${cfg.registry.certFile}";
+      };
+      serviceConfig = {
+        Type = "oneshot";
+        Slice = "system-gitlab.slice";
+      };
+    };
+
+    # Ensure Docker Registry launches after the certificate generation job
+    systemd.services.docker-registry = optionalAttrs cfg.registry.enable {
+      wants = [ "gitlab-registry-cert.service" ];
+      after = [ "gitlab-registry-cert.service" ];
+    };
+
+    # Enable Docker Registry, if GitLab-Container Registry is enabled
+    services.dockerRegistry = optionalAttrs cfg.registry.enable {
+      enable = true;
+      enableDelete = true; # This must be true, otherwise GitLab won't manage it correctly
+      package = cfg.registry.package;
+      port = cfg.registry.port;
+      extraConfig = {
+        auth.token = {
+          realm = "http${optionalString (cfg.https == true) "s"}://${cfg.host}/jwt/auth";
+          service = cfg.registry.serviceName;
+          issuer = cfg.registry.issuer;
+          rootcertbundle = cfg.registry.certFile;
+        };
+      };
+    };
+
+    # Use postfix to send out mails.
+    services.postfix.enable = mkDefault (cfg.smtp.enable && cfg.smtp.address == "localhost");
+
+    users.users.${cfg.user} = {
+      group = cfg.group;
+      home = "${cfg.statePath}/home";
+      shell = "${pkgs.bash}/bin/bash";
+      uid = config.ids.uids.gitlab;
+    };
+
+    users.groups.${cfg.group}.gid = config.ids.gids.gitlab;
+
+    systemd.tmpfiles.rules = [
+      "d /run/gitlab 0755 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabEnv.HOME} 0750 ${cfg.user} ${cfg.group} -"
+      "z ${gitlabEnv.HOME}/.ssh/authorized_keys 0600 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.backup.path} 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath} 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/builds 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/config 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/db 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/log 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/repositories 2770 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/shell 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/tmp 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/tmp/pids 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/tmp/sockets 0750 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/uploads 0700 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/custom_hooks 0700 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/custom_hooks/pre-receive.d 0700 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/custom_hooks/post-receive.d 0700 ${cfg.user} ${cfg.group} -"
+      "d ${cfg.statePath}/custom_hooks/update.d 0700 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabConfig.production.shared.path} 0750 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabConfig.production.shared.path}/artifacts 0750 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabConfig.production.shared.path}/lfs-objects 0750 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabConfig.production.shared.path}/packages 0750 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabConfig.production.shared.path}/pages 0750 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabConfig.production.shared.path}/registry 0750 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabConfig.production.shared.path}/terraform_state 0750 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabConfig.production.shared.path}/ci_secure_files 0750 ${cfg.user} ${cfg.group} -"
+      "d ${gitlabConfig.production.shared.path}/external-diffs 0750 ${cfg.user} ${cfg.group} -"
+      "L+ /run/gitlab/config - - - - ${cfg.statePath}/config"
+      "L+ /run/gitlab/log - - - - ${cfg.statePath}/log"
+      "L+ /run/gitlab/tmp - - - - ${cfg.statePath}/tmp"
+      "L+ /run/gitlab/uploads - - - - ${cfg.statePath}/uploads"
+
+      "L+ /run/gitlab/shell-config.yml - - - - ${pkgs.writeText "config.yml" (builtins.toJSON gitlabShellConfig)}"
+    ];
+
+    systemd.services.gitlab-config = {
+      wantedBy = [ "gitlab.target" ];
+      partOf = [ "gitlab.target" ];
+      path = [
+        git
+      ]
+      ++ (with pkgs; [
+        jq
+        openssl
+        replace-secret
+      ]);
+      serviceConfig = {
+        Type = "oneshot";
+        User = cfg.user;
+        Group = cfg.group;
+        TimeoutSec = "infinity";
+        Restart = "on-failure";
+        WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
+        Slice = "system-gitlab.slice";
+        RemainAfterExit = true;
+
+        ExecStartPre =
+          let
+            preStartFullPrivileges = ''
+              set -o errexit -o pipefail -o nounset
+              shopt -s dotglob nullglob inherit_errexit
+
+              chown --no-dereference '${cfg.user}':'${cfg.group}' '${cfg.statePath}'/*
+              if [[ -n "$(ls -A '${cfg.statePath}'/config/)" ]]; then
+                chown --no-dereference '${cfg.user}':'${cfg.group}' '${cfg.statePath}'/config/*
+              fi
+            '';
+          in
+          "+${pkgs.writeShellScript "gitlab-pre-start-full-privileges" preStartFullPrivileges}";
+
+        ExecStart = pkgs.writeShellScript "gitlab-config" ''
+          set -o errexit -o pipefail -o nounset
+          shopt -s inherit_errexit
+
+          umask u=rwx,g=rx,o=
+
+          cp -f ${cfg.packages.gitlab}/share/gitlab/VERSION ${cfg.statePath}/VERSION
+          rm -rf ${cfg.statePath}/db/*
+          rm -f ${cfg.statePath}/lib
+          find '${cfg.statePath}/config/' -maxdepth 1 -mindepth 1 -type d -execdir rm -rf {} \;
+          cp -rf --no-preserve=mode ${cfg.packages.gitlab}/share/gitlab/config.dist/* ${cfg.statePath}/config
+          cp -rf --no-preserve=mode ${cfg.packages.gitlab}/share/gitlab/db/* ${cfg.statePath}/db
+          ln -sf ${extraGitlabRb} ${cfg.statePath}/config/initializers/extra-gitlab.rb
+          ln -sf ${cableYml} ${cfg.statePath}/config/cable.yml
+          ln -sf ${resqueYml} ${cfg.statePath}/config/resque.yml
+
+          ${cfg.packages.gitlab-shell}/support/make_necessary_dirs
+
+          ${optionalString cfg.smtp.enable ''
+            install -m u=rw ${smtpSettings} ${cfg.statePath}/config/initializers/smtp_settings.rb
+            ${optionalString (cfg.smtp.passwordFile != null) ''
+              replace-secret '@smtpPassword@' '${cfg.smtp.passwordFile}' '${cfg.statePath}/config/initializers/smtp_settings.rb'
+            ''}
+          ''}
+
+          (
+            umask u=rwx,g=,o=
+
+            openssl rand -hex 32 > ${cfg.statePath}/gitlab_shell_secret
+            ${optionalString cfg.pages.enable ''
+              openssl rand -base64 32 > ${cfg.pages.settings.api-secret-key}
+            ''}
+
+            rm -f '${cfg.statePath}/config/database.yml'
+
+            ${lib.optionalString (cfg.databasePasswordFile != null) ''
+              db_password="$(<'${cfg.databasePasswordFile}')"
+              export db_password
+
+              if [[ -z "$db_password" ]]; then
+                >&2 echo "Database password was an empty string!"
+                exit 1
+              fi
+            ''}
+
+            # GitLab expects the `production.main` section to be the first entry in the file.
+            jq <${pkgs.writeText "database.yml" (builtins.toJSON databaseConfig)} '{
+              production: [
+                ${
+                  lib.optionalString (cfg.databasePasswordFile != null) (
+                    builtins.concatStringsSep "\n      " (
+                      [
+                        ".production${lib.optionalString (gitlabVersionAtLeast "15.0") ".main"}.password = $ENV.db_password"
+                      ]
+                      ++ lib.optional (gitlabVersionAtLeast "15.9") "| .production.ci.password = $ENV.db_password"
+                      ++ [ "|" ]
+                    )
+                  )
+                } .production
+                | to_entries[]
+              ]
+              | sort_by(.key)
+              | reverse
+              | from_entries
+            }' >'${cfg.statePath}/config/database.yml'
+
+            ${utils.genJqSecretsReplacementSnippet gitlabConfig "${cfg.statePath}/config/gitlab.yml"}
+
+            rm -f '${cfg.statePath}/config/secrets.yml'
+
+            secret="$(<'${cfg.secrets.secretFile}')"
+            db="$(<'${cfg.secrets.dbFile}')"
+            otp="$(<'${cfg.secrets.otpFile}')"
+            jws="$(<'${cfg.secrets.jwsFile}')"
+            arprimary="$(<'${cfg.secrets.activeRecordPrimaryKeyFile}')"
+            ardeterministic="$(<'${cfg.secrets.activeRecordDeterministicKeyFile}')"
+            arsalt="$(<'${cfg.secrets.activeRecordSaltFile}')"
+            export secret db otp jws arprimary ardeterministic arsalt
+            jq -n '{production: {secret_key_base: $ENV.secret,
+                    otp_key_base: $ENV.otp,
+                    db_key_base: $ENV.db,
+                    openid_connect_signing_key: $ENV.jws,
+                    active_record_encryption_primary_key: $ENV.arprimary,
+                    active_record_encryption_deterministic_key: $ENV.ardeterministic,
+                    active_record_encryption_key_derivation_salt: $ENV.arsalt}}' \
+               > '${cfg.statePath}/config/secrets.yml'
+          )
+
+          # We remove potentially broken links to old gitlab-shell versions
+          rm -Rf ${cfg.statePath}/repositories/**/*.git/hooks
+
+          git config --global core.autocrlf "input"
+        '';
+      };
+    };
+
+    systemd.services.gitlab-db-config = {
+      after = [
+        "gitlab-config.service"
+        "gitlab-postgresql.target"
+        "postgresql.target"
+      ];
+      wants =
+        optional (cfg.databaseHost == "") "postgresql.target"
+        ++ optional databaseActuallyCreateLocally "gitlab-postgresql.target";
+      bindsTo = [ "gitlab-config.service" ];
+      wantedBy = [ "gitlab.target" ];
+      partOf = [ "gitlab.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        User = cfg.user;
+        Group = cfg.group;
+        TimeoutSec = "infinity";
+        Restart = "on-failure";
+        WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
+        Slice = "system-gitlab.slice";
+        RemainAfterExit = true;
+
+        ExecStart = pkgs.writeShellScript "gitlab-db-config" ''
+          set -o errexit -o pipefail -o nounset
+          shopt -s inherit_errexit
+          umask u=rwx,g=rx,o=
+
+          initial_root_password="$(<'${cfg.initialRootPasswordFile}')"
+          ${gitlab-rake}/bin/gitlab-rake gitlab:db:configure GITLAB_ROOT_PASSWORD="$initial_root_password" \
+                                                             GITLAB_ROOT_EMAIL='${cfg.initialRootEmail}' > /dev/null
+        '';
+      };
+    };
+
+    systemd.services.gitlab-sidekiq = {
+      after = [
+        "network.target"
+        "redis-gitlab.service"
+        "postgresql.target"
+        "gitlab-config.service"
+        "gitlab-db-config.service"
+      ];
+      bindsTo = [
+        "gitlab-config.service"
+        "gitlab-db-config.service"
+      ];
+      wants = [ "redis-gitlab.service" ] ++ optional (cfg.databaseHost == "") "postgresql.target";
+      wantedBy = [ "gitlab.target" ];
+      partOf = [ "gitlab.target" ];
+      environment =
+        gitlabEnv
+        // (optionalAttrs cfg.sidekiq.memoryKiller.enable {
+          SIDEKIQ_MEMORY_KILLER_MAX_RSS = cfg.sidekiq.memoryKiller.maxMemory;
+          SIDEKIQ_MEMORY_KILLER_GRACE_TIME = cfg.sidekiq.memoryKiller.graceTime;
+          SIDEKIQ_MEMORY_KILLER_SHUTDOWN_WAIT = cfg.sidekiq.memoryKiller.shutdownWait;
+        });
+      path = [
+        git
+      ]
+      ++ (with pkgs; [
+        postgresqlPackage
+        ruby
+        openssh
+        nodejs
+        gnupg
+
+        # We currently use the bundled sidekiq, if we use upstream sidekiq again, this needs to include the version
+        "${cfg.packages.gitlab}/share/gitlab/vendor/gems/sidekiq"
+
+        # Needed for GitLab project imports
+        gnutar
+        gzip
+
+        procps # Sidekiq MemoryKiller
+      ]);
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        TimeoutSec = "infinity";
+        Restart = "always";
+        WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
+        Slice = "system-gitlab.slice";
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            "${cfg.packages.gitlab}/share/gitlab/bin/sidekiq-cluster"
+            "*" # all queue groups
+          ]
+          ++ lib.optionals (cfg.sidekiq.concurrency != null) [
+            "--concurrency"
+            (toString cfg.sidekiq.concurrency)
+          ]
+          ++ [
+            "--environment"
+            "production"
+            "--require"
+            "."
+          ]
+        );
+      };
+    };
+
+    systemd.services.gitaly = {
+      after = [
+        "network.target"
+        "gitlab-config.service"
+      ];
+      bindsTo = [ "gitlab-config.service" ];
+      wantedBy = [ "gitlab.target" ];
+      partOf = [ "gitlab.target" ];
+      path = [
+        git
+      ]
+      ++ (with pkgs; [
+        openssh
+        gzip
+        bzip2
+      ]);
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        TimeoutSec = "infinity";
+        Restart = "on-failure";
+        WorkingDirectory = gitlabEnv.HOME;
+        RuntimeDirectory = "gitaly";
+        Slice = "system-gitlab.slice";
+        ExecStart = "${cfg.packages.gitaly}/bin/gitaly ${gitalyToml}";
+      };
+    };
+
+    services.gitlab.pages.settings = {
+      api-secret-key = "${cfg.statePath}/gitlab_pages_secret";
+    };
+
+    systemd.services.gitlab-pages =
+      let
+        filteredConfig = filterAttrs (_: v: v != null) cfg.pages.settings;
+        isSecret = v: isAttrs v && v ? _secret && isString v._secret;
+        mkPagesKeyValue = lib.generators.toKeyValue {
+          mkKeyValue = lib.flip lib.generators.mkKeyValueDefault "=" {
+            mkValueString =
+              v:
+              if isInt v then
+                toString v
+              else if isString v then
+                v
+              else if true == v then
+                "true"
+              else if false == v then
+                "false"
+              else if isSecret v then
+                builtins.hashString "sha256" v._secret
+              else
+                throw "unsupported type ${builtins.typeOf v}: ${(lib.generators.toPretty { }) v}";
+          };
+        };
+        secretPaths = lib.catAttrs "_secret" (lib.collect isSecret filteredConfig);
+        mkSecretReplacement = file: ''
+          replace-secret ${
+            lib.escapeShellArgs [
+              (builtins.hashString "sha256" file)
+              file
+              "/run/gitlab-pages/gitlab-pages.conf"
+            ]
+          }
+        '';
+        secretReplacements = lib.concatMapStrings mkSecretReplacement secretPaths;
+        configFile = pkgs.writeText "gitlab-pages.conf" (mkPagesKeyValue filteredConfig);
+      in
+      mkIf cfg.pages.enable {
+        description = "GitLab static pages daemon";
+        after = [
+          "network.target"
+          "gitlab-config.service"
+          "gitlab.service"
+        ];
+        bindsTo = [
+          "gitlab-config.service"
+          "gitlab.service"
+        ];
+        wantedBy = [ "gitlab.target" ];
+        partOf = [ "gitlab.target" ];
+
+        path = with pkgs; [
+          unzip
+          replace-secret
+        ];
+
+        serviceConfig = {
+          Type = "simple";
+          TimeoutSec = "infinity";
+          Restart = "on-failure";
+
+          User = cfg.user;
+          Group = cfg.group;
+
+          ExecStartPre = pkgs.writeShellScript "gitlab-pages-pre-start" ''
+            set -o errexit -o pipefail -o nounset
+            shopt -s dotglob nullglob inherit_errexit
+
+            install -m u=rw ${configFile} /run/gitlab-pages/gitlab-pages.conf
+            ${secretReplacements}
+          '';
+          ExecStart = "${cfg.packages.pages}/bin/gitlab-pages -config=/run/gitlab-pages/gitlab-pages.conf";
+          WorkingDirectory = gitlabEnv.HOME;
+          RuntimeDirectory = "gitlab-pages";
+          RuntimeDirectoryMode = "0700";
+          Slice = "system-gitlab.slice";
+        };
+      };
+
+    systemd.services.gitlab-workhorse = {
+      after = [ "network.target" ];
+      wantedBy = [ "gitlab.target" ];
+      partOf = [ "gitlab.target" ];
+      path = [
+        git
+      ]
+      ++ (with pkgs; [
+        remarshal
+        exiftool
+        git
+        gnutar
+        gzip
+        openssh
+        cfg.packages.gitlab-workhorse
+      ]);
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        TimeoutSec = "infinity";
+        Restart = "on-failure";
+        WorkingDirectory = gitlabEnv.HOME;
+        Slice = "system-gitlab.slice";
+        ExecStartPre = pkgs.writeShellScript "gitlab-workhorse-pre-start" ''
+          set -o errexit -o pipefail -o nounset
+          shopt -s dotglob nullglob inherit_errexit
+
+          ${utils.genJqSecretsReplacementSnippet cfg.workhorse.config "${cfg.statePath}/config/gitlab-workhorse.json"}
+
+          json2toml "${cfg.statePath}/config/gitlab-workhorse.json" "${cfg.statePath}/config/gitlab-workhorse.toml"
+          rm "${cfg.statePath}/config/gitlab-workhorse.json"
+        '';
+        ExecStart =
+          "${cfg.packages.gitlab-workhorse}/bin/${optionalString (lib.versionAtLeast (lib.getVersion cfg.packages.gitlab-workhorse) "16.10") "gitlab-"}workhorse "
+          + "-listenUmask 0 "
+          + "-listenNetwork unix "
+          + "-listenAddr /run/gitlab/gitlab-workhorse.socket "
+          + "-authSocket ${gitlabSocket} "
+          + "-documentRoot ${cfg.packages.gitlab}/share/gitlab/public "
+          + "-config ${cfg.statePath}/config/gitlab-workhorse.toml "
+          + "-secretPath ${cfg.statePath}/.gitlab_workhorse_secret";
+      };
+    };
+
+    systemd.services.gitlab-mailroom = mkIf (gitlabConfig.production.incoming_email.enabled or false) {
+      description = "GitLab incoming mail daemon";
+      after = [
+        "network.target"
+        "redis-gitlab.service"
+        "gitlab-config.service"
+      ];
+      bindsTo = [ "gitlab-config.service" ];
+      wantedBy = [ "gitlab.target" ];
+      partOf = [ "gitlab.target" ];
+      environment = gitlabEnv;
+      serviceConfig = {
+        Type = "simple";
+        TimeoutSec = "infinity";
+        Restart = "on-failure";
+
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${cfg.packages.gitlab.rubyEnv}/bin/bundle exec mail_room -c ${cfg.statePath}/config/mail_room.yml";
+        WorkingDirectory = gitlabEnv.HOME;
+        Slice = "system-gitlab.slice";
+      };
+    };
+
+    systemd.services.gitlab = {
+      after = [
+        "gitlab-workhorse.service"
+        "network.target"
+        "redis-gitlab.service"
+        "gitlab-config.service"
+        "gitlab-db-config.service"
+      ];
+      bindsTo = [
+        "gitlab-config.service"
+        "gitlab-db-config.service"
+      ];
+      wants = [ "redis-gitlab.service" ] ++ optional (cfg.databaseHost == "") "postgresql.target";
+      requiredBy = [ "gitlab.target" ];
+      partOf = [ "gitlab.target" ];
+      environment = gitlabEnv;
+      path = [
+        git
+      ]
+      ++ (with pkgs; [
+        postgresqlPackage
+        openssh
+        nodejs
+        procps
+        gnupg
+        gzip
+      ]);
+      serviceConfig = {
+        Type = "notify";
+        User = cfg.user;
+        Group = cfg.group;
+        TimeoutSec = "infinity";
+        Restart = "on-failure";
+        WorkingDirectory = "${cfg.packages.gitlab}/share/gitlab";
+        Slice = "system-gitlab.slice";
+        ExecStart = concatStringsSep " " [
+          "${cfg.packages.gitlab.rubyEnv}/bin/bundle"
+          "exec"
+          "puma"
+          "-e production"
+          "-C ${cfg.statePath}/config/puma.rb"
+          "-w ${cfg.puma.workers}"
+          "-t ${cfg.puma.threadsMin}:${cfg.puma.threadsMax}"
+        ];
+      };
+
+    };
+
+    systemd.services.gitlab-backup = {
+      after = [ "gitlab.service" ];
+      bindsTo = [ "gitlab.service" ];
+      startAt = cfg.backup.startAt;
+      environment = {
+        RAILS_ENV = "production";
+        CRON = "1";
+      }
+      // optionalAttrs (stringLength cfg.backup.skip > 0) {
+        SKIP = cfg.backup.skip;
+      };
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        Slice = "system-gitlab.slice";
+        ExecStart = "${gitlab-rake}/bin/gitlab-rake gitlab:backup:create";
+      };
+    };
+
+  };
+
+  meta.doc = ./default.md;
+  meta.teams = [ teams.gitlab ];
+}
