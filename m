From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.kerberos: migrate to runTest
Date: Sun, 23 Aug 2026 05:15:34 +0000
Message-ID: <555621.patch.3c7951da7294@nixpkgs.nixlore.dev>
In-Reply-To: <555621@nixpkgs.nixlore.dev>
References: <555621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555621/commits/3c7951da72946f1b2f144d1ab2cf223d842ca588
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix             |   4 +-
 nixos/tests/kerberos/default.nix      |  10 +-
 nixos/tests/kerberos/heimdal.nix      | 456 +++++++++++++-------------
 nixos/tests/kerberos/ldap/default.nix |   6 +-
 nixos/tests/kerberos/ldap/mit.nix     | 350 ++++++++++----------
 nixos/tests/kerberos/mit.nix          | 110 +++----
 6 files changed, 466 insertions(+), 470 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 622abe491632..cf3e530e6c8d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -974,7 +974,9 @@ in
   keepalived = discoverTests (import ./keepalived.nix);
   keepassxc = runTest ./keepassxc.nix;
   kener = runTest ./kener.nix;
-  kerberos = handleTest ./kerberos/default.nix { };
+  kerberos = import ./kerberos/default.nix {
+    inherit pkgs runTest;
+  };
   kernel-generic = handleTest ./kernel-generic { };
   kernel-latest-ath-user-regd = runTest ./kernel-latest-ath-user-regd.nix;
   kernel-rust = handleTest ./kernel-rust.nix { };
diff --git a/nixos/tests/kerberos/default.nix b/nixos/tests/kerberos/default.nix
index 26c6ad33d8a7..4ce4fdf6d297 100644
--- a/nixos/tests/kerberos/default.nix
+++ b/nixos/tests/kerberos/default.nix
@@ -1,9 +1,9 @@
 {
-  system ? builtins.currentSystem,
-  pkgs ? import ../../.. { inherit system; },
+  pkgs,
+  runTest,
 }:
 {
-  mit = import ./mit.nix { inherit system pkgs; };
-  heimdal = import ./heimdal.nix { inherit system pkgs; };
-  ldap = import ./ldap { inherit system pkgs; };
+  mit = runTest ./mit.nix;
+  heimdal = runTest ./heimdal.nix;
+  ldap = import ./ldap { inherit pkgs runTest; };
 }
diff --git a/nixos/tests/kerberos/heimdal.nix b/nixos/tests/kerberos/heimdal.nix
index e399bf0c3d67..cd2b57803efe 100644
--- a/nixos/tests/kerberos/heimdal.nix
+++ b/nixos/tests/kerberos/heimdal.nix
@@ -1,259 +1,257 @@
-import ../make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "kerberos_server-heimdal";
+{ pkgs, ... }:
+{
+  name = "kerberos_server-heimdal";
 
-    nodes = {
-      server =
-        { config, pkgs, ... }:
-        {
-          imports = [ ../common/user-account.nix ];
+  nodes = {
+    server =
+      { config, pkgs, ... }:
+      {
+        imports = [ ../common/user-account.nix ];
 
-          users.users.alice.extraGroups = [ "wheel" ];
+        users.users.alice.extraGroups = [ "wheel" ];
 
-          services.getty.autologinUser = "alice";
+        services.getty.autologinUser = "alice";
 
-          virtualisation.vlans = [ 1 ];
+        virtualisation.vlans = [ 1 ];
 
-          time.timeZone = "Etc/UTC";
+        time.timeZone = "Etc/UTC";
 
-          networking = {
-            domain = "foo.bar";
-            useDHCP = false;
-            firewall.enable = false;
-            hosts."10.0.0.1" = [ "server.foo.bar" ];
-            hosts."10.0.0.2" = [ "client.foo.bar" ];
-          };
+        networking = {
+          domain = "foo.bar";
+          useDHCP = false;
+          firewall.enable = false;
+          hosts."10.0.0.1" = [ "server.foo.bar" ];
+          hosts."10.0.0.2" = [ "client.foo.bar" ];
+        };
 
-          systemd.network.networks."01-eth1" = {
-            name = "eth1";
-            networkConfig.Address = "10.0.0.1/24";
-          };
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.1/24";
+        };
 
-          security.krb5 = {
-            enable = true;
-            package = pkgs.heimdal;
-            settings = {
-              libdefaults.default_realm = "FOO.BAR";
-
-              # Enable extra debug output
-              logging = {
-                admin_server = "SYSLOG:DEBUG:AUTH";
-                default = "SYSLOG:DEBUG:AUTH";
-                kdc = "SYSLOG:DEBUG:AUTH";
-              };
+        security.krb5 = {
+          enable = true;
+          package = pkgs.heimdal;
+          settings = {
+            libdefaults.default_realm = "FOO.BAR";
+
+            # Enable extra debug output
+            logging = {
+              admin_server = "SYSLOG:DEBUG:AUTH";
+              default = "SYSLOG:DEBUG:AUTH";
+              kdc = "SYSLOG:DEBUG:AUTH";
+            };
 
-              realms = {
-                "FOO.BAR" = {
-                  admin_server = "server.foo.bar";
-                  kpasswd_server = "server.foo.bar";
-                  kdc = [ "server.foo.bar" ];
-                };
+            realms = {
+              "FOO.BAR" = {
+                admin_server = "server.foo.bar";
+                kpasswd_server = "server.foo.bar";
+                kdc = [ "server.foo.bar" ];
               };
             };
           };
+        };
 
-          services.kerberos_server = {
-            enable = true;
-            settings.realms = {
-              "FOO.BAR" = {
-                acl = [
-                  {
-                    principal = "kadmin/admin@FOO.BAR";
-                    access = "all";
-                  }
-                  {
-                    principal = "alice/admin@FOO.BAR";
-                    access = [
-                      "add"
-                      "cpw"
-                      "delete"
-                      "get"
-                      "list"
-                      "modify"
-                    ];
-                  }
-                ];
-              };
+        services.kerberos_server = {
+          enable = true;
+          settings.realms = {
+            "FOO.BAR" = {
+              acl = [
+                {
+                  principal = "kadmin/admin@FOO.BAR";
+                  access = "all";
+                }
+                {
+                  principal = "alice/admin@FOO.BAR";
+                  access = [
+                    "add"
+                    "cpw"
+                    "delete"
+                    "get"
+                    "list"
+                    "modify"
+                  ];
+                }
+              ];
             };
           };
         };
+      };
 
-      client =
-        { config, pkgs, ... }:
-        {
-          imports = [ ../common/user-account.nix ];
+    client =
+      { config, pkgs, ... }:
+      {
+        imports = [ ../common/user-account.nix ];
 
-          users.users.alice.extraGroups = [ "wheel" ];
+        users.users.alice.extraGroups = [ "wheel" ];
 
-          services.getty.autologinUser = "alice";
+        services.getty.autologinUser = "alice";
 
-          virtualisation.vlans = [ 1 ];
+        virtualisation.vlans = [ 1 ];
 
-          time.timeZone = "Etc/UTC";
+        time.timeZone = "Etc/UTC";
 
-          networking = {
-            domain = "foo.bar";
-            useDHCP = false;
-            hosts."10.0.0.1" = [ "server.foo.bar" ];
-            hosts."10.0.0.2" = [ "client.foo.bar" ];
-          };
+        networking = {
+          domain = "foo.bar";
+          useDHCP = false;
+          hosts."10.0.0.1" = [ "server.foo.bar" ];
+          hosts."10.0.0.2" = [ "client.foo.bar" ];
+        };
 
-          systemd.network.networks."01-eth1" = {
-            name = "eth1";
-            networkConfig.Address = "10.0.0.2/24";
-          };
+        systemd.network.networks."01-eth1" = {
+          name = "eth1";
+          networkConfig.Address = "10.0.0.2/24";
+        };
 
-          security.krb5 = {
-            enable = true;
-            package = pkgs.heimdal;
-            settings = {
-              libdefaults.default_realm = "FOO.BAR";
+        security.krb5 = {
+          enable = true;
+          package = pkgs.heimdal;
+          settings = {
+            libdefaults.default_realm = "FOO.BAR";
 
-              logging = {
-                admin_server = "SYSLOG:DEBUG:AUTH";
-                default = "SYSLOG:DEBUG:AUTH";
-                kdc = "SYSLOG:DEBUG:AUTH";
-              };
+            logging = {
+              admin_server = "SYSLOG:DEBUG:AUTH";
+              default = "SYSLOG:DEBUG:AUTH";
+              kdc = "SYSLOG:DEBUG:AUTH";
+            };
 
-              realms = {
-                "FOO.BAR" = {
-                  admin_server = "server.foo.bar";
-                  kpasswd_server = "server.foo.bar";
-                  kdc = [ "server.foo.bar" ];
-                };
+            realms = {
+              "FOO.BAR" = {
+                admin_server = "server.foo.bar";
+                kpasswd_server = "server.foo.bar";
+                kdc = [ "server.foo.bar" ];
               };
             };
           };
         };
-    };
-
-    testScript =
-      { nodes, ... }:
-      ''
-        import string
-        import random
-        random.seed(0)
-
-        start_all()
-
-        with subtest("Server: initialize realm"):
-          # for unit in ["kadmind.service", "kdc.socket", "kpasswdd.socket"]:
-          for unit in ["kadmind.service", "kdc.service", "kpasswdd.service"]:
-              server.wait_for_unit(unit)
-
-          server.succeed("kadmin -l init --realm-max-ticket-life='8 day' --realm-max-renewable-life='10 day' FOO.BAR")
-
-          for unit in ["kadmind.service", "kdc.service", "kpasswdd.service"]:
-              server.systemctl(f"restart {unit}")
-
-        alice_krb_pw = "alice_hunter2"
-        alice_old_krb_pw = ""
-        alice_krb_admin_pw = "alice_admin_hunter2"
-
-        def random_password():
-          password_chars = string.ascii_letters + string.digits + string.punctuation.replace('"', "")
-          return "".join(random.choice(password_chars) for _ in range(16))
-
-        with subtest("Server: initialize user principals and keytabs"):
-          server.succeed(f'kadmin -l add --password="{alice_krb_admin_pw}" --use-defaults alice/admin')
-          server.succeed("kadmin -l ext_keytab --keytab=admin.keytab alice/admin")
-
-          server.succeed(f'kadmin -p alice/admin -K admin.keytab add --password="{alice_krb_pw}" --use-defaults alice')
-          server.succeed("kadmin -l ext_keytab --keytab=alice.keytab alice")
-
-        server.wait_for_unit("getty@tty1.service")
-        server.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
-        server.wait_for_unit("default.target")
-
-        with subtest("Server: initialize host principal with keytab"):
-          server.send_chars("sudo ktutil get -p alice/admin host/server.foo.bar\n")
-          server.wait_until_tty_matches("1", "password for alice:")
-          server.send_chars("${nodes.server.users.users.alice.password}\n")
-          server.wait_until_tty_matches("1", "alice/admin@FOO.BAR's Password:")
-          server.send_chars(f'{alice_krb_admin_pw}\n')
-          server.wait_for_file("/etc/krb5.keytab")
-
-          ktutil_list = server.succeed("sudo ktutil list")
-          if not "host/server.foo.bar" in ktutil_list:
-            exit(1)
-
-          server.send_chars("clear\n")
-
-        client.systemctl("start network-online.target")
-        client.wait_for_unit("network-online.target")
-        client.wait_for_unit("getty@tty1.service")
-        client.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
-        client.wait_for_unit("default.target")
-
-        with subtest("Client: initialize host principal with keytab"):
-          client.succeed(
-            f'echo "{alice_krb_admin_pw}" > pw.txt',
-            "kinit -p --password-file=pw.txt alice/admin",
-          )
-
-          client.send_chars("sudo ktutil get -p alice/admin host/client.foo.bar\n")
-          client.wait_until_tty_matches("1", "password for alice:")
-          client.send_chars("${nodes.client.users.users.alice.password}\n")
-          client.wait_until_tty_matches("1", "alice/admin@FOO.BAR's Password:")
-          client.send_chars(f"{alice_krb_admin_pw}\n")
-          client.wait_for_file("/etc/krb5.keytab")
-
-          ktutil_list = client.succeed("sudo ktutil list")
-          if not "host/client.foo.bar" in ktutil_list:
-            exit(1)
-
-          client.send_chars("clear\n")
-
-        with subtest("Client: kinit alice"):
-          client.succeed(
-            f"echo '{alice_krb_pw}' > pw.txt",
-            "kinit -p --password-file=pw.txt alice",
-          )
-          tickets = client.succeed("klist")
-          assert "Principal: alice@FOO.BAR" in tickets
-          client.send_chars("clear\n")
-
-        with subtest("Client: kpasswd alice"):
-          alice_old_krb_pw = alice_krb_pw
-          alice_krb_pw = random_password()
-          client.send_chars("kpasswd\n")
-          client.wait_until_tty_matches("1", "alice@FOO.BAR's Password:")
-          client.send_chars(f"{alice_old_krb_pw}\n", 0.1)
-          client.wait_until_tty_matches("1", "New password:")
-          client.send_chars(f"{alice_krb_pw}\n", 0.1)
-          client.wait_until_tty_matches("1", "Verify password - New password:")
-          client.send_chars(f"{alice_krb_pw}\n", 0.1)
-
-          client.wait_until_tty_matches("1", "Success : Password changed")
-
-          client.send_chars("clear\n")
-
-        with subtest("Server: kinit alice"):
-          server.succeed(
-            "echo 'alice_pw_2' > pw.txt"
-            "kinit -p --password-file=pw.txt alice",
-          )
-          tickets = client.succeed("klist")
-          assert "Principal: alice@FOO.BAR" in tickets
-          server.send_chars("clear\n")
-
-        with subtest("Server: kpasswd alice"):
-          alice_old_krb_pw = alice_krb_pw
-          alice_krb_pw = random_password()
-          server.send_chars("kpasswd\n")
-          server.wait_until_tty_matches("1", "alice@FOO.BAR's Password:")
-          server.send_chars(f"{alice_old_krb_pw}\n", 0.1)
-          server.wait_until_tty_matches("1", "New password:")
-          server.send_chars(f"{alice_krb_pw}\n", 0.1)
-          server.wait_until_tty_matches("1", "Verify password - New password:")
-          server.send_chars(f"{alice_krb_pw}\n", 0.1)
-
-          server.wait_until_tty_matches("1", "Success : Password changed")
-
-          server.send_chars("clear\n")
-      '';
-
-    meta.maintainers = pkgs.heimdal.meta.maintainers;
-  }
-)
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      import string
+      import random
+      random.seed(0)
+
+      start_all()
+
+      with subtest("Server: initialize realm"):
+        # for unit in ["kadmind.service", "kdc.socket", "kpasswdd.socket"]:
+        for unit in ["kadmind.service", "kdc.service", "kpasswdd.service"]:
+            server.wait_for_unit(unit)
+
+        server.succeed("kadmin -l init --realm-max-ticket-life='8 day' --realm-max-renewable-life='10 day' FOO.BAR")
+
+        for unit in ["kadmind.service", "kdc.service", "kpasswdd.service"]:
+            server.systemctl(f"restart {unit}")
+
+      alice_krb_pw = "alice_hunter2"
+      alice_old_krb_pw = ""
+      alice_krb_admin_pw = "alice_admin_hunter2"
+
+      def random_password():
+        password_chars = string.ascii_letters + string.digits + string.punctuation.replace('"', "")
+        return "".join(random.choice(password_chars) for _ in range(16))
+
+      with subtest("Server: initialize user principals and keytabs"):
+        server.succeed(f'kadmin -l add --password="{alice_krb_admin_pw}" --use-defaults alice/admin')
+        server.succeed("kadmin -l ext_keytab --keytab=admin.keytab alice/admin")
+
+        server.succeed(f'kadmin -p alice/admin -K admin.keytab add --password="{alice_krb_pw}" --use-defaults alice')
+        server.succeed("kadmin -l ext_keytab --keytab=alice.keytab alice")
+
+      server.wait_for_unit("getty@tty1.service")
+      server.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
+      server.wait_for_unit("default.target")
+
+      with subtest("Server: initialize host principal with keytab"):
+        server.send_chars("sudo ktutil get -p alice/admin host/server.foo.bar\n")
+        server.wait_until_tty_matches("1", "password for alice:")
+        server.send_chars("${nodes.server.users.users.alice.password}\n")
+        server.wait_until_tty_matches("1", "alice/admin@FOO.BAR's Password:")
+        server.send_chars(f'{alice_krb_admin_pw}\n')
+        server.wait_for_file("/etc/krb5.keytab")
+
+        ktutil_list = server.succeed("sudo ktutil list")
+        if not "host/server.foo.bar" in ktutil_list:
+          exit(1)
+
+        server.send_chars("clear\n")
+
+      client.systemctl("start network-online.target")
+      client.wait_for_unit("network-online.target")
+      client.wait_for_unit("getty@tty1.service")
+      client.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
+      client.wait_for_unit("default.target")
+
+      with subtest("Client: initialize host principal with keytab"):
+        client.succeed(
+          f'echo "{alice_krb_admin_pw}" > pw.txt',
+          "kinit -p --password-file=pw.txt alice/admin",
+        )
+
+        client.send_chars("sudo ktutil get -p alice/admin host/client.foo.bar\n")
+        client.wait_until_tty_matches("1", "password for alice:")
+        client.send_chars("${nodes.client.users.users.alice.password}\n")
+        client.wait_until_tty_matches("1", "alice/admin@FOO.BAR's Password:")
+        client.send_chars(f"{alice_krb_admin_pw}\n")
+        client.wait_for_file("/etc/krb5.keytab")
+
+        ktutil_list = client.succeed("sudo ktutil list")
+        if not "host/client.foo.bar" in ktutil_list:
+          exit(1)
+
+        client.send_chars("clear\n")
+
+      with subtest("Client: kinit alice"):
+        client.succeed(
+          f"echo '{alice_krb_pw}' > pw.txt",
+          "kinit -p --password-file=pw.txt alice",
+        )
+        tickets = client.succeed("klist")
+        assert "Principal: alice@FOO.BAR" in tickets
+        client.send_chars("clear\n")
+
+      with subtest("Client: kpasswd alice"):
+        alice_old_krb_pw = alice_krb_pw
+        alice_krb_pw = random_password()
+        client.send_chars("kpasswd\n")
+        client.wait_until_tty_matches("1", "alice@FOO.BAR's Password:")
+        client.send_chars(f"{alice_old_krb_pw}\n", 0.1)
+        client.wait_until_tty_matches("1", "New password:")
+        client.send_chars(f"{alice_krb_pw}\n", 0.1)
+        client.wait_until_tty_matches("1", "Verify password - New password:")
+        client.send_chars(f"{alice_krb_pw}\n", 0.1)
+
+        client.wait_until_tty_matches("1", "Success : Password changed")
+
+        client.send_chars("clear\n")
+
+      with subtest("Server: kinit alice"):
+        server.succeed(
+          "echo 'alice_pw_2' > pw.txt"
+          "kinit -p --password-file=pw.txt alice",
+        )
+        tickets = client.succeed("klist")
+        assert "Principal: alice@FOO.BAR" in tickets
+        server.send_chars("clear\n")
+
+      with subtest("Server: kpasswd alice"):
+        alice_old_krb_pw = alice_krb_pw
+        alice_krb_pw = random_password()
+        server.send_chars("kpasswd\n")
+        server.wait_until_tty_matches("1", "alice@FOO.BAR's Password:")
+        server.send_chars(f"{alice_old_krb_pw}\n", 0.1)
+        server.wait_until_tty_matches("1", "New password:")
+        server.send_chars(f"{alice_krb_pw}\n", 0.1)
+        server.wait_until_tty_matches("1", "Verify password - New password:")
+        server.send_chars(f"{alice_krb_pw}\n", 0.1)
+
+        server.wait_until_tty_matches("1", "Success : Password changed")
+
+        server.send_chars("clear\n")
+    '';
+
+  meta.maintainers = pkgs.heimdal.meta.maintainers;
+}
diff --git a/nixos/tests/kerberos/ldap/default.nix b/nixos/tests/kerberos/ldap/default.nix
index 3c92f34b7f11..08dc79091cbe 100644
--- a/nixos/tests/kerberos/ldap/default.nix
+++ b/nixos/tests/kerberos/ldap/default.nix
@@ -1,7 +1,7 @@
 {
-  system ? builtins.currentSystem,
-  pkgs ? import ../../../.. { inherit system; },
+  pkgs,
+  runTest,
 }:
 {
-  mit = import ./mit.nix { inherit system pkgs; };
+  mit = runTest ./mit.nix;
 }
diff --git a/nixos/tests/kerberos/ldap/mit.nix b/nixos/tests/kerberos/ldap/mit.nix
index f5b6b47c8cef..735b3d5c5187 100644
--- a/nixos/tests/kerberos/ldap/mit.nix
+++ b/nixos/tests/kerberos/ldap/mit.nix
@@ -1,192 +1,190 @@
-import ../../make-test-python.nix (
-  { pkgs, ... }:
-  let
-    DITRoot = "dc=example,dc=com";
-    realm = "EXAMPLE.COM";
-
-    krb5Package = pkgs.krb5.override { withLdap = true; };
-
-    # Password used by Kerberos services to bind to their identities
-    krbSrvPwd = "kerberos_service_password";
-    # Stash file read by Kerberos daemons containing the service password
-    # DO NOT DO THIS IN PRODUCTION! The stash file is a fundamental secret!
-    krbPwdStash = pkgs.runCommand "krb-pwd-stash" { } ''
-      for srv in cn=kadmin,${DITRoot} cn=kdc,${DITRoot}
-      do
-        echo -e "${krbSrvPwd}\n${krbSrvPwd}" | \
-             ${krb5Package}/bin/kdb5_ldap_util -r ${realm} stashsrvpw -f $out $srv 2>&1 > /dev/null
-      done
-    '';
-
-    # The LDAP schema for Kerberos 5 objects is part of the source distribution of Kerberos 5
-    krbLdapSchema = pkgs.runCommand "krb-ldap-schema" { } ''
-      tar -Oxf ${krb5Package.src} \
-        ${krb5Package.sourceRoot}/plugins/kdb/ldap/libkdb_ldap/kerberos.openldap.ldif > $out
-    '';
-
-    # Initial LDAP tree containing only the Kerberos services
-    ldapDIT = ''
-      dn: ${DITRoot}
-      objectClass: organization
-      objectClass: dcObject
-      dc: example
-      o: Example Company
-
-      dn: cn=kdc,${DITRoot}
-      objectClass: krbKdcService
-      objectClass: simpleSecurityObject
-      cn: kdc
-      userPassword: ${krbSrvPwd}
-
-      dn: cn=kadmin,${DITRoot}
-      objectClass: krbAdmService
-      objectClass: simpleSecurityObject
-      cn: kadmin
-      userPassword: ${krbSrvPwd}
-    '';
-
-    rootDnPwd = "ldap_root_password";
-  in
-  {
-    name = "kerberos_server-mit-ldap";
-
-    nodes.machine =
-      { pkgs, ... }:
-      {
-
-        services.openldap = {
-          enable = true;
-          urlList = [
-            "ldapi:///"
-            "ldap://"
-          ];
-          declarativeContents."${DITRoot}" = ldapDIT;
-          settings = {
-            children = {
-              "cn=schema".includes = [
-                "${pkgs.openldap}/etc/schema/core.ldif"
-                "${pkgs.openldap}/etc/schema/cosine.ldif"
-                "${pkgs.openldap}/etc/schema/inetorgperson.ldif"
-                "${pkgs.openldap}/etc/schema/nis.ldif"
-                "${krbLdapSchema}"
-              ];
-              "olcDatabase={0}config" = {
-                attrs = {
-                  objectClass = [ "olcDatabaseConfig" ];
-                  olcDatabase = "{0}config";
-                };
-              };
-              "olcDatabase={1}mdb" = {
-                attrs = {
-                  objectClass = [
-                    "olcDatabaseConfig"
-                    "olcMdbConfig"
-                  ];
-                  olcDatabase = "{1}mdb";
-                  olcDbDirectory = "/var/lib/openldap/db";
-                  olcSuffix = DITRoot;
-                  olcRootDN = "cn=root,${DITRoot}";
-                  olcRootPW = rootDnPwd;
-                  # A tiny but realistic ACL
-                  olcAccess = [
-                    ''
-                      to attrs=userPassword
-                                          by anonymous auth
-                                          by * none''
-                    ''
-                      to dn.subtree="cn=${realm},cn=realms,${DITRoot}"
-                                          by dn.exact="cn=kdc,${DITRoot}" write
-                                          by dn.exact="cn=kadmin,${DITRoot}" write
-                                          by * none''
-                    ''
-                      to *
-                                          by * read''
-                  ];
-                };
+{ pkgs, ... }:
+let
+  DITRoot = "dc=example,dc=com";
+  realm = "EXAMPLE.COM";
+
+  krb5Package = pkgs.krb5.override { withLdap = true; };
+
+  # Password used by Kerberos services to bind to their identities
+  krbSrvPwd = "kerberos_service_password";
+  # Stash file read by Kerberos daemons containing the service password
+  # DO NOT DO THIS IN PRODUCTION! The stash file is a fundamental secret!
+  krbPwdStash = pkgs.runCommand "krb-pwd-stash" { } ''
+    for srv in cn=kadmin,${DITRoot} cn=kdc,${DITRoot}
+    do
+      echo -e "${krbSrvPwd}\n${krbSrvPwd}" | \
+           ${krb5Package}/bin/kdb5_ldap_util -r ${realm} stashsrvpw -f $out $srv 2>&1 > /dev/null
+    done
+  '';
+
+  # The LDAP schema for Kerberos 5 objects is part of the source distribution of Kerberos 5
+  krbLdapSchema = pkgs.runCommand "krb-ldap-schema" { } ''
+    tar -Oxf ${krb5Package.src} \
+      ${krb5Package.sourceRoot}/plugins/kdb/ldap/libkdb_ldap/kerberos.openldap.ldif > $out
+  '';
+
+  # Initial LDAP tree containing only the Kerberos services
+  ldapDIT = ''
+    dn: ${DITRoot}
+    objectClass: organization
+    objectClass: dcObject
+    dc: example
+    o: Example Company
+
+    dn: cn=kdc,${DITRoot}
+    objectClass: krbKdcService
+    objectClass: simpleSecurityObject
+    cn: kdc
+    userPassword: ${krbSrvPwd}
+
+    dn: cn=kadmin,${DITRoot}
+    objectClass: krbAdmService
+    objectClass: simpleSecurityObject
+    cn: kadmin
+    userPassword: ${krbSrvPwd}
+  '';
+
+  rootDnPwd = "ldap_root_password";
+in
+{
+  name = "kerberos_server-mit-ldap";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+
+      services.openldap = {
+        enable = true;
+        urlList = [
+          "ldapi:///"
+          "ldap://"
+        ];
+        declarativeContents."${DITRoot}" = ldapDIT;
+        settings = {
+          children = {
+            "cn=schema".includes = [
+              "${pkgs.openldap}/etc/schema/core.ldif"
+              "${pkgs.openldap}/etc/schema/cosine.ldif"
+              "${pkgs.openldap}/etc/schema/inetorgperson.ldif"
+              "${pkgs.openldap}/etc/schema/nis.ldif"
+              "${krbLdapSchema}"
+            ];
+            "olcDatabase={0}config" = {
+              attrs = {
+                objectClass = [ "olcDatabaseConfig" ];
+                olcDatabase = "{0}config";
               };
             };
-          };
-        };
-
-        services.kerberos_server = {
-          enable = true;
-          settings = {
-            libdefaults.default_realm = realm;
-            realms = {
-              "${realm}" = {
-                acl = [
-                  {
-                    principal = "admin";
-                    access = "all";
-                  }
+            "olcDatabase={1}mdb" = {
+              attrs = {
+                objectClass = [
+                  "olcDatabaseConfig"
+                  "olcMdbConfig"
+                ];
+                olcDatabase = "{1}mdb";
+                olcDbDirectory = "/var/lib/openldap/db";
+                olcSuffix = DITRoot;
+                olcRootDN = "cn=root,${DITRoot}";
+                olcRootPW = rootDnPwd;
+                # A tiny but realistic ACL
+                olcAccess = [
+                  ''
+                    to attrs=userPassword
+                                        by anonymous auth
+                                        by * none''
+                  ''
+                    to dn.subtree="cn=${realm},cn=realms,${DITRoot}"
+                                        by dn.exact="cn=kdc,${DITRoot}" write
+                                        by dn.exact="cn=kadmin,${DITRoot}" write
+                                        by * none''
+                  ''
+                    to *
+                                        by * read''
                 ];
-              };
-            };
-            dbmodules = {
-              "${realm}" = {
-                db_library = "kldap";
-                ldap_kerberos_container_dn = "cn=realms,${DITRoot}";
-                ldap_kdc_dn = "cn=kdc,${DITRoot}";
-                ldap_kadmind_dn = "cn=kadmin,${DITRoot}";
-                ldap_service_password_file = toString krbPwdStash;
-                ldap_servers = "ldapi:///";
               };
             };
           };
         };
+      };
 
-        security.krb5 = {
-          enable = true;
-          package = krb5Package;
-          settings = {
-            libdefaults = {
-              default_realm = realm;
+      services.kerberos_server = {
+        enable = true;
+        settings = {
+          libdefaults.default_realm = realm;
+          realms = {
+            "${realm}" = {
+              acl = [
+                {
+                  principal = "admin";
+                  access = "all";
+                }
+              ];
             };
-            realms = {
-              "${realm}" = {
-                admin_server = "machine";
-                kdc = "machine";
-              };
+          };
+          dbmodules = {
+            "${realm}" = {
+              db_library = "kldap";
+              ldap_kerberos_container_dn = "cn=realms,${DITRoot}";
+              ldap_kdc_dn = "cn=kdc,${DITRoot}";
+              ldap_kadmind_dn = "cn=kadmin,${DITRoot}";
+              ldap_service_password_file = toString krbPwdStash;
+              ldap_servers = "ldapi:///";
             };
           };
         };
+      };
 
-        users.extraUsers.alice = {
-          isNormalUser = true;
+      security.krb5 = {
+        enable = true;
+        package = krb5Package;
+        settings = {
+          libdefaults = {
+            default_realm = realm;
+          };
+          realms = {
+            "${realm}" = {
+              admin_server = "machine";
+              kdc = "machine";
+            };
+          };
         };
       };
 
-    testScript = ''
-      machine.wait_for_unit("openldap.service")
-
-      with subtest("realm container initialization"):
-          machine.succeed(
-              # Passing a master key directly avoids the need for a separate master key stash file
-              "kdb5_ldap_util -D cn=root,${DITRoot} create -w ${rootDnPwd} -s -P master_key",
-          )
-
-      # These units are bound to fail, as they are started before the directory service is ready
-      machine.execute("systemctl restart kadmind.service kdc.service")
-
-      with subtest("service bind"):
-           for unit in ["kadmind", "kdc"]:
-               machine.wait_for_unit(f"{unit}.service")
-
-      with subtest("administration principal initialization"):
-           machine.succeed("kadmin.local add_principal -pw admin_pw admin")
-
-      with subtest("user principal creation and kinit"):
-           machine.succeed(
-               "kadmin -p admin -w admin_pw addprinc -pw alice_pw alice",
-               "echo alice_pw | sudo -u alice kinit",
-           )
-           # Make extra sure that the user principal actually exists in the directory
-           machine.succeed(
-             "ldapsearch -x -D cn=root,${DITRoot} -w ${rootDnPwd} \
-               -b ${DITRoot} 'krbPrincipalName=alice@${realm}' | grep 'numEntries: 1'"
-           )
-    '';
-
-    meta.maintainers = [ pkgs.lib.maintainers.nessdoor ];
-  }
-)
+      users.extraUsers.alice = {
+        isNormalUser = true;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("openldap.service")
+
+    with subtest("realm container initialization"):
+        machine.succeed(
+            # Passing a master key directly avoids the need for a separate master key stash file
+            "kdb5_ldap_util -D cn=root,${DITRoot} create -w ${rootDnPwd} -s -P master_key",
+        )
+
+    # These units are bound to fail, as they are started before the directory service is ready
+    machine.execute("systemctl restart kadmind.service kdc.service")
+
+    with subtest("service bind"):
+         for unit in ["kadmind", "kdc"]:
+             machine.wait_for_unit(f"{unit}.service")
+
+    with subtest("administration principal initialization"):
+         machine.succeed("kadmin.local add_principal -pw admin_pw admin")
+
+    with subtest("user principal creation and kinit"):
+         machine.succeed(
+             "kadmin -p admin -w admin_pw addprinc -pw alice_pw alice",
+             "echo alice_pw | sudo -u alice kinit",
+         )
+         # Make extra sure that the user principal actually exists in the directory
+         machine.succeed(
+           "ldapsearch -x -D cn=root,${DITRoot} -w ${rootDnPwd} \
+             -b ${DITRoot} 'krbPrincipalName=alice@${realm}' | grep 'numEntries: 1'"
+         )
+  '';
+
+  meta.maintainers = [ pkgs.lib.maintainers.nessdoor ];
+}
diff --git a/nixos/tests/kerberos/mit.nix b/nixos/tests/kerberos/mit.nix
index 6c1f09201077..782abd859aad 100644
--- a/nixos/tests/kerberos/mit.nix
+++ b/nixos/tests/kerberos/mit.nix
@@ -1,66 +1,64 @@
-import ../make-test-python.nix (
-  { pkgs, ... }:
-  {
-    name = "kerberos_server-mit";
+{ pkgs, ... }:
+{
+  name = "kerberos_server-mit";
 
-    nodes.machine =
-      {
-        config,
-        libs,
-        pkgs,
-        ...
-      }:
-      {
-        services.kerberos_server = {
-          enable = true;
-          settings.realms = {
-            "FOO.BAR".acl = [
-              {
-                principal = "admin";
-                access = [
-                  "add"
-                  "cpw"
-                ];
-              }
-            ];
-          };
+  nodes.machine =
+    {
+      config,
+      libs,
+      pkgs,
+      ...
+    }:
+    {
+      services.kerberos_server = {
+        enable = true;
+        settings.realms = {
+          "FOO.BAR".acl = [
+            {
+              principal = "admin";
+              access = [
+                "add"
+                "cpw"
+              ];
+            }
+          ];
         };
-        security.krb5 = {
-          enable = true;
-          package = pkgs.krb5;
-          settings = {
-            libdefaults = {
-              default_realm = "FOO.BAR";
-            };
-            realms = {
-              "FOO.BAR" = {
-                admin_server = "machine";
-                kdc = "machine";
-              };
+      };
+      security.krb5 = {
+        enable = true;
+        package = pkgs.krb5;
+        settings = {
+          libdefaults = {
+            default_realm = "FOO.BAR";
+          };
+          realms = {
+            "FOO.BAR" = {
+              admin_server = "machine";
+              kdc = "machine";
             };
           };
         };
-        users.extraUsers.alice = {
-          isNormalUser = true;
-        };
       };
+      users.extraUsers.alice = {
+        isNormalUser = true;
+      };
+    };
 
-    testScript = ''
-      machine.succeed(
-          "kdb5_util create -s -r FOO.BAR -P master_key",
-          "systemctl restart kadmind.service kdc.service",
-      )
+  testScript = ''
+    machine.succeed(
+        "kdb5_util create -s -r FOO.BAR -P master_key",
+        "systemctl restart kadmind.service kdc.service",
+    )
 
-      for unit in ["kadmind", "kdc"]:
-          machine.wait_for_unit(f"{unit}.service")
+    for unit in ["kadmind", "kdc"]:
+        machine.wait_for_unit(f"{unit}.service")
 
-      machine.succeed(
-          "kadmin.local add_principal -pw admin_pw admin",
-          "kadmin -p admin -w admin_pw addprinc -pw alice_pw alice",
-          "echo alice_pw | sudo -u alice kinit",
-      )
-    '';
+    machine.succeed(
+        "kadmin.local add_principal -pw admin_pw admin",
+        "kadmin -p admin -w admin_pw addprinc -pw alice_pw alice",
+        "echo alice_pw | sudo -u alice kinit",
+    )
+  '';
 
-    meta.maintainers = [ pkgs.lib.maintainers.dblsaiko ];
-  }
-)
+  meta.maintainers = [ pkgs.lib.maintainers.dblsaiko ];
+}
