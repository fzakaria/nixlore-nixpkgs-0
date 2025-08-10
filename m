From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] file backup contract: init
Date: Sun, 10 Aug 2025 13:48:09 +0000
Message-ID: <432529.patch.fa1c5161517f@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/fa1c5161517fb26dc1203ab58a863cf2b842fe68
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/contracts/fileBackup.nix | 225 +++++++++++++++++++++++++
 nixos/modules/module-list.nix          |   1 +
 2 files changed, 226 insertions(+)
 create mode 100644 nixos/modules/contracts/fileBackup.nix

diff --git a/nixos/modules/contracts/fileBackup.nix b/nixos/modules/contracts/fileBackup.nix
new file mode 100644
index 000000000000..0717f1b86395
--- /dev/null
+++ b/nixos/modules/contracts/fileBackup.nix
@@ -0,0 +1,225 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption;
+  inherit (lib.types)
+    str
+    path
+    nonEmptyListOf
+    listOf
+    submodule
+    ;
+in
+{
+  contracts.fileBackup = {
+    meta = {
+      maintainers = [ lib.maintainers.ibizaman ];
+      description = ''
+        File backup contract where a directory containing
+        regular files is to be backed up.
+      '';
+    };
+
+    input = {
+      options.user = mkOption {
+        description = ''
+          Unix user doing the backups.
+        '';
+        type = str;
+        example = "vaultwarden";
+      };
+
+      options.sourceDirectories = mkOption {
+        description = "Directories to back up.";
+        type = nonEmptyListOf str;
+        example = "/var/lib/vaultwarden";
+      };
+
+      options.excludePatterns = mkOption {
+        description = "File patterns to exclude.";
+        type = listOf str;
+        default = [ ];
+      };
+
+      options.hooks = mkOption {
+        description = "Hooks to run around the backup.";
+        default = { };
+        type = submodule {
+          options = {
+            beforeBackup = mkOption {
+              description = "Hooks to run before backup.";
+              type = listOf path;
+              default = [ ];
+            };
+
+            afterBackup = mkOption {
+              description = "Hooks to run after backup.";
+              type = listOf path;
+              default = [ ];
+            };
+          };
+        };
+      };
+    };
+
+    output = output: {
+      options.restoreScript = mkOption {
+        description = ''
+          Name of script that can restore the database.
+          One can then list snapshots with:
+
+          ```bash
+          $ ${output.options.restoreScript.value} snapshots
+          ```
+
+          And restore the database with:
+
+          ```bash
+          $ ${output.options.restoreScript.value} restore latest
+          ```
+        '';
+        type = path;
+      };
+
+      options.backupService = mkOption {
+        description = ''
+          Name of service backing up the database.
+
+          This script can be ran manually to back up the database:
+
+          ```bash
+          $ systemctl start ${output.options.backupService.value}
+          ```
+        '';
+        type = str;
+      };
+    };
+
+    behaviorTest =
+      {
+        providerRoot,
+        extraModules ? [ ],
+      }:
+      {
+        nodes.machine =
+          { config, ... }:
+          {
+            imports = extraModules;
+
+            options.test = {
+              repository = mkOption {
+                type = str;
+                default = "/opt/repository";
+              };
+              username = mkOption {
+                type = str;
+                default = "me";
+              };
+              sourceDirectories = mkOption {
+                type = listOf str;
+                default = [
+                  "/opt/files/A"
+                  "/opt/files/B"
+                ];
+              };
+            };
+
+            config = lib.mkMerge [
+              (lib.setAttrByPath providerRoot {
+                consumer.input = {
+                  inherit (config.test) sourceDirectories;
+                  user = config.test.username;
+                };
+              })
+              (lib.mkIf (config.test.username != "root") {
+                users.users.${config.test.username} = {
+                  isSystemUser = true;
+                  group = config.test.username;
+                };
+                users.groups.${config.test.username} = { };
+              })
+            ];
+          };
+
+        extraPythonPackages = p: [ p.dictdiffer ];
+
+        testScript =
+          { nodes, ... }:
+          let
+            cfg = nodes.machine;
+            inherit (lib.getAttrFromPath providerRoot nodes.machine) output;
+          in
+          ''
+            from dictdiffer import diff # type: ignore
+
+            username = "${cfg.test.username}"
+            sourceDirectories = [ ${lib.concatMapStringsSep ", " (x: ''"${x}"'') cfg.test.sourceDirectories} ]
+
+            def list_files(dir):
+                files_and_content = {}
+
+                files = machine.succeed(f"""find {dir} -type f""").split("\n")[:-1]
+
+                for f in files:
+                    content = machine.succeed(f"""cat {f}""").strip()
+                    files_and_content[f] = content
+
+                return files_and_content
+
+            def assert_files(dir, files):
+                result = list(diff(list_files(dir), files))
+                if len(result) > 0:
+                    raise Exception("Unexpected files:", result)
+
+            with subtest("Create initial content"):
+                for path in sourceDirectories:
+                    machine.succeed(f"""
+                        mkdir -p {path}
+                        echo repo_fileA_1 > {path}/fileA
+                        echo repo_fileB_1 > {path}/fileB
+
+                        chown {username}: -R {path}
+                        chmod go-rwx -R {path}
+                    """)
+
+                for path in sourceDirectories:
+                    assert_files(path, {
+                        f'{path}/fileA': 'repo_fileA_1',
+                        f'{path}/fileB': 'repo_fileB_1',
+                    })
+
+            with subtest("First backup in repo"):
+                print(machine.succeed("systemctl cat ${output.backupService}"))
+                machine.succeed("systemctl start ${output.backupService}")
+
+            with subtest("New content"):
+                for path in sourceDirectories:
+                    machine.succeed(f"""
+                      echo repo_fileA_2 > {path}/fileA
+                      echo repo_fileB_2 > {path}/fileB
+                      """)
+
+                    assert_files(path, {
+                        f'{path}/fileA': 'repo_fileA_2',
+                        f'{path}/fileB': 'repo_fileB_2',
+                    })
+
+            with subtest("Delete content"):
+                for path in sourceDirectories:
+                    machine.succeed(f"""rm -r {path}/*""")
+
+                    assert_files(path, {})
+
+            with subtest("Restore initial content from repo"):
+                machine.succeed("""${output.restoreScript} restore latest""")
+
+                for path in sourceDirectories:
+                    assert_files(path, {
+                        f'{path}/fileA': 'repo_fileA_1',
+                        f'{path}/fileB': 'repo_fileB_1',
+                    })
+          '';
+      };
+  };
+
+  meta.buildDocsInSandbox = false;
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1529385815be..ef8fb3c00617 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -49,6 +49,7 @@
   ./config/xdg/terminal-exec.nix
   ./config/zram.nix
   ./contracts/default.nix
+  ./contracts/fileBackup.nix
   ./contracts/secret.nix
   ./hardware/acpilight.nix
   ./hardware/all-firmware.nix
