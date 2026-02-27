From: "efficacy38" <efficacy38@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/27] nixos/kopia: init module
Date: Fri, 27 Feb 2026 16:46:17 +0000
Message-ID: <494870.patch.cb25d7d0456f@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/cb25d7d0456f5aa2e3a372edcd01bb528a61d5df
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   5 +
 .../modules/services/backup/kopia/default.nix |  81 +++
 .../modules/services/backup/kopia/helpers.nix |  28 +
 .../services/backup/kopia/policy-service.nix  | 217 +++++++
 .../backup/kopia/repository-service.nix       | 535 ++++++++++++++++++
 .../backup/kopia/snapshot-service.nix         | 180 ++++++
 .../services/backup/kopia/web-service.nix     | 139 +++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/kopia.nix                         | 455 +++++++++++++++
 9 files changed, 1641 insertions(+)
 create mode 100644 nixos/modules/services/backup/kopia/default.nix
 create mode 100644 nixos/modules/services/backup/kopia/helpers.nix
 create mode 100644 nixos/modules/services/backup/kopia/policy-service.nix
 create mode 100644 nixos/modules/services/backup/kopia/repository-service.nix
 create mode 100644 nixos/modules/services/backup/kopia/snapshot-service.nix
 create mode 100644 nixos/modules/services/backup/kopia/web-service.nix
 create mode 100644 nixos/tests/kopia.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d981c49c7813..2c8f725561af 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -478,6 +478,11 @@
   ./services/backup/btrbk.nix
   ./services/backup/duplicati.nix
   ./services/backup/duplicity.nix
+  ./services/backup/kopia/default.nix
+  ./services/backup/kopia/repository-service.nix
+  ./services/backup/kopia/policy-service.nix
+  ./services/backup/kopia/snapshot-service.nix
+  ./services/backup/kopia/web-service.nix
   ./services/backup/libvirtd-autosnapshot.nix
   ./services/backup/mysql-backup.nix
   ./services/backup/pgbackrest.nix
diff --git a/nixos/modules/services/backup/kopia/default.nix b/nixos/modules/services/backup/kopia/default.nix
new file mode 100644
index 000000000000..deafd7341781
--- /dev/null
+++ b/nixos/modules/services/backup/kopia/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+{
+  meta.maintainers = with lib.maintainers; [ efficacy38 ];
+
+  options.services.kopia = {
+    package = lib.mkPackageOption pkgs "kopia" { };
+
+    backups = lib.mkOption {
+      description = ''
+        Periodic backups to create with Kopia.
+      '';
+      type = lib.types.attrsOf (
+        lib.types.submodule (
+          { ... }:
+          {
+            options = {
+              passwordFile = lib.mkOption {
+                type = lib.types.str;
+                description = ''
+                  Path to a file containing the repository password, passed in via `KOPIA_PASSWORD`.
+
+                  For tests or examples, this can be provided with a store path:
+
+                  ```nix
+                  passwordFile = pkgs.writeText "kopia-password" "my-super-safe-secret";
+                  ```
+
+                  This still stores the password in the Nix store. For production
+                  secrets, prefer a runtime secret file such as `/run/secrets/...`.
+                '';
+                example = "/run/secrets/kopia-password";
+              };
+
+              user = lib.mkOption {
+                type = lib.types.str;
+                default = "root";
+                description = ''
+                  As which user the backup should run.
+                '';
+              };
+
+            };
+          }
+        )
+      );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          s3-backup = {
+            repository.s3 = {
+              bucket = "your bucket name";
+              endpoint = "s3.region.amazonaws.com";
+              accessKeyIdFile = "/run/secrets/s3-access-key";
+              secretAccessKeyFile = "/run/secrets/s3-secret-access-key";
+            };
+            passwordFile = "/run/secrets/kopia-password";
+            web = {
+              enable = true;
+              serverPasswordFile = "/run/secrets/kopia-server-password";
+            };
+            paths = [ "/persistent" ];
+            policy = {
+              retention = {
+                keep-latest = 5;
+                keep-daily = 30;
+                keep-weekly = 4;
+                keep-monthly = 3;
+                keep-annual = 0;
+              };
+              compression = "pgzip";
+            };
+          };
+        }
+      '';
+    };
+  };
+}
diff --git a/nixos/modules/services/backup/kopia/helpers.nix b/nixos/modules/services/backup/kopia/helpers.nix
new file mode 100644
index 000000000000..e3c92d89c91f
--- /dev/null
+++ b/nixos/modules/services/backup/kopia/helpers.nix
@@ -0,0 +1,28 @@
+{ lib }:
+{
+  hasPolicySet =
+    backup:
+    let
+      ret = backup.policy.retention;
+      files = backup.policy.files;
+      errors = backup.policy.errorHandling;
+    in
+    lib.any (v: v != null) [
+      ret.keep-latest
+      ret.keep-hourly
+      ret.keep-daily
+      ret.keep-weekly
+      ret.keep-monthly
+      ret.keep-annual
+      files.ignore-cache-dirs
+      files.max-file-size
+      files.one-file-system
+      errors.ignore-file-errors
+      errors.ignore-dir-errors
+      errors.ignore-unknown-types
+      backup.policy.compression
+      backup.policy.splitter
+    ]
+    || files.ignore != [ ]
+    || files.add-dot-ignore != [ ];
+}
diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
new file mode 100644
index 000000000000..82c8f3b16a62
--- /dev/null
+++ b/nixos/modules/services/backup/kopia/policy-service.nix
@@ -0,0 +1,217 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.kopia;
+  helpers = import ./helpers.nix { inherit lib; };
+in
+{
+  options.services.kopia.backups = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule {
+        options.policy = {
+          retention = {
+            keep-latest = lib.mkOption {
+              type = with lib.types; nullOr ints.unsigned;
+              default = null;
+              description = "Number of latest snapshots to keep.";
+            };
+            keep-hourly = lib.mkOption {
+              type = with lib.types; nullOr ints.unsigned;
+              default = null;
+              description = "Number of hourly snapshots to keep.";
+            };
+            keep-daily = lib.mkOption {
+              type = with lib.types; nullOr ints.unsigned;
+              default = null;
+              description = "Number of daily snapshots to keep.";
+            };
+            keep-weekly = lib.mkOption {
+              type = with lib.types; nullOr ints.unsigned;
+              default = null;
+              description = "Number of weekly snapshots to keep.";
+            };
+            keep-monthly = lib.mkOption {
+              type = with lib.types; nullOr ints.unsigned;
+              default = null;
+              description = "Number of monthly snapshots to keep.";
+            };
+            keep-annual = lib.mkOption {
+              type = with lib.types; nullOr ints.unsigned;
+              default = null;
+              description = "Number of annual snapshots to keep.";
+            };
+          };
+
+          compression = lib.mkOption {
+            type =
+              with lib.types;
+              nullOr (enum [
+                "none"
+                "deflate-best-compression"
+                "deflate-best-speed"
+                "deflate-default"
+                "gzip"
+                "gzip-best-compression"
+                "gzip-best-speed"
+                "pgzip"
+                "pgzip-best-compression"
+                "pgzip-best-speed"
+                "s2-better"
+                "s2-default"
+                "s2-parallel-4"
+                "s2-parallel-8"
+                "zstd"
+                "zstd-better-compression"
+                "zstd-fastest"
+              ]);
+            default = null;
+            description = ''
+              Compression algorithm for snapshots.
+              Run `kopia policy set --help` for the list of supported algorithms.
+            '';
+            example = "zstd";
+          };
+
+          files = {
+            ignore = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              default = [ ];
+              description = "List of glob patterns to ignore.";
+              example = [
+                "*.tmp"
+                "*.log"
+              ];
+            };
+            add-dot-ignore = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              default = [ ];
+              description = "List of dot-ignore files to source ignore patterns from.";
+              example = [
+                ".gitignore"
+                ".kopiaignore"
+              ];
+            };
+            ignore-cache-dirs = lib.mkOption {
+              type = with lib.types; nullOr bool;
+              default = null;
+              description = "Whether to ignore cache directories.";
+            };
+            max-file-size = lib.mkOption {
+              type = with lib.types; nullOr ints.positive;
+              default = null;
+              description = "Maximum file size (in bytes) to include in backup.";
+            };
+            one-file-system = lib.mkOption {
+              type = with lib.types; nullOr bool;
+              default = null;
+              description = "Whether to stay within one filesystem when finding files.";
+            };
+          };
+
+          errorHandling = {
+            ignore-file-errors = lib.mkOption {
+              type = with lib.types; nullOr bool;
+              default = null;
+              description = "Whether to ignore errors reading files.";
+            };
+            ignore-dir-errors = lib.mkOption {
+              type = with lib.types; nullOr bool;
+              default = null;
+              description = "Whether to ignore errors reading directories.";
+            };
+            ignore-unknown-types = lib.mkOption {
+              type = with lib.types; nullOr bool;
+              default = null;
+              description = "Whether to ignore unknown file types.";
+            };
+          };
+
+          splitter = lib.mkOption {
+            type = with lib.types; nullOr str;
+            default = null;
+            description = "Splitter algorithm to use.";
+          };
+        };
+      }
+
+    );
+  };
+
+  config =
+    let
+      mkPolicyArgs =
+        backup:
+        let
+          p = backup.policy;
+
+          mkArg =
+            flag: value:
+            lib.optional (value != null)
+              "--${flag}=${if lib.isBool value then lib.boolToString value else toString value}";
+
+          mkListArgs = flag: values: map (v: "--${flag}=${lib.escapeShellArg v}") values;
+        in
+        lib.concatLists [
+          (mkArg "keep-latest" p.retention.keep-latest)
+          (mkArg "keep-hourly" p.retention.keep-hourly)
+          (mkArg "keep-daily" p.retention.keep-daily)
+          (mkArg "keep-weekly" p.retention.keep-weekly)
+          (mkArg "keep-monthly" p.retention.keep-monthly)
+          (mkArg "keep-annual" p.retention.keep-annual)
+          (mkArg "compression" p.compression)
+          (mkArg "ignore-cache-dirs" p.files.ignore-cache-dirs)
+          (mkArg "max-file-size" p.files.max-file-size)
+          (mkArg "one-file-system" p.files.one-file-system)
+          (mkArg "ignore-file-errors" p.errorHandling.ignore-file-errors)
+          (mkArg "ignore-dir-errors" p.errorHandling.ignore-dir-errors)
+          (mkArg "ignore-unknown-types" p.errorHandling.ignore-unknown-types)
+          (mkArg "splitter" p.splitter)
+          (mkListArgs "add-ignore" p.files.ignore)
+          (mkListArgs "add-dot-ignore" p.files.add-dot-ignore)
+        ];
+    in
+    lib.mkIf (cfg.backups != { }) {
+      systemd.services = lib.mapAttrs' (
+        name: backup:
+        let
+          policyArgs = lib.concatStringsSep " " (mkPolicyArgs backup);
+          policyScript = ''
+            set -euo pipefail
+            export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
+
+            ${lib.concatMapStringsSep "\n" (path: ''
+              ${lib.getExe cfg.package} policy set ${lib.escapeShellArg path} ${policyArgs}
+            '') backup.paths}
+          '';
+        in
+        lib.nameValuePair "kopia-policy-${name}" {
+          description = "Kopia policy for ${name}";
+          requires = [ "kopia-repository-${name}.service" ];
+          after = [ "kopia-repository-${name}.service" ];
+          before = lib.mkIf (backup.paths != [ ]) [ "kopia-snapshot-${name}.service" ];
+          wantedBy = lib.mkIf (backup.paths != [ ]) [ "kopia-snapshot-${name}.service" ];
+          environment = {
+            KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
+          };
+          restartIfChanged = false;
+          serviceConfig = {
+            Type = "oneshot";
+            User = backup.user;
+            StateDirectory = "kopia/${name}";
+            PrivateTmp = true;
+            NoNewPrivileges = true;
+            ProtectSystem = "strict";
+            ReadWritePaths = [
+              "/var/lib/kopia/${name}"
+            ]
+            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+          };
+          script = policyScript;
+        }
+      ) (lib.filterAttrs (_: b: helpers.hasPolicySet b) cfg.backups);
+    };
+}
diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
new file mode 100644
index 000000000000..6dee92c58878
--- /dev/null
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -0,0 +1,535 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.kopia;
+  helpers = import ./helpers.nix { inherit lib; };
+
+  filesystemSubmodule = lib.types.submodule {
+    options = {
+      path = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          Path to local filesystem directory for the repository.
+        '';
+        example = "/mnt/backup";
+      };
+    };
+  };
+
+  s3Submodule = lib.types.submodule {
+    options = {
+      bucket = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          S3 bucket name.
+        '';
+      };
+
+      endpoint = lib.mkOption {
+        type = lib.types.str;
+        default = "s3.amazonaws.com";
+        description = ''
+          S3 endpoint URL.
+        '';
+      };
+
+      region = lib.mkOption {
+        type = lib.types.str;
+        default = "us-east-1";
+        description = ''
+          S3 region.
+        '';
+      };
+
+      disableTLS = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Disable TLS for S3 connections.
+        '';
+      };
+
+      accessKeyIdFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to a file containing the AWS access key ID.
+          Read at runtime for secrets management.
+
+          For tests or examples, this can be provided with a store path:
+
+          ```nix
+          accessKeyIdFile = pkgs.writeText "kopia-s3-access-key-id" "my-super-safe-secret";
+          ```
+
+          This still stores the secret in the Nix store. For production
+          secrets, prefer a runtime secret file such as `/run/secrets/...`.
+        '';
+      };
+
+      secretAccessKeyFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to a file containing the AWS secret access key.
+          Read at runtime for secrets management.
+
+          For tests or examples, this can be provided with a store path:
+
+          ```nix
+          secretAccessKeyFile = pkgs.writeText "kopia-s3-secret-access-key" "my-super-safe-secret";
+          ```
+
+          This still stores the secret in the Nix store. For production
+          secrets, prefer a runtime secret file such as `/run/secrets/...`.
+        '';
+      };
+
+      sessionTokenFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to a file containing the AWS session token.
+          Read at runtime for secrets management.
+
+          For tests or examples, this can be provided with a store path:
+
+          ```nix
+          sessionTokenFile = pkgs.writeText "kopia-s3-session-token" "my-super-safe-secret";
+          ```
+
+          This still stores the secret in the Nix store. For production
+          secrets, prefer a runtime secret file such as `/run/secrets/...`.
+        '';
+      };
+    };
+  };
+
+  sftpSubmodule = lib.types.submodule {
+    options = {
+      host = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          SFTP server hostname.
+          Mutually exclusive with {option}`hostFile`.
+        '';
+      };
+
+      hostFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to a file containing the SFTP server hostname.
+          Read at runtime for secrets management.
+          Mutually exclusive with {option}`host`.
+        '';
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 22;
+        description = ''
+          SSH port for the SFTP connection.
+        '';
+      };
+
+      username = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          SSH username for the SFTP connection.
+        '';
+      };
+
+      path = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          Remote directory path for the repository on the SFTP server.
+        '';
+      };
+
+      keyFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to SSH private key file for authentication.
+          Preferred over password authentication.
+        '';
+      };
+
+      passwordFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to a file containing the SFTP password.
+
+          For tests or examples, this can be provided with a store path:
+
+          ```nix
+          passwordFile = pkgs.writeText "kopia-sftp-password" "my-super-safe-secret";
+          ```
+
+          This still stores the password in the Nix store. For production
+          secrets, prefer a runtime secret file such as `/run/secrets/...`.
+
+          ::: {.warning}
+          Password authentication is less secure than key-based authentication.
+          Prefer setting {option}`keyFile` with an SSH private key instead.
+          :::
+        '';
+      };
+
+      knownHostsFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to SSH known_hosts file for host key verification.
+        '';
+      };
+    };
+  };
+
+  webdavSubmodule = lib.types.submodule {
+    options = {
+      url = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          WebDAV server URL.
+          Mutually exclusive with {option}`urlFile`.
+        '';
+        example = "https://webdav.example.com/backup";
+      };
+
+      urlFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to a file containing the WebDAV server URL.
+          Read at runtime for secrets management.
+          Mutually exclusive with {option}`url`.
+        '';
+      };
+
+      username = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          WebDAV username for authentication.
+          Mutually exclusive with {option}`usernameFile`.
+        '';
+      };
+
+      usernameFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to a file containing the WebDAV username.
+          Read at runtime for secrets management.
+          Mutually exclusive with {option}`username`.
+        '';
+      };
+
+      passwordFile = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = ''
+          Path to a file containing the WebDAV password.
+          Read at runtime for secrets management.
+
+          For tests or examples, this can be provided with a store path:
+
+          ```nix
+          passwordFile = pkgs.writeText "kopia-webdav-password" "my-super-safe-secret";
+          ```
+
+          This still stores the password in the Nix store. For production
+          secrets, prefer a runtime secret file such as `/run/secrets/...`.
+        '';
+      };
+
+      flat = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Use flat directory structure on the WebDAV server.
+        '';
+      };
+
+      atomicWrites = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Assume the WebDAV provider implements atomic writes.
+        '';
+      };
+    };
+  };
+in
+{
+  options.services.kopia.backups = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule {
+        options = {
+          repository = lib.mkOption {
+            type = lib.types.attrTag {
+              filesystem = lib.mkOption {
+                type = filesystemSubmodule;
+                description = ''
+                  Local filesystem repository backend.
+                '';
+              };
+              s3 = lib.mkOption {
+                type = s3Submodule;
+                description = ''
+                  S3 repository backend.
+                '';
+              };
+              sftp = lib.mkOption {
+                type = sftpSubmodule;
+                description = ''
+                  SFTP repository backend.
+                '';
+              };
+              webdav = lib.mkOption {
+                type = webdavSubmodule;
+                description = ''
+                  WebDAV repository backend.
+                '';
+              };
+            };
+            description = ''
+              Repository backend configuration. Exactly one backend must be selected.
+            '';
+          };
+        };
+      }
+    );
+  };
+
+  config =
+    let
+      # Generate a shell snippet that sets a variable from a file.
+      # If the file is null, returns the empty string.
+      mkCredentialFileExport =
+        {
+          varName,
+          valueFile,
+          export ? true,
+        }:
+        let
+          prefix = if export then "export " else "";
+        in
+        if valueFile != null then ''${prefix}${varName}="$(cat ${lib.escapeShellArg valueFile})"'' else "";
+
+      # Generate the connect-or-create script body for a given backend type and args variable.
+      mkConnectOrCreate = kopiaExe: backendType: argsVar: ''
+        if ! ${kopiaExe} repository connect ${backendType} ''$${argsVar}; then
+          ${kopiaExe} repository create ${backendType} ''$${argsVar}
+        fi
+      '';
+    in
+    lib.mkIf (cfg.backups != { }) {
+      assertions = lib.flatten (
+        lib.mapAttrsToList (
+          name: backup:
+          let
+            prefix = "services.kopia.backups.${name}";
+
+          in
+          lib.optionals (backup.repository ? s3) (
+            let
+              s3 = backup.repository.s3;
+            in
+            [
+              {
+                assertion = s3.accessKeyIdFile != null;
+                message = "${prefix}: repository.s3.accessKeyIdFile must be set";
+              }
+              {
+                assertion = s3.secretAccessKeyFile != null;
+                message = "${prefix}: repository.s3.secretAccessKeyFile must be set";
+              }
+            ]
+          )
+          ++ lib.optionals (backup.repository ? sftp) (
+            let
+              sftp = backup.repository.sftp;
+            in
+            [
+              # assert required options
+              {
+                assertion = sftp.host != null || sftp.hostFile != null;
+                message = "${prefix}: one of repository.sftp.host or repository.sftp.hostFile must be set";
+              }
+              {
+                assertion = sftp.keyFile != null || sftp.passwordFile != null;
+                message = "${prefix}: at least one of repository.sftp.keyFile or repository.sftp.passwordFile must be set";
+              }
+
+              {
+                assertion = sftp.host == null || sftp.hostFile == null;
+                message = "services.kopia.backups.${name}: repository.sftp.host and repository.sftp.hostFile are mutually exclusive";
+              }
+            ]
+          )
+          ++ lib.optionals (backup.repository ? webdav) (
+            let
+              webdav = backup.repository.webdav;
+            in
+            [
+              # assert required options
+              {
+                assertion = webdav.url != null || webdav.urlFile != null;
+                message = "${prefix}: one of repository.webdav.url or repository.webdav.urlFile must be set";
+              }
+
+              {
+                assertion = webdav.url == null || webdav.urlFile == null;
+                message = "services.kopia.backups.${name}: repository.webdav.url and repository.webdav.urlFile are mutually exclusive";
+              }
+              {
+                assertion = webdav.username == null || webdav.usernameFile == null;
+                message = "services.kopia.backups.${name}: repository.webdav.username and repository.webdav.usernameFile are mutually exclusive";
+              }
+            ]
+          )
+        ) cfg.backups
+      );
+
+      systemd.services = lib.mapAttrs' (
+        name: backup:
+        let
+          kopiaExe = lib.getExe cfg.package;
+          repo = backup.repository;
+          needsNetwork = !(repo ? filesystem);
+
+          mkScriptBody =
+            if repo ? filesystem then
+              ''
+                REPO_ARGS="--path ${lib.escapeShellArg repo.filesystem.path}"
+                ${mkConnectOrCreate kopiaExe "filesystem" "REPO_ARGS"}
+              ''
+            else if repo ? s3 then
+              let
+                s3 = repo.s3;
+              in
+              ''
+                ${mkCredentialFileExport {
+                  varName = "AWS_ACCESS_KEY_ID";
+                  valueFile = s3.accessKeyIdFile;
+                }}
+                ${mkCredentialFileExport {
+                  varName = "AWS_SECRET_ACCESS_KEY";
+                  valueFile = s3.secretAccessKeyFile;
+                }}
+                ${mkCredentialFileExport {
+                  varName = "AWS_SESSION_TOKEN";
+                  valueFile = s3.sessionTokenFile;
+                }}
+                REPO_ARGS="--bucket ${lib.escapeShellArg s3.bucket} --endpoint ${lib.escapeShellArg s3.endpoint} --region ${lib.escapeShellArg s3.region}"
+                ${lib.optionalString s3.disableTLS ''
+                  REPO_ARGS="$REPO_ARGS --disable-tls"
+                ''}
+                ${mkConnectOrCreate kopiaExe "s3" "REPO_ARGS"}
+              ''
+            else if repo ? sftp then
+              let
+                sftp = repo.sftp;
+              in
+              ''
+                ${mkCredentialFileExport {
+                  varName = "SFTP_HOST";
+                  valueFile = sftp.hostFile;
+                  export = false;
+                }}
+                ${lib.optionalString (sftp.host != null) ''
+                  SFTP_HOST=${lib.escapeShellArg sftp.host}
+                ''}
+                REPO_ARGS="--path ${lib.escapeShellArg sftp.path} --host $SFTP_HOST --port ${toString sftp.port} --username ${lib.escapeShellArg sftp.username}"
+                ${lib.optionalString (sftp.keyFile != null) ''
+                  REPO_ARGS="$REPO_ARGS --keyfile ${lib.escapeShellArg sftp.keyFile}"
+                ''}
+                ${lib.optionalString (sftp.knownHostsFile != null) ''
+                  REPO_ARGS="$REPO_ARGS --known-hosts ${lib.escapeShellArg sftp.knownHostsFile}"
+                ''}
+                # TODO: waiting upstream fix(https://github.com/kopia/kopia/issues/5180)
+                ${lib.optionalString (sftp.passwordFile != null) ''
+                  REPO_ARGS="$REPO_ARGS --sftp-password $(cat ${lib.escapeShellArg sftp.passwordFile})"
+                ''}
+                ${mkConnectOrCreate kopiaExe "sftp" "REPO_ARGS"}
+              ''
+            else
+              let
+                dav = repo.webdav;
+              in
+              ''
+                ${mkCredentialFileExport {
+                  varName = "WEBDAV_URL";
+                  valueFile = dav.urlFile;
+                  export = false;
+                }}
+                ${lib.optionalString (dav.url != null) ''
+                  WEBDAV_URL=${lib.escapeShellArg dav.url}
+                ''}
+                REPO_ARGS="--url $WEBDAV_URL"
+                ${lib.optionalString dav.flat ''
+                  REPO_ARGS="$REPO_ARGS --flat"
+                ''}
+                ${lib.optionalString dav.atomicWrites ''
+                  REPO_ARGS="$REPO_ARGS --atomic-writes"
+                ''}
+                ${mkCredentialFileExport {
+                  varName = "KOPIA_WEBDAV_USERNAME";
+                  valueFile = dav.usernameFile;
+                }}
+                ${lib.optionalString (dav.username != null) ''
+                  export KOPIA_WEBDAV_USERNAME=${lib.escapeShellArg dav.username}
+                ''}
+                ${mkCredentialFileExport {
+                  varName = "KOPIA_WEBDAV_PASSWORD";
+                  valueFile = dav.passwordFile;
+                }}
+                ${mkConnectOrCreate kopiaExe "webdav" "REPO_ARGS"}
+              '';
+
+          startScript = pkgs.writeShellScript "kopia-repository-connect-${name}" ''
+            set -euo pipefail
+            export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
+
+            ${mkScriptBody}
+          '';
+        in
+        lib.nameValuePair "kopia-repository-${name}" {
+          description = "Kopia repository connection for ${name}";
+          restartIfChanged = false;
+          wants = lib.mkIf needsNetwork [ "network-online.target" ];
+          after = lib.mkIf needsNetwork [ "network-online.target" ];
+          environment = {
+            KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
+          };
+          serviceConfig = {
+            Type = "oneshot";
+            User = backup.user;
+            StateDirectory = "kopia/${name}";
+            PrivateTmp = true;
+            NoNewPrivileges = true;
+            ProtectSystem = "strict";
+            ReadWritePaths = [
+              "/var/lib/kopia/${name}"
+            ]
+            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+          }
+          // {
+            RemainAfterExit = true;
+            ExecStart = startScript;
+            ExecStop = "${kopiaExe} repository disconnect";
+          };
+        }
+      ) cfg.backups;
+    };
+}
diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
new file mode 100644
index 000000000000..5c5d2cb70c00
--- /dev/null
+++ b/nixos/modules/services/backup/kopia/snapshot-service.nix
@@ -0,0 +1,180 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  inherit (utils.systemdUtils.unitOptions) unitOption;
+  cfg = config.services.kopia;
+  helpers = import ./helpers.nix { inherit lib; };
+in
+{
+  options.services.kopia.backups = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule {
+        options = {
+          paths = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            default = [ ];
+            description = ''
+              Paths to back up with Kopia snapshots.
+            '';
+            example = [
+              "/home"
+              "/var/lib/postgresql"
+            ];
+          };
+
+          extraSnapshotArgs = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            default = [ ];
+            description = ''
+              Extra arguments passed to `kopia snapshot create`.
+            '';
+          };
+
+          backupPrepareCommand = lib.mkOption {
+            type = with lib.types; nullOr str;
+            default = null;
+            description = ''
+              A script that must run before starting the backup process.
+            '';
+          };
+
+          backupCleanupCommand = lib.mkOption {
+            type = with lib.types; nullOr str;
+            default = null;
+            description = ''
+              A script that must run after finishing the backup process.
+              This runs in ExecStopPost, so it executes even if the backup fails.
+            '';
+          };
+
+          nice = lib.mkOption {
+            type = lib.types.ints.between (-20) 19;
+            default = 19;
+            description = ''
+              Niceness value for the backup service process.
+              See {manpage}`nice(1)`.
+            '';
+          };
+
+          ioSchedulingClass = lib.mkOption {
+            type = lib.types.enum [
+              "idle"
+              "best-effort"
+              "realtime"
+              "none"
+            ];
+            default = "idle";
+            description = ''
+              I/O scheduling class for the backup service (see {manpage}`ionice(1)`).
+              Note that this only takes effect with the CFQ I/O scheduler.
+              NVMe drives typically use mq-deadline or none, which do not
+              honor this setting. Use {option}`ioWeight` instead on such
+              systems.
+              Set to `"none"` to leave unset.
+            '';
+          };
+
+          ioWeight = lib.mkOption {
+            type = with lib.types; nullOr (ints.between 1 10000);
+            default = 10;
+            description = ''
+              cgroup v2 I/O weight for the backup service (1–10000, default 100).
+              Lower values mean lower I/O priority. This works with modern I/O
+              schedulers (mq-deadline, bfq, none) where {option}`ioSchedulingClass`
+              has no effect.
+              Set to `null` to leave unset.
+            '';
+          };
+
+          timerConfig = lib.mkOption {
+            type = lib.types.nullOr (lib.types.attrsOf unitOption);
+            default = {
+              OnCalendar = "daily";
+              Persistent = true;
+            };
+            description = ''
+              When to run the backup. See {manpage}`systemd.timer(5)` for details.
+              If null no timer is created and the backup will only run when
+              explicitly started.
+            '';
+            example = {
+              OnCalendar = "00:05";
+              RandomizedDelaySec = "5h";
+              Persistent = true;
+            };
+          };
+        };
+      }
+    );
+  };
+
+  config = lib.mkIf (cfg.backups != { }) {
+    systemd.timers = lib.mapAttrs' (
+      name: backup:
+      lib.nameValuePair "kopia-snapshot-${name}" {
+        wantedBy = [ "timers.target" ];
+        inherit (backup) timerConfig;
+      }
+    ) (lib.filterAttrs (_: b: b.timerConfig != null && b.paths != [ ]) cfg.backups);
+
+    systemd.services = lib.mapAttrs' (
+      name: backup:
+      let
+        kopiaExe = lib.getExe cfg.package;
+        extraArgs = lib.concatStringsSep " " (map lib.escapeShellArg backup.extraSnapshotArgs);
+        snapshotScript = ''
+          set -euo pipefail
+          export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
+
+          ${lib.concatMapStringsSep "\n" (path: ''
+            ${kopiaExe} snapshot create ${lib.escapeShellArg path} ${extraArgs}
+          '') backup.paths}
+        '';
+      in
+      lib.nameValuePair "kopia-snapshot-${name}" (
+        {
+          description = "Kopia snapshot for ${name}";
+          requires = [ "kopia-repository-${name}.service" ];
+          after = [ "kopia-repository-${name}.service" ];
+          environment = {
+            KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
+          };
+          restartIfChanged = false;
+          script = snapshotScript;
+          serviceConfig = {
+            Type = "oneshot";
+            User = backup.user;
+            StateDirectory = "kopia/${name}";
+            PrivateTmp = true;
+            NoNewPrivileges = true;
+            ProtectSystem = "strict";
+            ReadWritePaths = [
+              "/var/lib/kopia/${name}"
+            ]
+            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+          }
+          // {
+            Nice = backup.nice;
+          }
+          // lib.optionalAttrs (backup.ioSchedulingClass != "none") {
+            IOSchedulingClass = backup.ioSchedulingClass;
+          }
+          // lib.optionalAttrs (backup.ioWeight != null) {
+            IOWeight = backup.ioWeight;
+          };
+        }
+        // lib.optionalAttrs (backup.backupPrepareCommand != null) {
+          preStart = backup.backupPrepareCommand;
+        }
+        // lib.optionalAttrs (backup.backupCleanupCommand != null) {
+          postStop = backup.backupCleanupCommand;
+        }
+      )
+    ) (lib.filterAttrs (_: b: b.paths != [ ]) cfg.backups);
+  };
+}
diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
new file mode 100644
index 000000000000..c524376b346d
--- /dev/null
+++ b/nixos/modules/services/backup/kopia/web-service.nix
@@ -0,0 +1,139 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.kopia;
+  helpers = import ./helpers.nix { inherit lib; };
+in
+{
+  options.services.kopia.backups = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule {
+        options.web = {
+          enable = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = ''
+              Whether to enable the Kopia web UI server.
+            '';
+          };
+
+          address = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1:51515";
+            description = ''
+              Address and port for the Kopia web server to listen on.
+            '';
+          };
+
+          serverUsername = lib.mkOption {
+            type = lib.types.str;
+            default = "kopia";
+            description = ''
+              Username for the Kopia web server (basic auth).
+            '';
+          };
+
+          serverPasswordFile = lib.mkOption {
+            type = with lib.types; nullOr str;
+            default = null;
+            description = ''
+              Path to a file containing the password for the Kopia web
+              server.
+
+              For tests or examples, this can be provided with a store path:
+
+              ```nix
+              serverPasswordFile = pkgs.writeText "kopia-web-password" "my-super-safe-secret";
+              ```
+
+              This still stores the password in the Nix store. For production
+              secrets, prefer a runtime secret file such as `/run/secrets/...`.
+            '';
+          };
+
+          tlsCertFile = lib.mkOption {
+            type = with lib.types; nullOr str;
+            default = null;
+            description = ''
+              Path to a TLS certificate file for the Kopia web server.
+            '';
+          };
+
+          tlsKeyFile = lib.mkOption {
+            type = with lib.types; nullOr str;
+            default = null;
+            description = ''
+              Path to a TLS key file for the Kopia web server.
+            '';
+          };
+        };
+      }
+    );
+  };
+
+  config = lib.mkIf (cfg.backups != { }) {
+    assertions = lib.flatten (
+      lib.mapAttrsToList (name: backup: [
+        {
+          assertion = backup.web.enable -> backup.web.serverPasswordFile != null;
+          message = "services.kopia.backups.${name}: web.serverPasswordFile must be set when web.enable is true";
+        }
+        {
+          assertion = (backup.web.tlsCertFile != null) == (backup.web.tlsKeyFile != null);
+          message = "services.kopia.backups.${name}: web.tlsCertFile and web.tlsKeyFile must be set together: specify both to enable TLS, or neither to disable it";
+        }
+      ]) cfg.backups
+    );
+
+    systemd.services = lib.mapAttrs' (
+      name: backup:
+      let
+        kopiaExe = lib.getExe cfg.package;
+        tlsArgs =
+          if backup.web.tlsCertFile != null then
+            "--tls-cert-file ${lib.escapeShellArg backup.web.tlsCertFile} --tls-key-file ${lib.escapeShellArg backup.web.tlsKeyFile}"
+          else
+            "--insecure";
+        webScript = pkgs.writeShellScript "kopia-web-${name}" ''
+          set -euo pipefail
+          export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
+          export KOPIA_SERVER_USERNAME=${lib.escapeShellArg backup.web.serverUsername}
+          export KOPIA_SERVER_PASSWORD="$(cat ${lib.escapeShellArg backup.web.serverPasswordFile})"
+
+          exec ${kopiaExe} server start ${tlsArgs} --address ${lib.escapeShellArg backup.web.address}
+        '';
+      in
+      lib.nameValuePair "kopia-web-${name}" {
+        description = "Kopia web UI for ${name}";
+        requires = [ "kopia-repository-${name}.service" ];
+        after = [ "kopia-repository-${name}.service" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = {
+          KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
+        };
+        serviceConfig = {
+          Type = "oneshot";
+          User = backup.user;
+          StateDirectory = "kopia/${name}";
+          PrivateTmp = true;
+          NoNewPrivileges = true;
+          ProtectSystem = "strict";
+          ReadWritePaths = [
+            "/var/lib/kopia/${name}"
+          ]
+          ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+        }
+        // {
+          Type = "simple";
+          Restart = "on-failure";
+          RestartSec = 30;
+          ExecStart = webScript;
+        };
+      }
+    ) (lib.filterAttrs (_: b: b.web.enable) cfg.backups);
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 647f548ba3d3..41479758a874 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -913,6 +913,7 @@ in
   koito = runTest ./web-apps/koito.nix;
   komga = runTest ./komga.nix;
   komodo-periphery = runTest ./komodo-periphery.nix;
+  kopia = runTest ./kopia.nix;
   krb5 = discoverTests (import ./krb5);
   ksm = runTest ./ksm.nix;
   kthxbye = runTest ./kthxbye.nix;
diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
new file mode 100644
index 000000000000..2409c9766921
--- /dev/null
+++ b/nixos/tests/kopia.nix
@@ -0,0 +1,455 @@
+{ pkgs, ... }:
+let
+  passwordFile = "${pkgs.writeText "kopia-password" "test-password"}";
+  webPasswordFile = "${pkgs.writeText "kopia-web-password" "test-web-pass"}";
+  s3AccessKeyIdFile = "${pkgs.writeText "s3-access-key-id" "minioadmin"}";
+  s3SecretAccessKeyFile = "${pkgs.writeText "s3-secret-access-key" "minioadmin"}";
+  webdavUsernameFile = "${pkgs.writeText "webdav-username" "kopia"}";
+  webdavPasswordFile = "${pkgs.writeText "webdav-password" "kopia-webdav-pass"}";
+  sftpPasswordFile = "${pkgs.writeText "sftp-password" "kopia-sftp-pass"}";
+
+  testDir = pkgs.stdenvNoCC.mkDerivation {
+    name = "test-files-to-backup";
+    unpackPhase = "true";
+    installPhase = ''
+      mkdir $out
+      echo some_file > $out/some_file
+      echo some_other_file > $out/some_other_file
+      mkdir $out/a_dir
+      echo a_file > $out/a_dir/a_file
+    '';
+  };
+
+  kopiaEnv =
+    name: "KOPIA_CONFIG_PATH=/var/lib/kopia/${name}/repository.config KOPIA_PASSWORD=test-password";
+in
+{
+  name = "kopia";
+
+  meta.maintainers = [ ];
+
+  nodes.server =
+    { pkgs, ... }:
+    {
+      services.openssh = {
+        enable = true;
+        settings = {
+          PasswordAuthentication = true;
+          PermitRootLogin = "no";
+        };
+      };
+      users.users.kopia = {
+        isNormalUser = true;
+        password = "kopia-sftp-pass";
+        home = "/home/kopia";
+        createHome = true;
+      };
+
+      services.minio = {
+        enable = true;
+        rootCredentialsFile = pkgs.writeText "minio-credentials" ''
+          MINIO_ROOT_USER=minioadmin
+          MINIO_ROOT_PASSWORD=minioadmin
+        '';
+      };
+
+      # Open MinIO and WebDAV ports
+      networking.firewall.allowedTCPPorts = [
+        8080
+        9000
+      ];
+
+      systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/lib/webdav" ];
+
+      services.nginx = {
+        enable = true;
+        additionalModules = [ pkgs.nginxModules.dav ];
+        virtualHosts."webdav" = {
+          listen = [
+            {
+              addr = "0.0.0.0";
+              port = 8080;
+            }
+          ];
+          locations."/" = {
+            extraConfig = ''
+              dav_methods PUT DELETE MKCOL COPY MOVE;
+              dav_ext_methods PROPFIND OPTIONS;
+              dav_access user:rw group:rw all:r;
+              create_full_put_path on;
+              autoindex on;
+              root /var/lib/webdav;
+              auth_basic "WebDAV";
+              auth_basic_user_file /etc/nginx/htpasswd;
+            '';
+          };
+        };
+      };
+    };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.kopia.backups = {
+        # Test: filesystem backend basic
+        filesystem-basic = {
+          repository.filesystem.path = "/var/lib/kopia-repo";
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+        };
+
+        # Test: filesystem with policy
+        with-policy = {
+          repository.filesystem.path = "/var/lib/kopia-repo-policy";
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+          policy.retention.keep-daily = 3;
+          policy.compression = "zstd";
+        };
+
+        # Test: web UI
+        with-web = {
+          repository.filesystem.path = "/var/lib/kopia-repo-web";
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+          web.enable = true;
+          web.serverPasswordFile = webPasswordFile;
+        };
+
+        # Test: backup hooks
+        with-hooks = {
+          repository.filesystem.path = "/var/lib/kopia-repo-hooks";
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+          backupPrepareCommand = "#!/bin/sh\ntouch /var/lib/kopia/with-hooks/prepare-ran";
+          backupCleanupCommand = "#!/bin/sh\ntouch /var/lib/kopia/with-hooks/cleanup-ran";
+        };
+
+        # Test: SFTP backend with password file
+        sftp-basic = {
+          repository.sftp = {
+            host = "server";
+            path = "/home/kopia/repo";
+            username = "kopia";
+            passwordFile = sftpPasswordFile;
+            knownHostsFile = "/root/.ssh/known_hosts";
+          };
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+        };
+
+        # Test: SFTP backend with file-based password
+        sftp-password-file = {
+          repository.sftp = {
+            host = "server";
+            path = "/home/kopia/repo-file";
+            username = "kopia";
+            passwordFile = sftpPasswordFile;
+            knownHostsFile = "/root/.ssh/known_hosts";
+          };
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+        };
+
+        # Test: WebDAV backend with password file
+        webdav-basic = {
+          repository.webdav = {
+            url = "http://server:8080/";
+            username = "kopia";
+            passwordFile = webdavPasswordFile;
+          };
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+        };
+
+        # Test: WebDAV backend with file-based credentials
+        webdav-file-creds = {
+          repository.webdav = {
+            url = "http://server:8080/file-creds/";
+            usernameFile = webdavUsernameFile;
+            passwordFile = webdavPasswordFile;
+          };
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+        };
+
+        # Test: S3 backend with file-based credentials (via MinIO)
+        s3-basic = {
+          repository.s3 = {
+            bucket = "kopia-test";
+            endpoint = "server:9000";
+            accessKeyIdFile = s3AccessKeyIdFile;
+            secretAccessKeyFile = s3SecretAccessKeyFile;
+            disableTLS = true;
+          };
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+        };
+
+        # Test: timer (uses default timerConfig)
+        with-timer = {
+          repository.filesystem.path = "/var/lib/kopia-repo-timer";
+          inherit passwordFile;
+          paths = [ "/opt" ];
+        };
+
+        # Test: extra snapshot args
+        with-extra-args = {
+          repository.filesystem.path = "/var/lib/kopia-repo-extra-args";
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+          extraSnapshotArgs = [
+            "--parallel=1"
+            "--description=test-snapshot"
+          ];
+        };
+
+        # Test: expanded policy options
+        with-expanded-policy = {
+          repository.filesystem.path = "/var/lib/kopia-repo-expanded-policy";
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+          policy = {
+            retention = {
+              keep-daily = 7;
+              keep-weekly = 4;
+              keep-monthly = 6;
+            };
+            compression = "zstd";
+            files = {
+              ignore = [
+                "*.tmp"
+                "*.log"
+              ];
+              ignore-cache-dirs = true;
+            };
+            errorHandling = {
+              ignore-file-errors = true;
+              ignore-dir-errors = true;
+            };
+          };
+        };
+
+        # Test: custom web port
+        with-web-custom-port = {
+          repository.filesystem.path = "/var/lib/kopia-repo-web-custom";
+          inherit passwordFile;
+          paths = [ "/opt" ];
+          timerConfig = null;
+          web = {
+            enable = true;
+            address = "127.0.0.1:9999";
+            serverPasswordFile = webPasswordFile;
+          };
+        };
+      };
+
+      environment.systemPackages = [
+        pkgs.jq
+        pkgs.curl
+        pkgs.kopia
+      ];
+    };
+
+  testScript = ''
+    server.start()
+    machine.start()
+    server.wait_for_unit("default.target")
+    machine.wait_for_unit("default.target")
+
+    # Setup test data
+    machine.succeed("cp -rT ${testDir} /opt")
+
+    with subtest("service-properties: verify hardening on snapshot service"):
+        machine.succeed(
+            "systemctl show -p Nice --value kopia-snapshot-filesystem-basic.service"
+            " | grep -q '^19$'"
+        )
+        machine.succeed(
+            "systemctl show -p ProtectSystem --value kopia-snapshot-filesystem-basic.service"
+            " | grep -q 'strict'"
+        )
+        machine.succeed(
+            "systemctl show -p NoNewPrivileges --value kopia-snapshot-filesystem-basic.service"
+            " | grep -q 'yes'"
+        )
+
+    with subtest("with-timer: timer unit is active"):
+        machine.require_unit_state("kopia-snapshot-with-timer.timer", "active")
+
+    with subtest("filesystem-basic: repository connect and snapshot"):
+        machine.succeed("mkdir -p /var/lib/kopia-repo")
+        machine.succeed("systemctl start kopia-repository-filesystem-basic.service")
+        machine.succeed("systemctl start kopia-snapshot-filesystem-basic.service")
+        machine.succeed(
+            "${kopiaEnv "filesystem-basic"}"
+            " kopia snapshot list /opt --json | jq -e 'length == 1'"
+        )
+
+    with subtest("sftp-basic: repository connect and snapshot over SFTP"):
+        server.wait_for_unit("sshd.service")
+        # Populate known_hosts on machine from server's host key
+        machine.succeed(
+            "mkdir -p /root/.ssh && ssh-keyscan server > /root/.ssh/known_hosts 2>/dev/null"
+        )
+        # Create repo directory on server
+        server.succeed("mkdir -p /home/kopia/repo && chown kopia:users /home/kopia/repo")
+        machine.succeed("systemctl start kopia-repository-sftp-basic.service")
+        machine.succeed("systemctl start kopia-snapshot-sftp-basic.service")
+        machine.succeed(
+            "${kopiaEnv "sftp-basic"}"
+            " kopia snapshot list /opt --json | jq -e 'length == 1'"
+        )
+
+    with subtest("sftp-password-file: repository connect with file-based password"):
+        server.succeed("mkdir -p /home/kopia/repo-file && chown kopia:users /home/kopia/repo-file")
+        machine.succeed("systemctl start kopia-repository-sftp-password-file.service")
+        machine.succeed("systemctl start kopia-snapshot-sftp-password-file.service")
+        machine.succeed(
+            "${kopiaEnv "sftp-password-file"}"
+            " kopia snapshot list /opt --json | jq -e 'length == 1'"
+        )
+
+    with subtest("webdav-basic: repository connect and snapshot over WebDAV"):
+        # Set up nginx WebDAV with basic auth on server
+        server.succeed(
+            "mkdir -p /var/lib/webdav /etc/nginx"
+        )
+        server.succeed(
+            "${pkgs.apacheHttpd}/bin/htpasswd -bc /etc/nginx/htpasswd kopia kopia-webdav-pass"
+        )
+        server.succeed("chown nginx:nginx /var/lib/webdav")
+        server.succeed("systemctl restart nginx")
+        server.wait_for_open_port(8080)
+        machine.succeed("systemctl start kopia-repository-webdav-basic.service")
+        machine.succeed("systemctl start kopia-snapshot-webdav-basic.service")
+        machine.succeed(
+            "${kopiaEnv "webdav-basic"}"
+            " kopia snapshot list /opt --json | jq -e 'length == 1'"
+        )
+
+    with subtest("webdav-file-creds: repository connect with file-based credentials"):
+        machine.succeed("systemctl start kopia-repository-webdav-file-creds.service")
+        machine.succeed("systemctl start kopia-snapshot-webdav-file-creds.service")
+        machine.succeed(
+            "${kopiaEnv "webdav-file-creds"}"
+            " kopia snapshot list /opt --json | jq -e 'length == 1'"
+        )
+
+    with subtest("s3-basic: repository connect and snapshot over S3 (file-based credentials)"):
+        server.wait_for_unit("minio.service")
+        server.wait_for_open_port(9000)
+        # Create buckets using MinIO client
+        server.succeed(
+            "${pkgs.minio-client}/bin/mc alias set local http://localhost:9000 minioadmin minioadmin"
+        )
+        server.succeed("${pkgs.minio-client}/bin/mc mb local/kopia-test")
+        machine.succeed("systemctl start kopia-repository-s3-basic.service")
+        machine.succeed("systemctl start kopia-snapshot-s3-basic.service")
+        machine.succeed(
+            "${kopiaEnv "s3-basic"}"
+            " kopia snapshot list /opt --json | jq -e 'length == 1'"
+        )
+
+    with subtest("with-hooks: prepare and cleanup commands execute"):
+        machine.succeed("mkdir -p /var/lib/kopia-repo-hooks")
+        machine.succeed("systemctl start kopia-repository-with-hooks.service")
+        machine.succeed("systemctl start kopia-snapshot-with-hooks.service")
+        machine.succeed("test -e /var/lib/kopia/with-hooks/prepare-ran")
+        machine.succeed("test -e /var/lib/kopia/with-hooks/cleanup-ran")
+        machine.succeed(
+            "${kopiaEnv "with-hooks"}"
+            " kopia snapshot list /opt --json | jq -e 'length == 1'"
+        )
+
+    with subtest("with-extra-args: extra snapshot args applied"):
+        machine.succeed("mkdir -p /var/lib/kopia-repo-extra-args")
+        machine.succeed("systemctl start kopia-repository-with-extra-args.service")
+        machine.succeed("systemctl start kopia-snapshot-with-extra-args.service")
+        machine.succeed(
+            "${kopiaEnv "with-extra-args"}"
+            " kopia snapshot list /opt --json | jq -e 'length == 1'"
+        )
+        machine.succeed(
+            "${kopiaEnv "with-extra-args"}"
+            " kopia snapshot list /opt --json"
+            " | jq -e '.[0].description == \"test-snapshot\"'"
+        )
+
+    with subtest("with-policy: retention and compression"):
+        machine.succeed("mkdir -p /var/lib/kopia-repo-policy")
+        machine.succeed("systemctl start kopia-repository-with-policy.service")
+        machine.succeed("systemctl start kopia-policy-with-policy.service")
+        machine.succeed(
+            "${kopiaEnv "with-policy"}"
+            " kopia policy show /opt --json"
+            " | jq -e '.retention.keepDaily == 3'"
+        )
+        machine.succeed(
+            "${kopiaEnv "with-policy"}"
+            " kopia policy show /opt --json"
+            " | jq -e '.compression.compressorName == \"zstd\"'"
+        )
+        machine.succeed("systemctl start kopia-snapshot-with-policy.service")
+        machine.succeed(
+            "${kopiaEnv "with-policy"}"
+            " kopia snapshot list /opt --json | jq -e 'length == 1'"
+        )
+
+    with subtest("with-expanded-policy: retention, files, error handling"):
+        machine.succeed("mkdir -p /var/lib/kopia-repo-expanded-policy")
+        machine.succeed("systemctl start kopia-repository-with-expanded-policy.service")
+        machine.succeed("systemctl start kopia-policy-with-expanded-policy.service")
+        machine.succeed(
+            "${kopiaEnv "with-expanded-policy"}"
+            " kopia policy show /opt --json"
+            " | jq -e '.retention.keepDaily == 7'"
+        )
+        machine.succeed(
+            "${kopiaEnv "with-expanded-policy"}"
+            " kopia policy show /opt --json"
+            " | jq -e '.retention.keepWeekly == 4'"
+        )
+        machine.succeed(
+            "${kopiaEnv "with-expanded-policy"}"
+            " kopia policy show /opt --json"
+            " | jq -e '.retention.keepMonthly == 6'"
+        )
+        machine.succeed(
+            "${kopiaEnv "with-expanded-policy"}"
+            " kopia policy show /opt --json"
+            " | jq -e '.compression.compressorName == \"zstd\"'"
+        )
+
+    with subtest("with-web: web UI responds with 401"):
+        machine.succeed("mkdir -p /var/lib/kopia-repo-web")
+        machine.succeed("systemctl start kopia-repository-with-web.service")
+        machine.succeed("systemctl start kopia-web-with-web.service")
+        machine.wait_for_open_port(51515)
+        machine.succeed(
+            "curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:51515/"
+            " | grep -q '401'"
+        )
+
+    with subtest("with-web-custom-port: web UI on port 9999"):
+        machine.succeed("mkdir -p /var/lib/kopia-repo-web-custom")
+        machine.succeed("systemctl start kopia-repository-with-web-custom-port.service")
+        machine.succeed("systemctl start kopia-web-with-web-custom-port.service")
+        machine.wait_for_open_port(9999)
+        machine.succeed(
+            "curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:9999/"
+            " | grep -q '401'"
+        )
+  '';
+}
