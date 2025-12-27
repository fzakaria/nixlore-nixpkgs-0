From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Sat, 27 Dec 2025 14:11:54 +0000
Message-ID: <474559.patch.6194718fbf6b@nixpkgs.nixlore.dev>
In-Reply-To: <474559@nixpkgs.nixlore.dev>
References: <474559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474559/commits/6194718fbf6bc25b38b6f8fc9847d778c2979857
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/lldap.nix | 72 ++++++++++++++--------
 nixos/tests/lldap.nix                      | 47 +++++++++++++-
 2 files changed, 93 insertions(+), 26 deletions(-)

diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index 1680965573c9..2a27f8066f86 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -8,6 +8,30 @@
 let
   cfg = config.services.lldap;
   format = pkgs.formats.toml { };
+
+  ldapUserPassSources = lib.count (x: x != null) [
+    (cfg.environment.LLDAP_LDAP_USER_PASS or null)
+    (cfg.environment.LLDAP_LDAP_USER_PASS_FILE or null)
+    (cfg.settings.ldap_user_pass or null)
+    (cfg.settings.ldap_user_pass_file or null)
+  ];
+  jwtSecretSources = lib.count (x: x != null) [
+    (cfg.environment.LLDAP_JWT_SECRET or null)
+    (cfg.environment.LLDAP_JWT_SECRET_FILE or null)
+    (cfg.settings.jwt_secret or null)
+    (cfg.settings.jwt_secret_file or null)
+  ];
+
+  envVarToCredName = varName: lib.toLower varName;
+
+  # Partition environment variables into regular and file-based (_FILE suffix)
+  regularEnv = lib.filterAttrs (name: _value: !(lib.hasSuffix "_FILE" name)) cfg.environment;
+  fileBasedEnv = lib.filterAttrs (name: _value: lib.hasSuffix "_FILE" name) cfg.environment;
+
+  # Transform file-based env vars to point to credentials directory
+  fileBasedEnvTransformed = lib.mapAttrs (
+    varName: _secretPath: "%d/${envVarToCredName varName}"
+  ) fileBasedEnv;
 in
 {
   options.services.lldap = with lib; {
@@ -18,14 +42,19 @@ in
     environment = mkOption {
       type = with types; attrsOf str;
       default = { };
-      example = {
-        LLDAP_JWT_SECRET_FILE = "/run/lldap/jwt_secret";
-        LLDAP_LDAP_USER_PASS_FILE = "/run/lldap/user_password";
-      };
       description = ''
         Environment variables passed to the service.
         Any config option name prefixed with `LLDAP_` takes priority over the one in the configuration file.
+
+        See [lldap configuration docs] for more environment variables.
+
+        [lldap configuration docs]: https://github.com/lldap/lldap/blob/main/lldap_config.docker_template.toml
       '';
+      example = {
+        LLDAP_JWT_SECRET_FILE = "/run/secrets/lldap-jwt-secret";
+        LLDAP_LDAP_USER_PASS_FILE = "/run/secrets/lldap-admin-password";
+        LLDAP_SMTP_OPTIONS__PASSWORD_FILE = "/run/secrets/smtp-password";
+      };
     };
 
     environmentFile = mkOption {
@@ -108,7 +137,7 @@ in
             description = ''
               Password for default admin password.
 
-              Unsecure: Use `ldap_user_pass_file` settings instead.
+              Unsecure: Use `environment.LLDAP_LDAP_USER_PASS_FILE` instead.
             '';
           };
 
@@ -174,24 +203,18 @@ in
   config = lib.mkIf cfg.enable {
     assertions = [
       {
-        assertion =
-          (cfg.settings.ldap_user_pass_file or null) != null
-          || (cfg.settings.ldap_user_pass or null) != null
-          || (cfg.environment.LLDAP_LDAP_USER_PASS_FILE or null) != null;
-        message = "lldap: Default admin user password must be set. Please set the `ldap_user_pass` or better the `ldap_user_pass_file` setting. Alternatively, you can set the `LLDAP_LDAP_USER_PASS_FILE` environment variable.";
+        assertion = ldapUserPassSources <= 1;
+        message = "lldap: Admin password should be configured via only one method.";
       }
       {
-        assertion =
-          (cfg.settings.ldap_user_pass_file or null) == null || (cfg.settings.ldap_user_pass or null) == null;
-        message = "lldap: Both `ldap_user_pass` and `ldap_user_pass_file` settings should not be set at the same time. Set one to `null`.";
+        assertion = jwtSecretSources <= 1;
+        message = "lldap: JWT secret should be configured via only one method.";
       }
     ];
 
     warnings =
       lib.optionals (cfg.settings.ldap_user_pass or null != null) [
-        ''
-          lldap: Unsecure `ldap_user_pass` setting is used. Prefer `ldap_user_pass_file` instead.
-        ''
+        "lldap: Using insecure `settings.ldap_user_pass`. Use `environment.LLDAP_LDAP_USER_PASS_FILE` instead."
       ]
       ++
         lib.optionals
@@ -212,20 +235,19 @@ in
       wantedBy = [ "multi-user.target" ];
       # lldap defaults to a hardcoded `jwt_secret` value if none is provided, which is bad, because
       # an attacker could create a valid admin jwt access token fairly trivially.
-      # Because there are 3 different ways `jwt_secret` can be provided, we check if any one of them is present,
+      # Because there are multiple ways `jwt_secret` can be provided, we check if any one of them is present,
       # and if not, bootstrap a secret in `/var/lib/lldap/jwt_secret_file` and give that to lldap.
       script =
-        lib.optionalString (!cfg.settings ? jwt_secret) ''
-          if [[ -z "$LLDAP_JWT_SECRET_FILE" ]] && [[ -z "$LLDAP_JWT_SECRET" ]]; then
-            if [[ ! -e "./jwt_secret_file" ]]; then
-              ${lib.getExe pkgs.openssl} rand -base64 -out ./jwt_secret_file 32
-            fi
-            export LLDAP_JWT_SECRET_FILE="./jwt_secret_file"
+        lib.optionalString (jwtSecretSources == 0) ''
+          if [[ ! -e "./jwt_secret_file" ]]; then
+            ${lib.getExe pkgs.openssl} rand -base64 -out ./jwt_secret_file 32
           fi
+          export LLDAP_JWT_SECRET_FILE="./jwt_secret_file"
         ''
         + ''
           exec ${lib.getExe cfg.package} run --config-file ${format.generate "lldap_config.toml" cfg.settings}
         '';
+      environment = regularEnv // fileBasedEnvTransformed;
       serviceConfig = {
         StateDirectory = "lldap";
         StateDirectoryMode = "0750";
@@ -235,8 +257,10 @@ in
         Group = "lldap";
         DynamicUser = true;
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        LoadCredential = lib.mapAttrsToList (
+          varName: secretPath: "${envVarToCredName varName}:${secretPath}"
+        ) fileBasedEnv;
       };
-      inherit (cfg) environment;
     };
   };
 }
diff --git a/nixos/tests/lldap.nix b/nixos/tests/lldap.nix
index 8e38d4bdefa3..647e5af23ab1 100644
--- a/nixos/tests/lldap.nix
+++ b/nixos/tests/lldap.nix
@@ -1,6 +1,7 @@
 { ... }:
 let
   adminPassword = "mySecretPassword";
+  envPassword = "myEnvPassword";
 in
 {
   name = "lldap";
@@ -40,6 +41,35 @@ in
               force_ldap_user_pass_reset = false;
             };
           };
+
+        envBasedPassword.configuration =
+          { ... }:
+          {
+            services.lldap = {
+              environment.LLDAP_LDAP_USER_PASS_FILE = toString (pkgs.writeText "envPasswordFile" envPassword);
+              settings = {
+                ldap_user_pass = lib.mkForce null;
+                force_ldap_user_pass_reset = "always";
+              };
+            };
+          };
+
+        envWithJwtSecret.configuration =
+          { ... }:
+          {
+            services.lldap = {
+              environment = {
+                LLDAP_LDAP_USER_PASS_FILE = toString (pkgs.writeText "envPasswordFile" envPassword);
+                LLDAP_JWT_SECRET_FILE = toString (
+                  pkgs.writeText "jwtSecretFile" "my-super-secret-jwt-key-for-testing"
+                );
+              };
+              settings = {
+                ldap_user_pass = lib.mkForce null;
+                force_ldap_user_pass_reset = "always";
+              };
+            };
+          };
       };
     };
 
@@ -56,6 +86,7 @@ in
       machine.succeed("curl --location --fail http://localhost:17170/")
 
       adminPassword="${adminPassword}"
+      envPassword="${envPassword}"
 
       def try_login(user, password, expect_success=True):
           cmd = f'ldapsearch -H ldap://localhost:3890 -D uid={user},ou=people,dc=example,dc=com -b "ou=people,dc=example,dc=com" -w {password}'
@@ -74,14 +105,26 @@ in
           try_login("admin", "password",    expect_success=True)
           try_login("admin", adminPassword, expect_success=False)
 
-      with subtest("different admin password"):
+      with subtest("different admin password with file setting"):
           machine.succeed('${specializations}/differentAdminPassword/bin/switch-to-configuration test')
           try_login("admin", "password",    expect_success=False)
           try_login("admin", adminPassword, expect_success=True)
 
       with subtest("change admin password has no effect"):
-          machine.succeed('${specializations}/differentAdminPassword/bin/switch-to-configuration test')
+          machine.succeed('${specializations}/changeAdminPassword/bin/switch-to-configuration test')
           try_login("admin", "password",    expect_success=False)
           try_login("admin", adminPassword, expect_success=True)
+
+      with subtest("env based password"):
+          machine.succeed('${specializations}/envBasedPassword/bin/switch-to-configuration test')
+          try_login("admin", "password",    expect_success=False)
+          try_login("admin", adminPassword, expect_success=False)
+          try_login("admin", envPassword,   expect_success=True)
+
+      with subtest("env with jwt secret"):
+          machine.succeed('${specializations}/envWithJwtSecret/bin/switch-to-configuration test')
+          try_login("admin", "password",         expect_success=False)
+          try_login("admin", adminPassword,      expect_success=False)
+          try_login("admin", envPassword, expect_success=True)
     '';
 }
