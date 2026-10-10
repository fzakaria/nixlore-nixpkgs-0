From: "koral" <mail@cmoreau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/glances: add passwordFile option
Date: Sat, 10 Oct 2026 22:02:20 +0000
Message-ID: <572617.patch.57851febe187@nixpkgs.nixlore.dev>
In-Reply-To: <572617@nixpkgs.nixlore.dev>
References: <572617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572617/commits/57851febe187c8cdc9df52312e17f75fe4206e14
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/glances.md  | 21 ++++++
 nixos/modules/services/monitoring/glances.nix | 64 ++++++++++++++++++-
 nixos/tests/glances.nix                       | 25 ++++++++
 3 files changed, 109 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/glances.md b/nixos/modules/services/monitoring/glances.md
index 071b2480ec2c..467f0d1a44f6 100644
--- a/nixos/modules/services/monitoring/glances.md
+++ b/nixos/modules/services/monitoring/glances.md
@@ -18,3 +18,24 @@ Use the following configuration to start a public instance of Glances locally:
   };
 }
 ```
+
+# Password protection {#module-serives-glances-password-protection}
+
+Protect the web and server interfaces with a password by pointing
+{option}`services.glances.passwordFile` at a file containing the plain-text
+password, for example as provided by [sops-nix](https://github.com/Mic92/sops-nix)
+or [agenix](https://github.com/ryantm/agenix):
+
+```nix
+{
+  services.glances = {
+    enable = true;
+    passwordFile = config.sops.secrets."glances/password".path;
+  };
+}
+```
+
+At startup the module reads the password from the secret file, hashes it and
+stores the hash in a runtime directory that only the service can read. Clients
+authenticate with {option}`services.glances.username` (default `glances`) and
+the password.
diff --git a/nixos/modules/services/monitoring/glances.nix b/nixos/modules/services/monitoring/glances.nix
index 1b6b727fec21..9962d5ae64d0 100644
--- a/nixos/modules/services/monitoring/glances.nix
+++ b/nixos/modules/services/monitoring/glances.nix
@@ -9,22 +9,27 @@ let
   cfg = config.services.glances;
 
   inherit (lib)
+    escapeShellArg
     getExe
     maintainers
     mkEnableOption
     mkOption
     mkIf
     mkPackageOption
+    optionalString
     ;
 
   inherit (lib.types)
     bool
     listOf
+    nullOr
+    path
     port
     str
     ;
 
   inherit (utils)
+    escapeSystemdExecArg
     escapeSystemdExecArgs
     ;
 
@@ -41,6 +46,34 @@ in
       default = 61208;
     };
 
+    username = mkOption {
+      description = ''
+        Username the clients use to authenticate against the glances web or
+        server interface. Only relevant when {option}`passwordFile` is set.
+      '';
+      type = str;
+      default = "glances";
+    };
+
+    passwordFile = mkOption {
+      description = ''
+        Path to a file that contains the plain-text password used to protect
+        the glances web or server interface. The default username is
+        {option}`username`.
+
+        Provide the password this way to keep it out of the nix store, for
+        example with sops-secrets or agenix. The module reads it from the
+        secret file and hashes it in a pre-start step.
+
+        When you set your own configuration file through {option}`extraArgs`,
+        make sure it does not define `local_password_path` in the
+        `[passwords]` section.
+      '';
+      type = nullOr path;
+      default = null;
+      example = "/run/secrets/glances/password";
+    };
+
     openFirewall = mkOption {
       description = "Open port in the firewall for glances.";
       type = bool;
@@ -75,7 +108,36 @@ in
       serviceConfig = {
         Type = "simple";
         DynamicUser = true;
-        ExecStart = "${getExe cfg.package} --port ${toString cfg.port} ${escapeSystemdExecArgs cfg.extraArgs}";
+        ExecStart = "${getExe cfg.package} --port ${toString cfg.port} ${escapeSystemdExecArgs cfg.extraArgs}${
+          optionalString (cfg.passwordFile != null) " -u ${escapeSystemdExecArg cfg.username} --password"
+        }";
+        ExecStartPre = mkIf (cfg.passwordFile != null) (
+          pkgs.writeShellScript "glances-password" ''
+            # Restrict the hashed password file to the service account
+            umask 077
+            mkdir -p /run/glances/glances
+            ${getExe pkgs.python3} - \
+              '/run/glances/glances/${escapeShellArg cfg.username}.pwd' \
+              /run/credentials/glances.service/glances-password <<'PYEOF'
+            import hashlib
+            import os
+            import sys
+            import uuid
+
+            with open(sys.argv[2], "rb") as secret:
+                password = secret.read().rstrip(b"\r\n")
+
+            salt = uuid.uuid4().hex
+            digest = hashlib.pbkdf2_hmac("sha256", password, salt.encode(), 100000, dklen=128).hex()
+            os.makedirs(os.path.dirname(sys.argv[1]), mode=0o700, exist_ok=True)
+            with open(sys.argv[1], "w") as pwd:
+                pwd.write(salt + "$" + digest)
+            PYEOF
+          ''
+        );
+        Environment = mkIf (cfg.passwordFile != null) [ "XDG_CONFIG_HOME=/run/glances" ];
+        LoadCredential = mkIf (cfg.passwordFile != null) [ "glances-password:${cfg.passwordFile}" ];
+        RuntimeDirectory = mkIf (cfg.passwordFile != null) "glances";
         Restart = "on-failure";
 
         NoNewPrivileges = true;
diff --git a/nixos/tests/glances.nix b/nixos/tests/glances.nix
index a5f07b53386e..473474aa469a 100644
--- a/nixos/tests/glances.nix
+++ b/nixos/tests/glances.nix
@@ -20,6 +20,15 @@
           port = 5678;
         };
       };
+
+    machine_password =
+      { pkgs, ... }:
+      {
+        services.glances = {
+          enable = true;
+          passwordFile = pkgs.writeText "glances-password" "secret-password\n";
+        };
+      };
   };
 
   testScript = ''
@@ -30,6 +39,22 @@
     machine_custom_port.start()
     machine_custom_port.wait_for_unit("glances.service")
     machine_custom_port.wait_for_open_port(5678)
+
+    machine_password.start()
+    machine_password.wait_for_unit("glances.service")
+    machine_password.wait_for_open_port(61208)
+
+    # The status endpoint is reachable without authentication
+    machine_password.succeed("curl -fs http://127.0.0.1:61208/api/4/status")
+
+    # Sensitive endpoints require authentication
+    machine_password.fail("curl -fs http://127.0.0.1:61208/api/4/pluginslist")
+    machine_password.fail("curl -fs -u glances:wrong-password http://127.0.0.1:61208/api/4/pluginslist")
+
+    # The password read from services.glances.passwordFile is accepted
+    machine_password.succeed(
+      "curl -fs -u glances:secret-password http://127.0.0.1:61208/api/4/pluginslist"
+    )
   '';
 
   meta.maintainers = [ lib.maintainers.claha ];
