From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pgbackrest: add support for repo cipher
Date: Thu, 27 Aug 2026 04:54:23 +0000
Message-ID: <556914.patch.4245c5895836@nixpkgs.nixlore.dev>
In-Reply-To: <556914@nixpkgs.nixlore.dev>
References: <556914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556914/commits/4245c58958363840b2136ad2d0a4ee4afd323184
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the module does not provide a way to specify repo ciphers.

This PR addresses that by adding a new option
services.pgbackrest.repos.<name>.cipher-pass-file. By taking the file
path only, we ensure the secret is not copied into the nix store.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/services/backup/pgbackrest.nix  | 66 ++++++++++++++++++-
 nixos/tests/pgbackrest/sftp.nix               | 26 +++++++-
 3 files changed, 90 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 8bcecc62dbc1..52e57c85cc0f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -31,6 +31,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `services.pgbackrest.repos.<name>.cipher-pass-file` added: allows to specify the encryption key for a repository.
+
 - Cinnamon has been updated to 6.8, please check the [upstream announcement](https://www.linuxmint.com/rel_adrien_whatsnew.php) for more details.
   - The software rendering session (cinnamon2d) has been removed.
   - `clockenstein` replaces `gnome-calendar`, `unfold` replaces `file-roller`, `velocitty` replaces `gnome-terminal`, and `cinnamon-screenshot` replaces `gnome-screenshot`.
diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
index db078619a58f..37d722e02b96 100644
--- a/nixos/modules/services/backup/pgbackrest.nix
+++ b/nixos/modules/services/backup/pgbackrest.nix
@@ -53,7 +53,14 @@ let
     ];
 
   fullConfig = {
-    global = normalize (cfg.settings // flattenWithIndex cfg.repos "repo");
+    # cipher-pass-file is not a pgBackRest option, it is turned into
+    # cipher-pass in a separate config file at runtime.
+    global = normalize (
+      cfg.settings
+      // flattenWithIndex (lib.mapAttrs (
+        _: repo: removeAttrs repo [ "cipher-pass-file" ]
+      ) cfg.repos) "repo"
+    );
   }
   // lib.mapAttrs' (
     cmd: settings: lib.nameValuePair "global:${cmd}" (normalize settings)
@@ -101,15 +108,22 @@ let
   # paths that need to be accessed by all members of the pgbackrest group,
   # e.g. the postgresql user and the pgbackrest user
   groupPaths = pathsFor "lock-path";
+
+  # pgBackRest automatically reads the .conf files in this directory
+  secretsPath = "/run/pgbackrest-secrets";
+  secretsFile = "${secretsPath}/cipher-pass.conf";
+
+  cipherPassOptions = flattenWithIndex (lib.mapAttrs (
+    _: repo: lib.optionalAttrs (repo.cipher-pass-file != null) { cipher-pass = repo.cipher-pass-file; }
+  ) cfg.repos) "repo";
 in
 
 {
   # TODO: Add enableServer option and corresponding pgBackRest TLS server service.
   # TODO: Write wrapper around pgbackrest to turn --repo=<name> into --repo=<number>
-  # The following two are dependent on improvements upstream:
+  # The following is dependent on improvements upstream:
   #   https://github.com/pgbackrest/pgbackrest/issues/2621
   # TODO: Add support for more repository types
-  # TODO: Support passing encryption key safely
   options.services.pgbackrest = {
     enable = lib.mkEnableOption "pgBackRest";
 
@@ -158,6 +172,15 @@ in
                 '';
               };
 
+              options.cipher-pass-file = lib.mkOption {
+                type = nullOr externalPath;
+                default = null;
+                description = ''
+                  Path to a file containing the repository passphrase.
+                '';
+                example = "/run/secrets/pgbackrest-cipher-pass";
+              };
+
               # The following options should not be used; they would store secrets in the store.
               options.azure-key = disabledOption;
               options.cipher-pass = disabledOption;
@@ -434,6 +457,9 @@ in
           {
             description = "pgBackRest job ${job} for stanza ${stanza}";
 
+            requires = lib.optional (cipherPassOptions != { }) "pgbackrest-secrets.service";
+            after = lib.optional (cipherPassOptions != { }) "pgbackrest-secrets.service";
+
             serviceConfig = {
               User = "pgbackrest";
               Group = "pgbackrest";
@@ -467,6 +493,40 @@ in
         ) namedJobs;
       }
 
+      (lib.mkIf (cipherPassOptions != { }) {
+        environment.etc."pgbackrest/conf.d".source = secretsPath;
+
+        systemd.tmpfiles.settings.pgbackrest.${secretsPath}.d = {
+          user = "pgbackrest";
+          group = "pgbackrest";
+          mode = "0750";
+        };
+
+        systemd.services.pgbackrest-secrets = {
+          description = "Repository passphrases for pgBackRest";
+          wantedBy = [ "multi-user.target" ];
+          before = [ "postgresql.service" ] ++ lib.mapAttrsToList (name: _: "${name}.service") namedJobs;
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            User = "pgbackrest";
+            Group = "pgbackrest";
+            UMask = "0027";
+            LoadCredential = lib.mapAttrsToList (option: file: "${option}:${file}") cipherPassOptions;
+          };
+          script = ''
+            echo "[global]" > "${secretsFile}.new"
+            ${lib.concatLines (
+              lib.mapAttrsToList (
+                option: _:
+                ''printf '%s=%s\n' ${option} "$(cat "$CREDENTIALS_DIRECTORY/${option}")" >> "${secretsFile}.new"''
+              ) cipherPassOptions
+            )}
+            mv "${secretsFile}.new" "${secretsFile}"
+          '';
+        };
+      })
+
       # The default stanza is set up for the local postgresql instance.
       # It does not backup automatically, the systemd timer still needs to be set.
       (lib.mkIf config.services.postgresql.enable {
diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
index 1258e00c6079..a4fb7a0606d4 100644
--- a/nixos/tests/pgbackrest/sftp.nix
+++ b/nixos/tests/pgbackrest/sftp.nix
@@ -2,6 +2,9 @@
 let
   inherit (import ../ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
   backupPath = "/home/backup";
+  cipherPassFile = "/run/cipher-pass";
+  cipherPass = "my_cipher";
+  cipherType = "aes-256-cbc";
 in
 {
   name = "pgbackrest-sftp";
@@ -20,17 +23,30 @@ in
         '';
       };
 
+      # Stands in for a secret manager: root-only passphrase file provided at runtime.
+      systemd.services.cipher-pass = {
+        wantedBy = [ "pgbackrest-secrets.service" ];
+        before = [ "pgbackrest-secrets.service" ];
+        serviceConfig.Type = "oneshot";
+        script = ''
+          install -m 0400 /dev/null ${cipherPassFile}
+          echo -n "${cipherPass}" > ${cipherPassFile}
+        '';
+      };
+
       services.pgbackrest = {
         enable = true;
         repos.backup = {
           type = "sftp";
-          path = "/home/backup";
+          path = backupPath;
           sftp-host-key-check-type = "none";
           sftp-host-key-hash-type = "sha256";
           sftp-host-user = "backup";
           sftp-private-key-file = "/var/lib/pgbackrest/sftp_key";
           # speedup for transferring the 970 files in this test
           bundle = true;
+          cipher-type = cipherType;
+          cipher-pass-file = cipherPassFile;
         };
 
         # speedup for the test
@@ -81,6 +97,14 @@ in
         primary.succeed("sudo -u pgbackrest pgbackrest --stanza=default stanza-create", timeout=10)
         primary.succeed("sudo -u pgbackrest pgbackrest --stanza=default check")
 
+        # The passphrase reaches pgBackRest without passing through the store.
+        primary.fail("grep -r '${cipherPass}' /etc/pgbackrest/pgbackrest.conf")
+        primary.succeed("sudo -u postgres test -r /etc/pgbackrest/conf.d/cipher-pass.conf")
+        assert "640 pgbackrest pgbackrest" in primary.succeed(
+            "stat -c '%a %U %G' /etc/pgbackrest/conf.d/cipher-pass.conf"
+        )
+        assert "${cipherType}" in primary.succeed("sudo -u pgbackrest pgbackrest --stanza=default info")
+
         primary.systemctl("start pgbackrest-default-future")
 
         # corrupt cluster
