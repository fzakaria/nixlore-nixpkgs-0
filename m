From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Mon, 22 Sep 2025 16:14:06 +0000
Message-ID: <445260.patch.19041ae3ce33@nixpkgs.nixlore.dev>
In-Reply-To: <445260@nixpkgs.nixlore.dev>
References: <445260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445260/commits/19041ae3ce3322e8b9e2247bbe755ffd6ca37d5c
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/lldap.nix | 76 +++++++++++++++-------
 nixos/tests/lldap.nix                      | 49 +++++++++++++-
 2 files changed, 100 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index e21deef91f33..448dbbc2b5b3 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -8,6 +8,25 @@
 let
   cfg = config.services.lldap;
   format = pkgs.formats.toml { };
+
+  ldapUserPassSources = lib.length (
+    lib.filter (x: x) [
+      (cfg.credentials ? LLDAP_LDAP_USER_PASS_FILE)
+      ((cfg.environment.LLDAP_LDAP_USER_PASS or null) != null)
+      ((cfg.environment.LLDAP_LDAP_USER_PASS_FILE or null) != null)
+      ((cfg.settings.ldap_user_pass or null) != null)
+      ((cfg.settings.ldap_user_pass_file or null) != null)
+    ]
+  );
+  jwtSecretSources = lib.length (
+    lib.filter (x: x) [
+      (cfg.credentials ? LLDAP_JWT_SECRET_FILE)
+      ((cfg.environment.LLDAP_JWT_SECRET or null) != null)
+      ((cfg.environment.LLDAP_JWT_SECRET_FILE or null) != null)
+      ((cfg.settings.jwt_secret or null) != null)
+      ((cfg.settings.jwt_secret_file or null) != null)
+    ]
+  );
 in
 {
   options.services.lldap = with lib; {
@@ -15,16 +34,33 @@ in
 
     package = mkPackageOption pkgs "lldap" { };
 
-    environment = mkOption {
-      type = with types; attrsOf str;
+    credentials = mkOption {
+      type = with types; attrsOf path;
       default = { };
       example = {
-        LLDAP_JWT_SECRET_FILE = "/run/lldap/jwt_secret";
-        LLDAP_LDAP_USER_PASS_FILE = "/run/lldap/user_password";
+        LLDAP_JWT_SECRET_FILE = "/run/secrets/lldap-jwt-secret";
+        LLDAP_LDAP_USER_PASS_FILE = "/run/secrets/lldap-admin-password";
+        LLDAP_SMTP_OPTIONS__PASSWORD_FILE = "/run/secrets/smtp-password";
       };
+      description = ''
+        Environment variables with absolute paths to credential files to load
+        on service startup.
+      '';
+    };
+
+    environment = mkOption {
+      type = with types; attrsOf str;
+      default = { };
       description = ''
         Environment variables passed to the service.
         Any config option name prefixed with `LLDAP_` takes priority over the one in the configuration file.
+
+        See [lldap configuration docs] for more environment variables.
+
+        [lldap configuration docs]: https://github.com/lldap/lldap/blob/main/lldap_config.docker_template.toml
+
+        Note: When using the `credentials` option, the corresponding environment variables
+        will be set automatically and should not be specified here.
       '';
     };
 
@@ -108,7 +144,7 @@ in
             description = ''
               Password for default admin password.
 
-              Unsecure: Use `ldap_user_pass_file` settings instead.
+              Unsecure: Use `credentials.LLDAP_LDAP_USER_PASS_FILE` instead.
             '';
           };
 
@@ -174,24 +210,18 @@ in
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
+        "lldap: Using insecure `settings.ldap_user_pass`. Use `credentials.LLDAP_LDAP_USER_PASS_FILE` instead."
       ]
       ++
         lib.optionals
@@ -212,16 +242,14 @@ in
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
           ${lib.getExe cfg.package} run --config-file ${format.generate "lldap_config.toml" cfg.settings}
@@ -235,6 +263,8 @@ in
         Group = "lldap";
         DynamicUser = true;
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        Environment = lib.mapAttrsToList (name: _: "${name}=%d/${name}") cfg.credentials;
+        LoadCredential = lib.mapAttrsToList (name: value: "${name}:${value}") cfg.credentials;
       };
       inherit (cfg) environment;
     };
diff --git a/nixos/tests/lldap.nix b/nixos/tests/lldap.nix
index 8e38d4bdefa3..39d54ca402e3 100644
--- a/nixos/tests/lldap.nix
+++ b/nixos/tests/lldap.nix
@@ -1,6 +1,7 @@
 { ... }:
 let
   adminPassword = "mySecretPassword";
+  credentialPassword = "myCredentialPassword";
 in
 {
   name = "lldap";
@@ -40,6 +41,37 @@ in
               force_ldap_user_pass_reset = false;
             };
           };
+
+        credentialBasedPassword.configuration =
+          { ... }:
+          {
+            services.lldap = {
+              credentials.LLDAP_LDAP_USER_PASS_FILE = toString (
+                pkgs.writeText "credentialPasswordFile" credentialPassword
+              );
+              settings = {
+                ldap_user_pass = lib.mkForce null;
+                force_ldap_user_pass_reset = "always";
+              };
+            };
+          };
+
+        credentialWithJwtSecret.configuration =
+          { ... }:
+          {
+            services.lldap = {
+              credentials = {
+                LLDAP_LDAP_USER_PASS_FILE = toString (pkgs.writeText "credentialPasswordFile" credentialPassword);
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
 
@@ -56,6 +88,7 @@ in
       machine.succeed("curl --location --fail http://localhost:17170/")
 
       adminPassword="${adminPassword}"
+      credentialPassword="${credentialPassword}"
 
       def try_login(user, password, expect_success=True):
           cmd = f'ldapsearch -H ldap://localhost:3890 -D uid={user},ou=people,dc=example,dc=com -b "ou=people,dc=example,dc=com" -w {password}'
@@ -74,14 +107,26 @@ in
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
+      with subtest("credential based password"):
+          machine.succeed('${specializations}/credentialBasedPassword/bin/switch-to-configuration test')
+          try_login("admin", "password",         expect_success=False)
+          try_login("admin", adminPassword,      expect_success=False)
+          try_login("admin", credentialPassword, expect_success=True)
+
+      with subtest("credential with jwt secret"):
+          machine.succeed('${specializations}/credentialWithJwtSecret/bin/switch-to-configuration test')
+          try_login("admin", "password",         expect_success=False)
+          try_login("admin", adminPassword,      expect_success=False)
+          try_login("admin", credentialPassword, expect_success=True)
     '';
 }
