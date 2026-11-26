From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] nixos/versitygw: init
Date: Thu, 26 Nov 2026 21:53:56 +0000
Message-ID: <593874.patch.aecff0df9414@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/aecff0df9414d77de85f3fa09984f80ab8d7a449
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-sol)
Assisted-by: Pi 1.5.2 (openai-codex/gpt-6-luna)
Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-terra)
---
 nixos/doc/manual/redirects.json               |   3 +
 .../manual/release-notes/rl-2705.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-servers/versitygw.md |  37 ++++
 .../services/web-servers/versitygw.nix        | 190 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/versitygw.nix                     | 114 +++++++++++
 pkgs/by-name/ve/versitygw/package.nix         |  10 +
 pkgs/by-name/ve/versitygw/test-overrides.nix  |  17 ++
 9 files changed, 374 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-servers/versitygw.md
 create mode 100644 nixos/modules/services/web-servers/versitygw.nix
 create mode 100644 nixos/tests/versitygw.nix
 create mode 100644 pkgs/by-name/ve/versitygw/test-overrides.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 18e838bc3b12..c4a733a420c8 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1536,6 +1536,9 @@
   "modules-services-certspotter-hooks": [
     "index.html#modules-services-certspotter-hooks"
   ],
+  "module-services-versitygw": [
+    "index.html#module-services-versitygw"
+  ],
   "module-services-wanderer": [
     "index.html#module-services-wanderer"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index da0144922374..3b59d3c0d30b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,7 +10,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- [services.versitygw](#opt-services.versitygw.enable), a filesystem-backed S3-compatible gateway.
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b87750c762d9..7e7cde3b74b1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1951,6 +1951,7 @@
   ./services/web-servers/ttyd.nix
   ./services/web-servers/tusd.nix
   ./services/web-servers/uwsgi.nix
+  ./services/web-servers/versitygw.nix
   ./services/web-servers/vinyl-cache/default.nix
   ./services/x11/clight.nix
   ./services/x11/colord.nix
diff --git a/nixos/modules/services/web-servers/versitygw.md b/nixos/modules/services/web-servers/versitygw.md
new file mode 100644
index 000000000000..9c170794f63c
--- /dev/null
+++ b/nixos/modules/services/web-servers/versitygw.md
@@ -0,0 +1,37 @@
+# Versity S3 Gateway {#module-services-versitygw}
+
+[Versity S3 Gateway](https://github.com/versity/versitygw) exposes a filesystem
+through an S3-compatible API. It requires a filesystem with extended attributes.
+
+```nix
+{
+  services.versitygw = {
+    enable = true;
+    rootDirectory = "/srv/versitygw";
+    environmentFile = "/run/secrets/versitygw.env";
+    settings.VGW_PORT = "127.0.0.1:7070";
+  };
+}
+```
+
+Provision `environmentFile` at runtime with `ROOT_ACCESS_KEY` and
+`ROOT_SECRET_KEY`. Do not use `pkgs.writeText` or a Nix path literal for real
+credentials: those put secrets in the world-readable Nix store.
+
+The service does not open firewall ports. Without an explicit `VGW_PORT`,
+VersityGW listens on all interfaces on port 7070. Set an appropriate bind
+address and configure TLS or a reverse proxy before exposing the gateway.
+Additional upstream flags can be configured through their environment variables
+in [](#opt-services.versitygw.settings).
+
+The internal IAM store is kept in `/var/lib/versitygw/iam`. Optional
+[](#opt-services.versitygw.usersFile) seeds the upstream JSON account store before
+every start. Its top-level `accessAccounts` object maps access keys to account
+records with `access`, `secret`, `role`, `userID`, `groupID` and `projectID` fields.
+Render this file with a secret manager and keep the source root-readable only.
+When this option is set, runtime account changes are replaced on restart.
+
+Manage buckets and policies through the upstream administration CLI or an S3
+client. This module does not reconcile or delete buckets, objects or policies.
+Objects remain ordinary files below [](#opt-services.versitygw.rootDirectory),
+so backup both that directory and the IAM state directory.
diff --git a/nixos/modules/services/web-servers/versitygw.nix b/nixos/modules/services/web-servers/versitygw.nix
new file mode 100644
index 000000000000..bff0ec060b68
--- /dev/null
+++ b/nixos/modules/services/web-servers/versitygw.nix
@@ -0,0 +1,190 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.versitygw;
+  stateDirectory = "/var/lib/versitygw";
+  iamDirectory = "${stateDirectory}/iam";
+  seedUsers = pkgs.writeShellScript "versitygw-seed-users" ''
+    set -eu
+    ${pkgs.coreutils}/bin/install -d -m 0700 \
+      -o ${lib.escapeShellArg cfg.user} -g ${lib.escapeShellArg cfg.group} \
+      ${lib.escapeShellArg iamDirectory}
+    ${lib.optionalString (cfg.usersFile != null) ''
+      ${pkgs.coreutils}/bin/install -m 0600 \
+        -o ${lib.escapeShellArg cfg.user} -g ${lib.escapeShellArg cfg.group} \
+        ${lib.escapeShellArg cfg.usersFile} ${lib.escapeShellArg "${iamDirectory}/users.json"}
+    ''}
+  '';
+in
+{
+  meta = {
+    doc = ./versitygw.md;
+    maintainers = [ lib.maintainers.rrittste ];
+  };
+
+  options.services.versitygw = {
+    enable = lib.mkEnableOption "the Versity S3 Gateway";
+    package = lib.mkPackageOption pkgs "versitygw" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "versitygw";
+      example = "s3-gateway";
+      description = "User account under which the gateway runs. A non-default account must already exist.";
+    };
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "versitygw";
+      example = "s3-gateway";
+      description = "Group under which the gateway runs. A non-default group must already exist.";
+    };
+    backend = lib.mkOption {
+      type = lib.types.enum [
+        "posix"
+        "scoutfs"
+      ];
+      default = "posix";
+      example = "scoutfs";
+      description = "Filesystem backend. The filesystem must support extended attributes.";
+    };
+    rootDirectory = lib.mkOption {
+      type = lib.types.path;
+      example = "/srv/versitygw";
+      description = ''
+        Directory served by the gateway. Each subdirectory is a bucket and
+        objects are stored as files. The directory is created if missing and
+        its ownership is set to the service user and group.
+      '';
+    };
+    environmentFile = lib.mkOption {
+      type = lib.types.path;
+      example = "/run/secrets/versitygw.env";
+      description = ''
+        Runtime environment file containing ROOT_ACCESS_KEY and ROOT_SECRET_KEY.
+        Use an absolute path as a string, not a Nix path literal, to keep the
+        credentials out of the Nix store. Values override those in settings.
+      '';
+    };
+    usersFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/versitygw-users.json";
+      description = ''
+        Runtime JSON IAM account store, copied to /var/lib/versitygw/iam/users.json
+        with mode 0600 before every start. The source may be owned by root.
+        Use an absolute path as a string to keep account secrets out of the
+        Nix store. When set, accounts created through the admin API are
+        discarded on restart; otherwise the gateway manages its own IAM store.
+      '';
+    };
+    settings = lib.mkOption {
+      type =
+        with lib.types;
+        attrsOf (
+          nullOr (oneOf [
+            str
+            int
+            bool
+          ])
+        );
+      default = { };
+      example = {
+        VGW_PORT = "127.0.0.1:7070";
+        VGW_ADMIN_PORT = "127.0.0.1:7080";
+        VGW_REGION = "us-east-1";
+      };
+      description = ''
+        Environment variables documented by versitygw --help. Booleans are
+        rendered as true or false; null values are omitted. Never put secrets
+        here: they become world-readable in the Nix store. Use environmentFile
+        instead. VGW_IAM_DIR is managed by this module.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.settings ? VGW_IAM_DIR);
+        message = "services.versitygw.settings must not set VGW_IAM_DIR; the module manages the IAM directory.";
+      }
+      {
+        assertion =
+          !lib.any (key: builtins.hasAttr key cfg.settings) [
+            "ROOT_ACCESS_KEY"
+            "ROOT_ACCESS_KEY_ID"
+            "ROOT_SECRET_KEY"
+            "ROOT_SECRET_ACCESS_KEY"
+          ];
+        message = "services.versitygw.settings must not contain root credentials; use environmentFile instead.";
+      }
+    ];
+
+    users.users = lib.mkIf (cfg.user == "versitygw") {
+      versitygw = {
+        isSystemUser = true;
+        inherit (cfg) group;
+        home = stateDirectory;
+      };
+    };
+    users.groups = lib.mkIf (cfg.group == "versitygw") { versitygw = { }; };
+
+    systemd.tmpfiles.settings."10-versitygw".${cfg.rootDirectory}.d = {
+      inherit (cfg) user group;
+      mode = "0750";
+    };
+
+    systemd.services.versitygw = {
+      description = "Versity S3 Gateway";
+      documentation = [ "https://github.com/versity/versitygw" ];
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      environment = lib.mapAttrs (
+        _: value: if lib.isBool value then lib.boolToString value else toString value
+      ) (lib.filterAttrs (_: value: value != null) cfg.settings);
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "versitygw";
+        StateDirectoryMode = "0700";
+        EnvironmentFile = cfg.environmentFile;
+        # Read root-owned account secrets without granting the gateway root privileges.
+        ExecStartPre = "+${seedUsers}";
+        ExecStart = utils.escapeSystemdExecArgs [
+          (lib.getExe cfg.package)
+          "--iam-dir"
+          iamDirectory
+          cfg.backend
+          cfg.rootDirectory
+        ];
+        Restart = "on-failure";
+        RestartSec = 5;
+        UMask = "0077";
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        ReadWritePaths = [ (builtins.toJSON (lib.replaceStrings [ "%" ] [ "%%" ] cfg.rootDirectory)) ];
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 481e356ce582..bd36fccb4105 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2006,6 +2006,7 @@ in
   velocity = runTest ./velocity.nix;
   vengi-tools = runTest ./vengi-tools.nix;
   veroroute = runTest ./veroroute.nix;
+  versitygw = runTest ./versitygw.nix;
   victorialogs = import ./victorialogs { inherit runTest; };
   victoriametrics = import ./victoriametrics { inherit runTest; };
   victoriatraces = import ./victoriatraces { inherit runTest; };
diff --git a/nixos/tests/versitygw.nix b/nixos/tests/versitygw.nix
new file mode 100644
index 000000000000..ed4a7cafadc4
--- /dev/null
+++ b/nixos/tests/versitygw.nix
@@ -0,0 +1,114 @@
+{ pkgs, ... }:
+
+let
+  # Public fixtures only; production credentials must never enter the store.
+  rootEnvironment = pkgs.writeText "versitygw-test.env" ''
+    ROOT_ACCESS_KEY=fixture-root
+    ROOT_SECRET_KEY=fixture-root-secret
+  '';
+  users = pkgs.writeText "versitygw-test-users.json" (
+    builtins.toJSON {
+      accessAccounts.fixture-reader = {
+        access = "fixture-reader";
+        secret = "fixture-reader-secret";
+        role = "user";
+        userID = 1001;
+        groupID = 1001;
+        projectID = 0;
+      };
+    }
+  );
+  checkS3 =
+    pkgs.writers.writePython3 "versitygw-check-s3"
+      {
+        libraries = [ pkgs.python3Packages.boto3 ];
+      }
+      ''
+        import json
+        import sys
+
+        import boto3
+        from botocore.config import Config
+        from botocore.exceptions import ClientError
+
+
+        def client(access, secret):
+            return boto3.client(
+                "s3", endpoint_url="http://127.0.0.1:7070",
+                region_name="us-east-1", aws_access_key_id=access,
+                aws_secret_access_key=secret,
+                config=Config(s3={"addressing_style": "path"}),
+            )
+
+
+        root = client("fixture-root", "fixture-root-secret")
+        reader = client("fixture-reader", "fixture-reader-secret")
+        bucket = "test-bucket"
+        if sys.argv[1] == "create":
+            root.create_bucket(Bucket=bucket)
+            root.put_object(Bucket=bucket, Key="hello", Body=b"hello, S3")
+            root.put_bucket_policy(Bucket=bucket, Policy=json.dumps({
+                "Version": "2012-10-17",
+                "Statement": [{
+                    "Effect": "Allow",
+                    "Principal": {"AWS": ["fixture-reader"]},
+                    "Action": ["s3:GetObject"],
+                    "Resource": ["arn:aws:s3:::test-bucket/*"],
+                }],
+            }))
+        assert bucket in [item["Name"] for item in root.list_buckets()["Buckets"]]
+        response = reader.get_object(Bucket=bucket, Key="hello")
+        assert response["Body"].read() == b"hello, S3"
+        try:
+            reader.put_object(Bucket=bucket, Key="forbidden", Body=b"no")
+        except ClientError as error:
+            assert error.response["Error"]["Code"] == "AccessDenied"
+        else:
+            raise AssertionError("read-only account could write an object")
+      '';
+in
+{
+  name = "versitygw";
+
+  nodes.machine = {
+    virtualisation.memorySize = 1024;
+    services.versitygw = {
+      enable = true;
+      rootDirectory = "/srv/versitygw data";
+      environmentFile = "/run/versitygw-test/root.env";
+      usersFile = "/run/versitygw-test/users.json";
+      settings = {
+        VGW_PORT = "127.0.0.1:7070";
+        VGW_QUIET = true;
+        VGW_MAX_REQUESTS = 100;
+        VGW_UNUSED = null;
+      };
+    };
+    systemd.tmpfiles.rules = [
+      "d /run/versitygw-test 0700 root root -"
+      "C /run/versitygw-test/root.env 0600 root root - ${rootEnvironment}"
+      "C /run/versitygw-test/users.json 0600 root root - ${users}"
+    ];
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("versitygw.service")
+    machine.wait_for_open_port(7070)
+
+    with subtest("runtime credentials, IAM seeding and S3 access"):
+        machine.fail("runuser -u versitygw -- test -r /run/versitygw-test/users.json")
+        assert machine.succeed("stat -c '%U:%G:%a' /var/lib/versitygw/iam/users.json").strip() == "versitygw:versitygw:600"
+        machine.succeed("${checkS3} create")
+        machine.succeed("test -f '/srv/versitygw data/test-bucket/hello'")
+
+    with subtest("restart preserves objects and restores the declared account set"):
+        machine.succeed("printf '%s' '{\"accessAccounts\":{}}' > /var/lib/versitygw/iam/users.json")
+        machine.succeed("systemctl restart versitygw.service")
+        machine.wait_for_unit("versitygw.service")
+        machine.wait_for_open_port(7070)
+        machine.succeed("${checkS3} verify")
+
+    machine.shutdown()
+  '';
+}
diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index f34f2398d6af..441f6041e321 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -2,7 +2,10 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  callPackage,
   nix-update-script,
+  nixosTests,
+  stdenv,
   versionCheckHook,
 }:
 
@@ -80,6 +83,12 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "--version";
 
   passthru = {
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      nixos = nixosTests.versitygw.extendNixOS {
+        module.services.versitygw.package = finalAttrs.finalPackage;
+      };
+      overrides = callPackage ./test-overrides.nix { versitygw = finalAttrs.finalPackage; };
+    };
     updateScript = nix-update-script { };
   };
 
@@ -91,6 +100,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       adamcstephens
       genga898
+      rrittste
     ];
     mainProgram = "versitygw";
   };
diff --git a/pkgs/by-name/ve/versitygw/test-overrides.nix b/pkgs/by-name/ve/versitygw/test-overrides.nix
new file mode 100644
index 000000000000..c0c8d89d85b4
--- /dev/null
+++ b/pkgs/by-name/ve/versitygw/test-overrides.nix
@@ -0,0 +1,17 @@
+{
+  lib,
+  runCommand,
+  versitygw,
+}:
+
+let
+  overridden = versitygw.overrideAttrs (old: {
+    pname = "${old.pname}-test-override";
+  });
+in
+assert lib.assertMsg (
+  overridden.tests.nixos.drvPath != versitygw.tests.nixos.drvPath
+) "The VersityGW NixOS test must use the overridden package";
+runCommand "versitygw-test-overrides" { } ''
+  touch "$out"
+''
