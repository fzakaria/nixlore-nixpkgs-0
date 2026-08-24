From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixosTests.netbox: migrate to runTest
Date: Mon, 24 Aug 2026 18:00:53 +0000
Message-ID: <556140.patch.435605260bd1@nixpkgs.nixlore.dev>
In-Reply-To: <556140@nixpkgs.nixlore.dev>
References: <556140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556140/commits/435605260bd13a41c42025f4c4d89fb1869d5008
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix               |   2 +-
 nixos/tests/web-apps/netbox/default.nix | 280 ++++++++++++------------
 2 files changed, 138 insertions(+), 144 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4085550e7d67..02ed0d9ed077 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1177,7 +1177,7 @@ in
   nebula.reload = runTest ./nebula/reload.nix;
   neo4j = runTest ./neo4j.nix;
   netbird = runTest ./netbird.nix;
-  netbox = handleTest ./web-apps/netbox/default.nix { };
+  netbox = runTest ./web-apps/netbox/default.nix;
   netdata = runTest ./netdata.nix;
   netfoil = runTest ./netfoil.nix;
   netplan = runTest ./netplan.nix;
diff --git a/nixos/tests/web-apps/netbox/default.nix b/nixos/tests/web-apps/netbox/default.nix
index 00c2711548e8..f69eb85cf72e 100644
--- a/nixos/tests/web-apps/netbox/default.nix
+++ b/nixos/tests/web-apps/netbox/default.nix
@@ -1,3 +1,4 @@
+{ lib, pkgs, ... }:
 let
   ldapDomain = "example.org";
   ldapSuffix = "dc=example,dc=org";
@@ -9,162 +10,155 @@ let
   testPassword = "verySecure";
   testGroup = "netbox-users";
 in
-import ../../make-test-python.nix (
-  { lib, pkgs, ... }:
-  {
-    name = "netbox";
-
-    meta = with lib.maintainers; {
-      maintainers = [
-        minijackson
-      ];
-    };
+{
+  name = "netbox";
 
-    skipTypeCheck = true;
+  meta.maintainers = with lib.maintainers; [ minijackson ];
 
-    containers.machine = {
-      boot.kernelParams = [
-        # helps debugging seccomp filter issues
-        "audit=1"
-      ];
-      services.netbox = {
-        enable = true;
+  skipTypeCheck = true;
 
-        nginx = {
-          enable = true;
-          hostname = "localhost";
-        };
+  containers.machine = {
+    boot.kernelParams = [
+      # helps debugging seccomp filter issues
+      "audit=1"
+    ];
+    services.netbox = {
+      enable = true;
 
-        ldapConfigFile = pkgs.writeText "ldap_config.py" ''
-          import ldap
-          from django_auth_ldap.config import LDAPSearch, PosixGroupType
+      nginx = {
+        enable = true;
+        hostname = "localhost";
+      };
 
-          AUTH_LDAP_SERVER_URI = "ldap://localhost/"
+      ldapConfigFile = pkgs.writeText "ldap_config.py" ''
+        import ldap
+        from django_auth_ldap.config import LDAPSearch, PosixGroupType
 
-          AUTH_LDAP_USER_SEARCH = LDAPSearch(
-              "ou=accounts,ou=posix,${ldapSuffix}",
-              ldap.SCOPE_SUBTREE,
-              "(uid=%(user)s)",
-          )
+        AUTH_LDAP_SERVER_URI = "ldap://localhost/"
 
-          AUTH_LDAP_GROUP_SEARCH = LDAPSearch(
-              "ou=groups,ou=posix,${ldapSuffix}",
-              ldap.SCOPE_SUBTREE,
-              "(objectClass=posixGroup)",
-          )
-          AUTH_LDAP_GROUP_TYPE = PosixGroupType()
+        AUTH_LDAP_USER_SEARCH = LDAPSearch(
+            "ou=accounts,ou=posix,${ldapSuffix}",
+            ldap.SCOPE_SUBTREE,
+            "(uid=%(user)s)",
+        )
 
-          # Mirror LDAP group assignments.
-          AUTH_LDAP_MIRROR_GROUPS = True
+        AUTH_LDAP_GROUP_SEARCH = LDAPSearch(
+            "ou=groups,ou=posix,${ldapSuffix}",
+            ldap.SCOPE_SUBTREE,
+            "(objectClass=posixGroup)",
+        )
+        AUTH_LDAP_GROUP_TYPE = PosixGroupType()
 
-          # For more granular permissions, we can map LDAP groups to Django groups.
-          AUTH_LDAP_FIND_GROUP_PERMS = True
-        '';
-      };
+        # Mirror LDAP group assignments.
+        AUTH_LDAP_MIRROR_GROUPS = True
 
-      # Adapted from the sssd-ldap NixOS test
-      services.openldap = {
-        enable = true;
-        settings = {
-          children = {
-            "cn=schema".includes = [
-              "${pkgs.openldap}/etc/schema/core.ldif"
-              "${pkgs.openldap}/etc/schema/cosine.ldif"
-              "${pkgs.openldap}/etc/schema/inetorgperson.ldif"
-              "${pkgs.openldap}/etc/schema/nis.ldif"
-            ];
-            "olcDatabase={1}mdb" = {
-              attrs = {
-                objectClass = [
-                  "olcDatabaseConfig"
-                  "olcMdbConfig"
-                ];
-                olcDatabase = "{1}mdb";
-                olcDbDirectory = "/var/lib/openldap/db";
-                olcSuffix = ldapSuffix;
-                olcRootDN = "cn=${ldapRootUser},${ldapSuffix}";
-                olcRootPW = ldapRootPassword;
-              };
+        # For more granular permissions, we can map LDAP groups to Django groups.
+        AUTH_LDAP_FIND_GROUP_PERMS = True
+      '';
+    };
+
+    # Adapted from the sssd-ldap NixOS test
+    services.openldap = {
+      enable = true;
+      settings = {
+        children = {
+          "cn=schema".includes = [
+            "${pkgs.openldap}/etc/schema/core.ldif"
+            "${pkgs.openldap}/etc/schema/cosine.ldif"
+            "${pkgs.openldap}/etc/schema/inetorgperson.ldif"
+            "${pkgs.openldap}/etc/schema/nis.ldif"
+          ];
+          "olcDatabase={1}mdb" = {
+            attrs = {
+              objectClass = [
+                "olcDatabaseConfig"
+                "olcMdbConfig"
+              ];
+              olcDatabase = "{1}mdb";
+              olcDbDirectory = "/var/lib/openldap/db";
+              olcSuffix = ldapSuffix;
+              olcRootDN = "cn=${ldapRootUser},${ldapSuffix}";
+              olcRootPW = ldapRootPassword;
             };
           };
         };
-        declarativeContents = {
-          ${ldapSuffix} = ''
-            dn: ${ldapSuffix}
-            objectClass: top
-            objectClass: dcObject
-            objectClass: organization
-            o: ${ldapDomain}
-
-            dn: ou=posix,${ldapSuffix}
-            objectClass: top
-            objectClass: organizationalUnit
-
-            dn: ou=accounts,ou=posix,${ldapSuffix}
-            objectClass: top
-            objectClass: organizationalUnit
-
-            dn: uid=${testUser},ou=accounts,ou=posix,${ldapSuffix}
-            objectClass: person
-            objectClass: posixAccount
-            userPassword: ${testPassword}
-            homeDirectory: /home/${testUser}
-            uidNumber: 1234
-            gidNumber: 1234
-            cn: ""
-            sn: ""
-
-            dn: ou=groups,ou=posix,${ldapSuffix}
-            objectClass: top
-            objectClass: organizationalUnit
-
-            dn: cn=${testGroup},ou=groups,ou=posix,${ldapSuffix}
-            objectClass: posixGroup
-            gidNumber: 2345
-            memberUid: ${testUser}
-          '';
-        };
       };
-
-      users.users.nginx.extraGroups = [ "netbox" ];
-
-      networking.firewall.allowedTCPPorts = [ 80 ];
+      declarativeContents = {
+        ${ldapSuffix} = ''
+          dn: ${ldapSuffix}
+          objectClass: top
+          objectClass: dcObject
+          objectClass: organization
+          o: ${ldapDomain}
+
+          dn: ou=posix,${ldapSuffix}
+          objectClass: top
+          objectClass: organizationalUnit
+
+          dn: ou=accounts,ou=posix,${ldapSuffix}
+          objectClass: top
+          objectClass: organizationalUnit
+
+          dn: uid=${testUser},ou=accounts,ou=posix,${ldapSuffix}
+          objectClass: person
+          objectClass: posixAccount
+          userPassword: ${testPassword}
+          homeDirectory: /home/${testUser}
+          uidNumber: 1234
+          gidNumber: 1234
+          cn: ""
+          sn: ""
+
+          dn: ou=groups,ou=posix,${ldapSuffix}
+          objectClass: top
+          objectClass: organizationalUnit
+
+          dn: cn=${testGroup},ou=groups,ou=posix,${ldapSuffix}
+          objectClass: posixGroup
+          gidNumber: 2345
+          memberUid: ${testUser}
+        '';
+      };
     };
 
-    testScript =
-      let
-        changePassword = pkgs.writeText "change-password.py" ''
-          from users.models import User
-          u = User.objects.get(username='netbox')
-          u.set_password('netbox')
-          u.save()
-        '';
-        createToken = pkgs.writeText "create-token-v2.py" ''
-          from users.models import Token, User
-          from users.choices import TokenVersionChoices
-          u = User.objects.first()
-          t = Token.objects.create(user=u, token="0123456789abcdef0123456789abcdef01234567", version=TokenVersionChoices.V2)
-          print(t.get_auth_header_prefix())
-        '';
-        netboxVersion = pkgs.netbox.version;
-      in
-      builtins.replaceStrings
-        [
-          "\${changePassword}"
-          "\${testUser}"
-          "\${testPassword}"
-          "\${testGroup}"
-          "\${createToken}"
-          "\${netboxVersion}"
-        ]
-        [
-          "${changePassword}"
-          "${testUser}"
-          "${testPassword}"
-          "${testGroup}"
-          "${createToken}"
-          "${netboxVersion}"
-        ]
-        (lib.readFile "${./testScript.py}");
-  }
-)
+    users.users.nginx.extraGroups = [ "netbox" ];
+
+    networking.firewall.allowedTCPPorts = [ 80 ];
+  };
+
+  testScript =
+    let
+      changePassword = pkgs.writeText "change-password.py" ''
+        from users.models import User
+        u = User.objects.get(username='netbox')
+        u.set_password('netbox')
+        u.save()
+      '';
+      createToken = pkgs.writeText "create-token-v2.py" ''
+        from users.models import Token, User
+        from users.choices import TokenVersionChoices
+        u = User.objects.first()
+        t = Token.objects.create(user=u, token="0123456789abcdef0123456789abcdef01234567", version=TokenVersionChoices.V2)
+        print(t.get_auth_header_prefix())
+      '';
+      netboxVersion = pkgs.netbox.version;
+    in
+    builtins.replaceStrings
+      [
+        "\${changePassword}"
+        "\${testUser}"
+        "\${testPassword}"
+        "\${testGroup}"
+        "\${createToken}"
+        "\${netboxVersion}"
+      ]
+      [
+        "${changePassword}"
+        "${testUser}"
+        "${testPassword}"
+        "${testGroup}"
+        "${createToken}"
+        "${netboxVersion}"
+      ]
+      (lib.readFile "${./testScript.py}");
+}
