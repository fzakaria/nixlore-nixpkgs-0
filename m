From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/versitygw: avoid privileged IAM seeding
Date: Thu, 26 Nov 2026 21:53:57 +0000
Message-ID: <593874.patch.d56787eb9903@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/d56787eb9903f9aef5774eb1e97b804b16a9afeb
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-terra)
---
 .../services/web-servers/versitygw.nix        | 13 ++++-----
 nixos/tests/versitygw.nix                     | 28 +++++++++++++++++++
 2 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-servers/versitygw.nix b/nixos/modules/services/web-servers/versitygw.nix
index bff0ec060b68..5e3a9d49a990 100644
--- a/nixos/modules/services/web-servers/versitygw.nix
+++ b/nixos/modules/services/web-servers/versitygw.nix
@@ -12,13 +12,10 @@ let
   iamDirectory = "${stateDirectory}/iam";
   seedUsers = pkgs.writeShellScript "versitygw-seed-users" ''
     set -eu
-    ${pkgs.coreutils}/bin/install -d -m 0700 \
-      -o ${lib.escapeShellArg cfg.user} -g ${lib.escapeShellArg cfg.group} \
-      ${lib.escapeShellArg iamDirectory}
+    ${pkgs.coreutils}/bin/install -d -m 0700 ${lib.escapeShellArg iamDirectory}
     ${lib.optionalString (cfg.usersFile != null) ''
       ${pkgs.coreutils}/bin/install -m 0600 \
-        -o ${lib.escapeShellArg cfg.user} -g ${lib.escapeShellArg cfg.group} \
-        ${lib.escapeShellArg cfg.usersFile} ${lib.escapeShellArg "${iamDirectory}/users.json"}
+        "$CREDENTIALS_DIRECTORY/users.json" ${lib.escapeShellArg "${iamDirectory}/users.json"}
     ''}
   '';
 in
@@ -78,6 +75,8 @@ in
       description = ''
         Runtime JSON IAM account store, copied to /var/lib/versitygw/iam/users.json
         with mode 0600 before every start. The source may be owned by root.
+        It is loaded as a systemd credential, subject to systemd's total
+        credential size limit (currently 1 MB per service).
         Use an absolute path as a string to keep account secrets out of the
         Nix store. When set, accounts created through the admin API are
         discarded on restart; otherwise the gateway manages its own IAM store.
@@ -155,8 +154,8 @@ in
         StateDirectory = "versitygw";
         StateDirectoryMode = "0700";
         EnvironmentFile = cfg.environmentFile;
-        # Read root-owned account secrets without granting the gateway root privileges.
-        ExecStartPre = "+${seedUsers}";
+        LoadCredential = lib.optional (cfg.usersFile != null) "users.json:${toString cfg.usersFile}";
+        ExecStartPre = seedUsers;
         ExecStart = utils.escapeSystemdExecArgs [
           (lib.getExe cfg.package)
           "--iam-dir"
diff --git a/nixos/tests/versitygw.nix b/nixos/tests/versitygw.nix
index ed4a7cafadc4..61508a44756a 100644
--- a/nixos/tests/versitygw.nix
+++ b/nixos/tests/versitygw.nix
@@ -91,8 +91,25 @@ in
     ];
   };
 
+  nodes.unseeded = {
+    virtualisation.memorySize = 1024;
+    services.versitygw = {
+      enable = true;
+      rootDirectory = "/srv/versitygw";
+      environmentFile = "/run/versitygw-test/root.env";
+      settings.VGW_PORT = "127.0.0.1:7070";
+    };
+    systemd.tmpfiles.rules = [
+      "d /run/versitygw-test 0700 root root -"
+      "C /run/versitygw-test/root.env 0600 root root - ${rootEnvironment}"
+    ];
+  };
+
   testScript = ''
     start_all()
+    unseeded.wait_for_unit("versitygw.service")
+    unseeded.wait_for_open_port(7070)
+    unseeded.succeed("test -d /var/lib/versitygw/iam")
     machine.wait_for_unit("versitygw.service")
     machine.wait_for_open_port(7070)
 
@@ -109,6 +126,17 @@ in
         machine.wait_for_open_port(7070)
         machine.succeed("${checkS3} verify")
 
+    with subtest("IAM symlink cannot modify a root-owned directory"):
+        machine.succeed("systemctl stop versitygw.service")
+        machine.succeed("mkdir -m 0755 /root/iam-target; echo sentinel > /root/iam-target/users.json")
+        machine.succeed("mv /var/lib/versitygw/iam /var/lib/versitygw/iam-backup")
+        machine.succeed("runuser -u versitygw -- ln -s /root/iam-target /var/lib/versitygw/iam")
+        status, _ = machine.execute("systemctl start versitygw.service")
+        assert status != 0
+        assert machine.succeed("stat -c '%U:%G:%a' /root/iam-target").strip() == "root:root:755"
+        assert machine.succeed("cat /root/iam-target/users.json").strip() == "sentinel"
+
     machine.shutdown()
+    unseeded.shutdown()
   '';
 }
