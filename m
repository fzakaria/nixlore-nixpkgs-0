From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/acme: introduce systemd service for account creation, add accountKeyType option
Date: Wed, 09 Dec 2026 23:19:39 +0000
Message-ID: <600089.patch.77d87383aa9a@nixpkgs.nixlore.dev>
In-Reply-To: <600089@nixpkgs.nixlore.dev>
References: <600089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600089/commits/77d87383aa9a0aaf85f430190496d24645b6e59e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal of this change is to uncouple the keyType used for certificate
creation and the one used for account creation.
This is also the preperation for introducing a way to change the key of
an account without changing the account id/url using the `keyChange` API.

`lego run` doesn't support specifying the account key type, so we need to
use the `lego accounts register` tool for this.

This change simplifies the account handling generally: rather than having
a systemd target unit which orchestrates the cert order-renew units, so
that per account only one runs, we have a dedicated systemd serivce unit
per account with relations to the cert order-renew units.

Code changes reasoning:

- The `MIGRATION_LOCK` is no longer necessary as with the
  `acme-accounts-{hash}.service` unit, there is only one place where the
  migration happens and systemd keeps track that it doesn't run
  concurrently.
- The systemd `acme-account-{hash}` target can be removed, as outlined
  above.
- Introducing `accountHash` into the cert hash leads to a reliable reissue
  if the account changed. As in the next commit, we change the default
  keyType, we will reissue all certificates regardless.

About the test changes:

- dns01: With the new code comment that contains `lego run`, the test
  needed an adjustment
- http01 migration_{serial,parallel} As the migration now runs in the
  `acme-account-{hash}.service`, the migration code also needs to move
  there.
- http01 accountkeytype: This is a new subtest that tests that a change
  of the `accountKeyType` actually requests a new account with that key
  type.
- http01 add_cert_and_domain: This tested previously that the account
  leader functionality works by having both acme cert lego instances
  listening on the same HTTP port. As we now outsourced the account
  creation into a seperate unit, this doesn't make sense. Therefore,
  I reduced this test so that it only tests extending an existing
  certificate. The concurrency functionality is already tested in the
  `concurrency` subtest
- http01 preservation: I argue that this previously didn't test the right
  thing. In the base configuration of the test, we use hostmaster@example.test
  as email. Therefore the preservation test is also using that. However
  we used to compare the certificate it issues/reuses against the
  certificate issued in `emailplaceholder` which uses the lego default
  email of `noemail@example.com`.
  I changed this, so it actually checks against the cert issued with the
  same account.
- legacy_account_hash has been removed, as due to the change of the
  account hashing mechanism, it doesn't has the intended effect anymore
  (confirmed by @m1cr0man)

(cherry picked from commit e4a7457d347eb86ef0d8c55e455a4a64436fe65d)
---
 .../manual/release-notes/rl-2611.section.md   |   3 +
 nixos/modules/security/acme/default.nix       | 134 +++++++++++-------
 nixos/tests/acme/dns01.nix                    |   4 +-
 nixos/tests/acme/http01-builtin.nix           | 116 ++++++++-------
 4 files changed, 157 insertions(+), 100 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e6110253ee7d..3f9f56323e12 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -370,6 +370,9 @@
     - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
   Users who previously disabled `dnsPropagationCheck` should review which checks they want to disable and configure the corresponding new options. Disabling both preserves the previous behavior.
 
+- `security.acme.*.accountKeyType` is now a separate option that specifies the key type used for the ACME account, rather than reusing `seurity.acme.*.keyType`. If you previously modified `security.acme.*.keyType`, you should also set `security.acme.*.accountKeyType` to the same value to ensure that the existing ACME account continues to be used.
+  Users who have configured a CAA DNS record with an explicit `accountUri` tag are only affected, if they previously set `security.acme.*.keyType` to a custom value. To avoid any issues, you can either update the CAA record or set `security.acme.*.accountKeyType` to the value previously configured for `security.acme.*.keyType`.
+
 - `authentik` has been updated to 2026.5.3, which changes the default listen address from `0.0.0.0` to `[::]`.
   IPv4-only deployments might need to adjust their listen settings.
   Deployments running the server and worker in the same network namespace must also set at least the worker
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index e6e58d4a06ef..57704933df40 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -23,10 +23,9 @@ let
     mkHash (
       lib.concatStringsSep " " [
         (toString acmeServer)
-        data.keyType
+        data.accountKeyType
         (if (data.email != null) then data.email else placeholderEmail)
       ]
-
     );
   accountDirRoot = "/var/lib/acme/.lego/accounts/";
 
@@ -77,6 +76,12 @@ let
     lib.unique (map (certAttrs: certAttrs.webroot) (lib.attrValues config.security.acme.certs))
   );
 
+  accounts = lib.concatMapAttrs (name: conf: {
+    ${mkAccountHash conf.server conf} = {
+      inherit (conf) accountKeyType server email;
+    };
+  }) cfg.certs;
+
   # There are many services required to make cert renewals work.
   # They all follow a common structure:
   #   - They inherit this commonServiceConfig
@@ -237,7 +242,8 @@ let
           ${lib.concatStringsSep " " data.extraLegoRunFlags} -
           ${lib.concatStringsSep " " data.extraLegoRenewFlags} -
           ${toString acmeServer} ${toString data.dnsProvider}
-          ${toString data.ocspMustStaple} ${data.keyType}
+          ${toString data.ocspMustStaple} ${data.keyType} -
+          ${toString accountHash}
         ''
         + lib.optionalString (data.csr != null) " - ${data.csr}"
         + lib.optionalString (data.profile != null) " - ${data.profile}";
@@ -287,6 +293,7 @@ let
         "--path"
         "."
       ]
+      # e-mail is added here so that lego can find the account
       ++ lib.optionals (data.email != null) [
         "--email"
         data.email
@@ -459,12 +466,16 @@ let
           "acme-setup.service"
           "nss-lookup.target"
           "acme-${cert}.service"
+          "acme-account-${accountHash}.service"
         ];
         wants = [
           "network-online.target"
           "acme-setup.service"
           "acme-${cert}.service"
         ];
+        requires = [
+          "acme-account-${accountHash}.service"
+        ];
         # Ensure that certificates are generated if people use `security.acme.certs`
         # without having/declaring other systemd units that depend on the cert.
 
@@ -584,21 +595,18 @@ let
             }
           }
 
-          # Multiple certificates can share an account. Serialize the check and
-          # migration because lego v5 moves the shared key out of keys/.
-          exec {MIGRATION_LOCK_FD}> "${lockdir}migration-${accountHash}.lock"
-          ${pkgs.flock}/bin/flock "$MIGRATION_LOCK_FD"
-          if [ -n "$(find accounts -path '*/keys/*.key' -print -quit)" ]; then
-            printf 'Y\n' | lego migrate --account-only --path .
+          # Saftey belt: check whether the account key exists.
+          # If not, something went wrong and we could run into concurrency and permssion issues here,
+          # when lego run would try to create the account
+          if [ ! -n "$(find accounts -name ${
+            lib.escapeShellArg (if (data.email != null) then data.email else placeholderEmail)
+          }.key)" ]; then
+            echo "The account key doesn't exist even though it should have been created by acme-account-${accountHash}.service" >&2
+            exit 1
           fi
-          exec {MIGRATION_LOCK_FD}>&-
 
           # Check if the existing certificate can be renewed.
-          # We also need an account key. Avoids #190493
-          if [ -e '${certificateKey}' ] && [ -e 'certificates/${keyName}.crt' ] && \
-            [ -n "$(find accounts -name '${
-              if (data.email != null) then data.email else placeholderEmail
-            }.key')" ];
+          if [ -e '${certificateKey}' ] && [ -e 'certificates/${keyName}.crt' ];
           then
             # Even if a cert is not expired, it may be revoked by the CA.
             # Try to renew, and silently fail if the cert is not expired.
@@ -647,8 +655,6 @@ let
               chown -R ${user}:${data.group} "$fixpath"
             fi
           done
-          # Also ensure safer permissions on the account directory.
-          chmod -R u=rwX,g=,o= accounts/.
         '';
       };
     };
@@ -819,6 +825,16 @@ let
           '';
         };
 
+        accountKeyType = lib.mkOption {
+          type = lib.types.str;
+          inherit (defaultAndText "accountKeyType" "ec256") default defaultText;
+          description = ''
+            Key type to use for ACME account private keys.
+            For an up to date list of supported values check the --key-type option
+            at <https://go-acme.github.io/lego/references/ref-flags/#lego-accounts-register>.
+          '';
+        };
+
         listenHTTP = lib.mkOption {
           type = lib.types.nullOr lib.types.str;
           inherit (defaultAndText "listenHTTP" null) default defaultText;
@@ -1283,55 +1299,73 @@ in
 
       systemd.services =
         let
+          accountService =
+            account: conf:
+            let
+              opts = lib.escapeShellArgs (
+                [
+                  "--path"
+                  "."
+                  "--accept-tos" # Checking the option is covered by the assertions
+                  "--key-type"
+                  conf.accountKeyType
+                  "--server"
+                  conf.server
+                ]
+                ++ lib.optionals (conf.email != null) [
+                  "--email"
+                  conf.email
+                ]
+              );
+            in
+            {
+              after = [ "acme-setup.service" ];
+              description = "Ensure ACME account ${account}";
+              path = [ pkgs.lego ];
+              serviceConfig = commonServiceConfig // {
+                StateDirectory = [
+                  "acme/.lego/accounts/${account}"
+                ];
+                BindPaths = [
+                  "${accountDirRoot}${account}:/tmp/accounts"
+                ];
+              };
+              script = ''
+                ${lib.optionalString cfg.defaults.enableDebugLogs "set -x"}
+                set -euo pipefail
+                # Migrate the account directory, if it exists.
+                if [ -n "$(find accounts -path '*/keys/*.key' -print -quit)" ]; then
+                  printf 'Y\n' | lego migrate --account-only --path .
+                fi
+                if lego accounts list --path . | grep -qF "No accounts were found"; then
+                  lego accounts register ${opts}
+                fi
+                # Ensure safer permissions on the account directory.
+                chmod -R u=rwX,g=,o= accounts/.
+              '';
+            };
+
           orderRenewServices = lib.mapAttrs' (
             cert: conf: lib.nameValuePair "acme-order-renew-${cert}" conf.orderRenewService
           ) certConfigs;
           baseServices = lib.mapAttrs' (
             cert: conf: lib.nameValuePair "acme-${cert}" conf.baseService
           ) certConfigs;
+          accountServices = lib.mapAttrs' (
+            account: conf: lib.nameValuePair "acme-account-${account}" (accountService account conf)
+          ) accounts;
         in
         {
           acme-setup = setupService;
         }
         // baseServices
-        // orderRenewServices;
+        // orderRenewServices
+        // accountServices;
 
       systemd.timers = lib.mapAttrs' (
         cert: conf: lib.nameValuePair "acme-renew-${cert}" conf.renewTimer
       ) certConfigs;
 
-      systemd.targets =
-        let
-          # Create targets to limit the number of simultaneous account creations
-          # How it works:
-          # - Pick a "leader" cert service, which will be in charge of creating the account,
-          #   and run first (requires + after)
-          # - Make all other cert services sharing the same account wait for the leader to
-          #   finish before starting (requiredBy + before).
-          # Using a target here is fine - account creation is a one time event. Even if
-          # systemd clean --what=state is used to delete the account, so long as the user
-          # then runs one of the cert services, there won't be any issues.
-          accountTargets = lib.mapAttrs' (
-            hash: confs:
-            let
-              dnsConfs = builtins.filter (conf: cfg.certs.${conf.cert}.dnsProvider != null) confs;
-              leaderConf = if dnsConfs != [ ] then builtins.head dnsConfs else builtins.head confs;
-              leader = "acme-order-renew-${leaderConf.cert}.service";
-              followers = map (conf: "acme-order-renew-${conf.cert}.service") (
-                builtins.filter (conf: conf != leaderConf) confs
-              );
-            in
-            lib.nameValuePair "acme-account-${hash}" {
-              requiredBy = followers;
-              before = followers;
-              requires = [ leader ];
-              after = [ leader ];
-              unitConfig.RefuseManualStart = true;
-            }
-          ) (lib.groupBy (conf: conf.accountHash) (lib.attrValues certConfigs));
-        in
-        accountTargets;
-
       systemd.tmpfiles.settings."10-acme" =
         lib.genAttrs
           (lib.concatMap (dir: [
diff --git a/nixos/tests/acme/dns01.nix b/nixos/tests/acme/dns01.nix
index d73a3bdd3791..0a07d4c029d0 100644
--- a/nixos/tests/acme/dns01.nix
+++ b/nixos/tests/acme/dns01.nix
@@ -110,9 +110,11 @@ in
           lego_run_commands = [
               line
               for line in order_renew_script.splitlines()
-              if "lego run " in line
+              if not line.lstrip().startswith("#") and "lego run " in line
           ]
+
           assert len(lego_run_commands) == 2, lego_run_commands
+
           for command in lego_run_commands:
               args = shlex.split(command)
               assert "--dns.propagation.disable-ans" in args, args
diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
index cac184dc72d2..53283335cbb8 100644
--- a/nixos/tests/acme/http01-builtin.nix
+++ b/nixos/tests/acme/http01-builtin.nix
@@ -26,11 +26,18 @@ let
 
     ${lib.getExe pkgs.lego} "$@"
   '';
-  migrationServicePaths =
-    lib.genAttrs (map (name: "acme-order-renew-${name}") migrationCertNames)
-      (_: {
-        path = lib.mkBefore [ migrationTestLego ];
-      });
+  # Ugly copy from the NixOS module, as we currently don't have access to the account hash from this side
+  placeholderEmail = "noemail@example.com";
+  mkHash = with builtins; val: lib.substring 0 20 (hashString "sha256" val);
+  mkAccountHash =
+    acmeServer: data:
+    mkHash (
+      lib.concatStringsSep " " [
+        (toString acmeServer)
+        data.accountKeyType
+        (if (data.email != null) then data.email else placeholderEmail)
+      ]
+    );
 in
 {
   name = "http01-builtin";
@@ -50,6 +57,16 @@ in
 
     builtin =
       { nodes, config, ... }:
+      let
+        migrationServicePaths =
+          cfg:
+          (lib.mapAttrs' (
+            _: certConf:
+            lib.nameValuePair "acme-account-${mkAccountHash certConf.server certConf}" {
+              path = lib.mkBefore [ migrationTestLego ];
+            }
+          ) (lib.filterAttrs (name: _: lib.elem name migrationCertNames) cfg.security.acme.certs));
+      in
       {
         imports = [ ../common/acme/client ];
         networking.domain = domain;
@@ -63,12 +80,6 @@ in
           listenHTTP = ":80";
         };
 
-        # Delay account migration and fail a second concurrent invocation so
-        # the shared-account migration race is deterministic.
-        systemd.services."acme-order-renew-${config.networking.fqdn}".path = lib.mkBefore [
-          migrationTestLego
-        ];
-
         systemd.targets."renew-triggered" = {
           wantedBy = [ "acme-order-renew-${config.networking.fqdn}.service" ];
           after = [ "acme-order-renew-${config.networking.fqdn}.service" ];
@@ -97,13 +108,8 @@ in
             security.acme.certs."${config.networking.fqdn}".keyType = "ec384";
           };
 
-          # Perform http-01 test again, but using the pre-24.05 account hashing
-          # (see https://github.com/NixOS/nixpkgs/pull/317257)
-          # The hash is deterministic in this case - only based on keyType and email.
-          # Note: This test is making the assumption that the acme module will create
-          # the account directory regardless of internet connectivity or server reachability.
-          legacy_account_hash.configuration = {
-            security.acme.defaults.server = lib.mkForce null;
+          accountkeytype.configuration = {
+            security.acme.certs."${config.networking.fqdn}".accountKeyType = "ec384";
           };
 
           ocsp_stapling.configuration = {
@@ -115,28 +121,23 @@ in
           migration_serial.configuration = {
             security.acme.maxConcurrentRenewals = 1;
             security.acme.certs = migrationCerts;
-            systemd.services = migrationServicePaths;
+            systemd.services = migrationServicePaths config.specialisation.migration_serial.configuration;
           };
 
           migration_parallel.configuration = {
             security.acme.maxConcurrentRenewals = 10;
             security.acme.certs = migrationCerts;
-            systemd.services = migrationServicePaths;
+            systemd.services = migrationServicePaths config.specialisation.migration_parallel.configuration;
           };
 
-          add_cert_and_domain.configuration = {
+          add_domain.configuration = {
             security.acme.certs = {
               "${config.networking.fqdn}" = {
                 extraDomainNames = [
                   "builtin-alt.${domain}"
                 ];
               };
-              # We can assume that if renewal succeeds then the account creation leader
-              # logic is working, since only one service could bind to port 80 at the same time.
-              "builtin-2.${domain}".listenHTTP = ":80";
             };
-            # To make sure it's the account creation leader that is doing the work.
-            security.acme.maxConcurrentRenewals = 10;
           };
 
           remove_domain.configuration = {
@@ -144,7 +145,7 @@ in
           };
 
           concurrency.configuration = {
-            # As above, relying on port binding behaviour to assert that concurrency limit
+            # Relying on port binding behaviour to assert that concurrency limit
             # prevents > 1 service running at a time.
             security.acme.maxConcurrentRenewals = 1;
             security.acme.certs = {
@@ -223,7 +224,6 @@ in
       cert3 = "builtin-3." + domain
       migration_certs = [cert] + ${builtins.toJSON migrationCertNames}
       migration_units = [f"acme-order-renew-{name}.service" for name in migration_certs]
-      legacy_account_dir = "/var/lib/acme/.lego/accounts/1ccf607d9aa280e9af00"
 
       acme.start()
       wait_for_running(acme)
@@ -330,8 +330,6 @@ in
       with subtest("Check renewal behaviour"):
           # First, test no-op behaviour
           hash = builtin.succeed(f"sha256sum /var/lib/acme/{cert}/cert.pem")
-          # old_hash will be used in the preservation tests later
-          old_hash = hash
           builtin.succeed(f"systemctl start acme-{cert}.service")
           builtin.succeed(f"systemctl start acme-order-renew-{cert}.service")
           builtin.wait_for_unit("renew-triggered.target")
@@ -346,6 +344,8 @@ in
           check_issuer(builtin, cert, "pebble")
           hash_after = builtin.succeed(f"sha256sum /var/lib/acme/{cert}/cert.pem | tee /dev/stderr")
           assert hash != hash_after, "Certificate was not renewed"
+          # old_hash will be used in the preservation tests later
+          old_hash = hash_after
 
           check_permissions(builtin, cert, "acme")
 
@@ -379,9 +379,6 @@ in
               " && ls -1 --sort=time | tee /dev/stderr | head -1 | xargs rm -rf"
           )
 
-          # old_hash will be used in the preservation tests later
-          old_hash = hash_after
-
           check_permissions(builtin, cert, "acme")
 
       with subtest("Correctly implements OCSP stapling"):
@@ -402,10 +399,40 @@ in
           builtin.wait_for_unit("renew-triggered.target")
 
           check_key_bits(builtin, cert, 384)
-          # keyType is part of the accountHash, thus a new account will be created
-          builtin.succeed("test $(ls -1 /var/lib/acme/.lego/accounts | tee /dev/stderr | wc -l) -eq 2")
+          # keyType should only change the cert, but not the account
+          builtin.succeed("test $(ls -1 /var/lib/acme/.lego/accounts | tee /dev/stderr | wc -l) -eq 1")
           check_permissions(builtin, cert, "acme")
 
+      with subtest("Handles accountKeyType change correctly"):
+          hash = builtin.succeed(f"sha256sum /var/lib/acme/{cert}/cert.pem")
+
+          accounts = builtin.succeed("ls -1 /var/lib/acme/.lego/accounts").splitlines()
+          assert len(accounts) == 1, "There isn't the 1 expected account"
+          old_account = accounts[0]
+
+          builtin.succeed(
+              f"openssl pkey -noout -text -in /var/lib/acme/.lego/accounts/{old_account}/acme.test/hostmaster@example.test/hostmaster@example.test.key"
+              f" | grep -i Private-Key | grep 256 | tee /dev/stderr",
+          )
+
+          builtin.succeed("systemctl stop renew-triggered.target")
+          switch_to(builtin, "accountkeytype")
+          builtin.wait_for_unit("renew-triggered.target")
+
+          accounts = builtin.succeed("ls -1 /var/lib/acme/.lego/accounts").splitlines()
+          assert len(accounts) == 2, "There aren't the 2 expected accounts"
+          new_account = list(set(accounts) - set([old_account]))[0]
+
+          builtin.succeed(
+              f"openssl pkey -noout -text -in /var/lib/acme/.lego/accounts/{new_account}/acme.test/hostmaster@example.test/hostmaster@example.test.key"
+              f" | grep -i Private-Key | grep 384 | tee /dev/stderr",
+          )
+
+          # Naming because of conflict with preservation test
+          hash_after = builtin.succeed(f"sha256sum /var/lib/acme/{cert}/cert.pem")
+          # Has to do a full run to register account, which creates new certs.
+          assert hash != hash_after, "Certificate was not renewed"
+
       with subtest("Reuses generated, valid certs from previous configurations"):
           # Right now, the hash should not match due to the previous test
           hash = builtin.succeed(f"sha256sum /var/lib/acme/{cert}/cert.pem | tee /dev/stderr")
@@ -419,21 +446,18 @@ in
           assert hash == old_hash, "Expected certificate to match from older configuration"
           check_permissions(builtin, cert, "acme")
 
-      with subtest("Add a new cert, extend existing cert domains"):
+      with subtest("Extend existing cert domains"):
           check_domain(builtin, cert, f"builtin-alt.{domain}", fail=True)
 
           builtin.succeed("systemctl stop renew-triggered.target")
-          switch_to(builtin, "add_cert_and_domain")
+          switch_to(builtin, "add_domain")
           builtin.wait_for_unit("renew-triggered.target")
 
           check_issuer(builtin, cert, "pebble")
           check_domain(builtin, cert, f"builtin-alt.{domain}")
-          check_issuer(builtin, cert2, "pebble")
-          check_domain(builtin, cert2, cert2)
           # There should not be a new account folder created
           builtin.succeed("test $(ls -1 /var/lib/acme/.lego/accounts | tee /dev/stderr | wc -l) -eq 2")
           check_permissions(builtin, cert, "acme")
-          check_permissions(builtin, cert2, "acme")
 
       with subtest("Remove an existing cert domain"):
           builtin.succeed("systemctl stop renew-triggered.target")
@@ -445,15 +469,6 @@ in
           check_ip(builtin, cert, ip)
           check_permissions(builtin, cert, "acme")
 
-      with subtest("Check account hashing compatibility with pre-24.05 settings"):
-          builtin.succeed("systemctl stop renew-triggered.target")
-          switch_to(builtin, "legacy_account_hash"
-          )
-          builtin.wait_for_unit("renew-triggered.target")
-
-          builtin.succeed(f"stat {legacy_account_dir} > /dev/stderr && rm -rf {legacy_account_dir}")
-          check_permissions(builtin, cert, "acme")
-
       with subtest("Ensure concurrency limits work"):
           builtin.succeed("systemctl stop renew-triggered.target")
           switch_to(builtin, "concurrency")
@@ -489,5 +504,8 @@ in
       with subtest("Validate permissions (self-signed)"):
           check_permissions(builtin, cert, "acme")
 
+      with subtest("Check that only the intended number of accounts was created"):
+        acme.succeed("journalctl -u pebble.service -g \"There are now 3 accounts in memory\" --no-pager")
+        acme.fail("journalctl -u pebble.service -g \"There are now 4 accounts in memory\" --no-pager")
     '';
 }
