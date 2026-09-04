From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pdfding: remove s3 backups feature
Date: Fri, 04 Sep 2026 11:08:49 +0000
Message-ID: <559860.patch.83fb527f0f14@nixpkgs.nixlore.dev>
In-Reply-To: <559860@nixpkgs.nixlore.dev>
References: <559860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559860/commits/83fb527f0f14eb64f3a2b003eae05217f4ffe6a0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/services/web-apps/pdfding.nix   |  54 +----
 nixos/tests/web-apps/pdfding/default.nix      |   1 -
 nixos/tests/web-apps/pdfding/s3-backups.nix   | 217 ------------------
 4 files changed, 12 insertions(+), 262 deletions(-)
 delete mode 100644 nixos/tests/web-apps/pdfding/s3-backups.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2bfdc1e6b150..0e811d7896b9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -209,6 +209,8 @@
 
 - `services.komodo-periphery` has been updated to support version 2.0.0. Some options have been renamed to match the new configuration structure; compatibility aliases are provided for the renamed options. The `passkeys` and `outbound.onboardingKey` options have been removed; use `passkeyFiles`, `auth.privateKey`/`auth.corePublicKeys`, or `outbound.onboardingKeyFile` instead. New outbound mode configuration is available under `outbound.*`.
 
+- `services.pdfding` has been updated to support pdfding version 1.14.0. The automated backup functionality `services.pdfding.backup` option has been removed.
+
 - `sing-box` has been updated to 1.14.0, which has removed some deprecated options.  See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
 
 - `services.pfix-srsd` and the supporting `pfixtools` package have been removed, as the project is dormant and does not support pcre2.  `services.postsrsd` is the recommended replacement for Sender Rewriting Scheme support with Postfix.
diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
index cb5c5e729139..ebf8d50b2939 100644
--- a/nixos/modules/services/web-apps/pdfding.nix
+++ b/nixos/modules/services/web-apps/pdfding.nix
@@ -43,11 +43,6 @@ let
     CONSUME_ENABLE = "TRUE";
     CONSUME_SCHEDULE = cfg.consume.schedule;
   }
-  // optionalAttrs cfg.backup.enable {
-    BACKUP_ENABLE = "TRUE";
-    BACKUP_ENDPOINT = cfg.backup.endpoint;
-    BACKUP_SCHEDULE = cfg.backup.schedule;
-  }
   // cfg.extraEnvironment;
 
   envFile = pkgs.writeText "pdfding.env" (
@@ -68,6 +63,14 @@ let
   secretRecommendation = "Consider using a secret managing scheme such as `agenix` or `sops-nix` to generate this file.";
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "pdfding"
+      "backup"
+    ] "The automated backup functionality has been removed by upstream in 1.14.0.")
+  ];
+
   options.services.pdfding = {
     enable = mkEnableOption "PdfDing service" // {
       description = ''
@@ -213,35 +216,6 @@ in
       };
     };
 
-    backup = {
-      enable = mkEnableOption "Backup functionality" // {
-        description = ''
-          Automatic backup of important data to a AWS S3 (or compatible) instance.
-
-          When enabled and properly configured via environment variables,
-          important data is periodically uploaded to the specified s3
-          instance via cronjob.
-        '';
-      };
-      schedule = mkOption {
-        type = types.str;
-        default = "0 2 * * *";
-        description = ''
-          The cron schedule for the consume task to trigger.
-          The format is "minute hour day month day_of_week"
-          Read
-            - https://github.com/mrmn2/PdfDing/blob/d0f21ec2f9fbee4b1a2f6b7e0e6c7ea7784ab1bc/pdfding/base/task_helpers.py#L5
-            - https://huey.readthedocs.io/en/latest/api.html#crontab
-        '';
-      };
-      endpoint = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = "The s3 endpoint for backups";
-        example = "127.0.0.1:9000";
-      };
-    };
-
     openFirewall = lib.mkOption {
       type = types.bool;
       default = false;
@@ -262,10 +236,6 @@ in
         assertion = cfg.secretKeyFile != null;
         message = "services.pdfding.secretKeyFile must be set when using PdfDing";
       }
-      {
-        assertion = cfg.backup.enable -> envVars.BACKUP_ENDPOINT != null;
-        message = "services.pdfding.extraEnvironment.BACKUP_ENDPOINT must be set when backup is enabled";
-      }
       {
         assertion = cfg.database.createLocally -> usePostgres;
         message = "services.pdfding.database.createLocally is enabled but not database.type is not postgres";
@@ -314,10 +284,7 @@ in
           echo "from pdf.tasks import consume_function; consume_function(True)" | \
             $sudo ${lib.getExe cfg.package} shell
         '';
-        commands.backup-immediate = ''
-          echo "from backup.tasks import backup_function; backup_function()" | \
-            $sudo ${lib.getExe cfg.package} shell
-        '';
+
         packages = lib.genAttrs (lib.attrNames commands) (name: genWrapper name commands.${name});
       in
       lib.mkMerge [
@@ -326,7 +293,6 @@ in
         ]
         (lib.mkIf cfg.installTestHelpers [
           packages.consume-immediate
-          packages.backup-immediate
         ])
       ];
 
@@ -408,7 +374,7 @@ in
       };
     };
 
-    systemd.services.pdfding-background = lib.mkIf (cfg.consume.enable || cfg.backup.enable) {
+    systemd.services.pdfding-background = lib.mkIf cfg.consume.enable {
       description = "PdfDing Background Tasks (Huey)";
       after = [ "pdfding.service" ];
       wantedBy = [ "multi-user.target" ];
diff --git a/nixos/tests/web-apps/pdfding/default.nix b/nixos/tests/web-apps/pdfding/default.nix
index c819ca875db0..d0d7c1246d1f 100644
--- a/nixos/tests/web-apps/pdfding/default.nix
+++ b/nixos/tests/web-apps/pdfding/default.nix
@@ -3,5 +3,4 @@ lib.recurseIntoAttrs {
   basic = runTest ./basic.nix;
   e2e = runTest ./e2e.nix;
   postgres = runTest ./postgres.nix;
-  s3-backups = runTest ./s3-backups.nix;
 }
diff --git a/nixos/tests/web-apps/pdfding/s3-backups.nix b/nixos/tests/web-apps/pdfding/s3-backups.nix
deleted file mode 100644
index 610acabc9abb..000000000000
--- a/nixos/tests/web-apps/pdfding/s3-backups.nix
+++ /dev/null
@@ -1,217 +0,0 @@
-{
-  lib,
-  pkgs,
-  ...
-}:
-let
-  # WARNING: Do not add secrets to the world-readable /nix/store in a production deployment
-  # Use a secret management scheme instead https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes
-
-  # note: In a production deployment use `garage key generate`, along with the steps specified in the getting started guide of garage.
-  # (sops-nix or agenix for configuring secrets for garage is out of scope here)
-  garageAccessKey = "GK0a0a0a0b0b0b0c0c0c0d0d0d";
-  garageSecretKey = "0a0a0a0a0b0b0b0b0c0c0c0c0d0d0d0d1a1a1a1a1b1b1b1b1c1c1c1c1d1d1d1d";
-  pdfding-s3-keys = pkgs.writeText "pdfding-s3-keys" ''
-    BACKUP_ACCESS_KEY=${garageAccessKey}
-    BACKUP_SECRET_KEY=${garageSecretKey}
-  '';
-in
-{
-  name = "PdfDing s3 backups";
-
-  nodes = {
-    machine =
-      { config, ... }:
-      {
-        services.pdfding = {
-          enable = true;
-          secretKeyFile = pkgs.writeText "secretKeyFile" "test123";
-
-          backup.enable = true;
-          backup.schedule = "*/1 * * * *";
-          backup.endpoint = "[::]:3900";
-          extraEnvironment.BACKUP_BUCKET_NAME = "pdfding-bucket";
-          extraEnvironment.BACKUP_REGION = "us-east-1";
-
-          envFiles = [ pdfding-s3-keys ];
-          installTestHelpers = true;
-        };
-
-        # NOTE: on aarch64-linux github actions runer due to lack of kvm, we need to delay pdfding start and give it more time to finish
-        systemd.services.pdfding.wantedBy = lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 (lib.mkForce [ ]);
-        systemd.services.pdfding.serviceConfig.TimeoutStartSec =
-          lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 "900";
-        systemd.services.pdfding-background.wantedBy = lib.mkIf pkgs.stdenv.hostPlatform.isAarch64 (
-          lib.mkForce [ ]
-        );
-
-        # Setup a local garage service for the backup feature
-        # taken from garage nixosTest
-        services.garage = {
-          enable = true;
-          package = pkgs.garage_2;
-          settings = {
-            rpc_bind_addr = "[::]:3901";
-            rpc_public_addr = "[::1]:3901";
-            rpc_secret = "5c1915fa04d0b6739675c61bf5907eb0fe3d9c69850c83820f51b4d25d13868c";
-
-            s3_api = {
-              s3_region = "us-east-1";
-              api_bind_addr = "[::]:3900";
-              root_domain = ".s3.garage";
-            };
-
-            s3_web = {
-              bind_addr = "[::]:3902";
-              root_domain = ".web.garage";
-              index = "index.html";
-            };
-
-            replication_factor = 1;
-          };
-        };
-
-        # setup garage bucket and credentials
-        # note: The nixos module has no option to specify secrets declaratively
-        systemd.services.garage.postStart = ''
-          export PATH="$PATH:${config.services.garage.package}/bin"
-
-          # wait for garage to be up
-          while ! garage status >/dev/null 2>&1; do sleep 2; done
-
-          if ! garage bucket list | grep -q pdfding-bucket; then
-            garage layout assign -z dc1 -c 1G $(garage status | cut -d' ' -f1 | tail -1)
-            garage layout apply --version 1
-
-            # note: the key id should be valid (starts with `GK`, followed by 12 hex-encoded bytes)
-            #       the secret key should be valid (composed of 32 hex-encoded bytes)
-            garage key import ${garageAccessKey} ${garageSecretKey} -n pdfding-key --yes
-
-            garage bucket create pdfding-bucket
-
-            garage bucket allow --read --write --owner pdfding-bucket --key pdfding-key
-          fi
-        '';
-
-        # Garage requires at least 1GiB of free disk space to run.
-        virtualisation.diskSize = 2 * 1024;
-
-        environment.systemPackages = with pkgs; [
-          minio-client
-          sqlite
-        ];
-
-        # allows running nixos test on qemu without kvm, eg. github actions on aarch64-linux
-        systemd.settings.Manager.DefaultDeviceTimeoutSec = lib.mkForce 1800;
-        boot.initrd.kernelModules = [ "virtio_console" ];
-      };
-  };
-
-  # Tests the most basic user functionality expected from pdfding backup service
-  testScript =
-    { nodes, ... }:
-    let
-      inherit (nodes.machine.services.pdfding) port;
-      stateDir = "/var/lib/pdfding";
-    in
-    # py
-    ''
-      # start vms
-      start_all()
-
-      # create admin
-      machine.wait_for_unit("multi-user.target")
-      machine.succeed("systemctl start pdfding.service")
-      machine.succeed("systemctl start pdfding-background.service")
-      machine.wait_for_open_port(${toString port})
-      machine.succeed("DJANGO_SUPERUSER_PASSWORD=admin pdfding-manage createsuperuser --no-input --username admin --email admin@localhost")
-
-      # login
-      endpoint = "http://localhost:${toString port}"
-      cookie_jar = "/tmp/cookies.txt"
-      machine.succeed(f"""
-        curl -f \
-          -X POST -c {cookie_jar} -b {cookie_jar} \
-          -d "csrfmiddlewaretoken=$(curl -f -c {cookie_jar} -s '{endpoint}/accountlogin/' | grep -oP 'name="csrfmiddlewaretoken" value="\\K[^"]+')" \
-          -d "login=admin@localhost" \
-          -d "password=admin" \
-          {endpoint}/accountlogin/
-      """)
-
-      test_pdf = "${pkgs.pdfding.src}/pdfding/pdf/tests/data/dummy.pdf"
-
-      # upload
-      machine.succeed(f"""
-        csrf_token=$(curl -f -b {cookie_jar} -c {cookie_jar} -s "{endpoint}/pdf/add" | grep -oP 'name="csrfmiddlewaretoken" value="\\K[^"]+')
-        curl -f \
-          -c {cookie_jar} -b {cookie_jar} \
-          -F "notes=" \
-          -F "tag_string=" \
-          -F "description=" \
-          -F "collection=1" \
-          -F "use_file_name=on" \
-          -F "name=dummy" \
-          -F "file=@{test_pdf};type=application/pdf" \
-          -F "csrfmiddlewaretoken=$csrf_token" \
-          -H "Referer: {endpoint}/pdf/add" \
-          {endpoint}/pdf/add
-      """)
-
-      # download
-      machine.succeed(f"""
-        pdf_id=$(curl -f -b {cookie_jar} -s "{endpoint}/pdf/" | grep -oP 'href="/pdf/view/\\K[^"]+' | head -1)
-        curl -f -b {cookie_jar} -o /tmp/downloaded.pdf "{endpoint}/pdf/download/$pdf_id"
-      """)
-
-      # verify pdf in user's dir
-      machine.succeed("test -f ${stateDir}/media/1/default/pdf/*.pdf")
-
-      # verify one entry exists in sqlite db
-      machine.succeed("sqlite3 ${stateDir}/db/db.sqlite3 'SELECT COUNT(*) FROM pdf_pdf' | grep -q '^1$'")
-
-      machine.succeed("""
-        source ${pdfding-s3-keys}
-        mc alias set garage --api S3v4 \
-          http://[::]:3900 $BACKUP_ACCESS_KEY $BACKUP_SECRET_KEY
-      """)
-
-      print(machine.succeed("realpath /run/current-system/sw/bin/backup-immediate"))
-      print(machine.succeed("backup-immediate"))
-
-      # verify the backup s3 service has that pdf file
-      machine.wait_until_succeeds("mc stat garage/pdfding-bucket/1/default/pdf/dummy.pdf", timeout=10)
-      print(machine.succeed("mc stat garage/pdfding-bucket/1/default/pdf/dummy.pdf"))
-    '';
-
-  # Debug interactively with:
-  # - nix run .#nixosTests.pdfding.s3.driverInteractive -L
-  # - start_all() / run_tests()
-  interactive.sshBackdoor.enable = true;
-  interactive.nodes.machine =
-    { config, ... }:
-    let
-      ports = [
-        config.services.pdfding.port
-        3901
-        3902
-      ];
-    in
-    {
-      # not needed, only for manual interactive debugging
-      virtualisation.memorySize = 4096;
-      environment.systemPackages = with pkgs; [
-        htop
-      ];
-
-      virtualisation.forwardPorts = map (port: {
-        from = "host";
-        host.port = port;
-        guest.port = port;
-      }) ports;
-
-      # forwarded ports need to be accessible
-      networking.firewall.allowedTCPPorts = ports;
-    };
-
-  meta.maintainers = lib.teams.ngi.members;
-}
