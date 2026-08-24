From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] netbox_4_6: rename to netbox
Date: Mon, 24 Aug 2026 18:00:51 +0000
Message-ID: <556140.patch.ff63d2ac5b6f@nixpkgs.nixlore.dev>
In-Reply-To: <556140@nixpkgs.nixlore.dev>
References: <556140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556140/commits/ff63d2ac5b6f25ffb2a5b47d839a9436ef37885b
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there's now only one netbox, this should be more future proof when
we'll need to upgrade netbox to 4.7+

The netbox_4_6 alias needs to stay as it is used in the NixOS module's
`package` option, depending on the `stateVersion`.
---
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/web-apps/netbox/default.nix       | 200 +++++++++---------
 .../ne/netbox/custom-static-root.patch        |  13 ++
 pkgs/by-name/ne/netbox/package.nix            | 148 +++++++++++++
 .../plugins/netbox-attachments/package.nix    |  51 +++++
 .../ne/netbox/plugins/netbox-bgp/package.nix  |  43 ++++
 .../plugins/netbox-config-backup/package.nix  |  55 +++++
 .../plugins/netbox-contextmenus/package.nix   |  34 +++
 .../plugins/netbox-contract/package.nix       |  57 +++++
 .../plugins/netbox-custom-objects/package.nix |  43 ++++
 .../plugins/netbox-data-flows/package.nix     |  43 ++++
 .../ne/netbox/plugins/netbox-dns/package.nix  |  40 ++++
 .../plugins/netbox-documents/package.nix      |  46 ++++
 .../netbox-floorplan-plugin/package.nix       |  51 +++++
 .../package.nix                               |  65 ++++++
 .../plugins/netbox-inventory/package.nix      |  43 ++++
 .../plugins/netbox-lifecycle/package.nix      |  46 ++++
 .../netbox/plugins/netbox-lists/package.nix   |  44 ++++
 .../plugins/netbox-napalm-plugin/package.nix  |  52 +++++
 .../netbox-plugin-prometheus-sd/package.nix   |  55 +++++
 .../netbox/plugins/netbox-qrcode/package.nix  |  66 ++++++
 .../plugins/netbox-reorder-rack/package.nix   |  44 ++++
 .../netbox/plugins/netbox-routing/package.nix |  46 ++++
 .../netbox/plugins/netbox-secrets/package.nix |  47 ++++
 .../plugins/netbox-security/package.nix       |  43 ++++
 .../plugins/netbox-topology-views/package.nix |  52 +++++
 .../ne/netbox_4_6/custom-static-root.patch    |  13 --
 pkgs/by-name/ne/netbox_4_6/package.nix        | 148 -------------
 .../plugins/netbox-attachments/package.nix    |  51 -----
 .../netbox_4_6/plugins/netbox-bgp/package.nix |  43 ----
 .../plugins/netbox-config-backup/package.nix  |  55 -----
 .../plugins/netbox-contextmenus/package.nix   |  34 ---
 .../plugins/netbox-contract/package.nix       |  57 -----
 .../plugins/netbox-custom-objects/package.nix |  43 ----
 .../plugins/netbox-data-flows/package.nix     |  43 ----
 .../netbox_4_6/plugins/netbox-dns/package.nix |  40 ----
 .../plugins/netbox-documents/package.nix      |  46 ----
 .../netbox-floorplan-plugin/package.nix       |  51 -----
 .../package.nix                               |  65 ------
 .../plugins/netbox-inventory/package.nix      |  43 ----
 .../plugins/netbox-lifecycle/package.nix      |  46 ----
 .../plugins/netbox-lists/package.nix          |  44 ----
 .../plugins/netbox-napalm-plugin/package.nix  |  52 -----
 .../netbox-plugin-prometheus-sd/package.nix   |  55 -----
 .../plugins/netbox-qrcode/package.nix         |  66 ------
 .../plugins/netbox-reorder-rack/package.nix   |  44 ----
 .../plugins/netbox-routing/package.nix        |  46 ----
 .../plugins/netbox-secrets/package.nix        |  47 ----
 .../plugins/netbox-security/package.nix       |  43 ----
 .../plugins/netbox-topology-views/package.nix |  52 -----
 pkgs/top-level/all-packages.nix               |   3 +-
 51 files changed, 1325 insertions(+), 1334 deletions(-)
 create mode 100644 pkgs/by-name/ne/netbox/custom-static-root.patch
 create mode 100644 pkgs/by-name/ne/netbox/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-contextmenus/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-floorplan-plugin/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-interface-synchronization/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-lists/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
 create mode 100644 pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/custom-static-root.patch
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-attachments/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-bgp/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-contextmenus/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-contract/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-custom-objects/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-data-flows/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-dns/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-documents/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-floorplan-plugin/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-interface-synchronization/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-inventory/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-lifecycle/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-lists/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-napalm-plugin/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-qrcode/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-reorder-rack/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-routing/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-secrets/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-security/package.nix
 delete mode 100644 pkgs/by-name/ne/netbox_4_6/plugins/netbox-topology-views/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2ed952719069..4085550e7d67 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1177,7 +1177,7 @@ in
   nebula.reload = runTest ./nebula/reload.nix;
   neo4j = runTest ./neo4j.nix;
   netbird = runTest ./netbird.nix;
-  netbox_4_6 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_6; };
+  netbox = handleTest ./web-apps/netbox/default.nix { };
   netdata = runTest ./netdata.nix;
   netfoil = runTest ./netfoil.nix;
   netplan = runTest ./netplan.nix;
diff --git a/nixos/tests/web-apps/netbox/default.nix b/nixos/tests/web-apps/netbox/default.nix
index 4b72f703df89..00c2711548e8 100644
--- a/nixos/tests/web-apps/netbox/default.nix
+++ b/nixos/tests/web-apps/netbox/default.nix
@@ -10,12 +10,7 @@ let
   testGroup = "netbox-users";
 in
 import ../../make-test-python.nix (
-  {
-    lib,
-    pkgs,
-    netbox,
-    ...
-  }:
+  { lib, pkgs, ... }:
   {
     name = "netbox";
 
@@ -27,117 +22,114 @@ import ../../make-test-python.nix (
 
     skipTypeCheck = true;
 
-    containers.machine =
-      { config, ... }:
-      {
-        boot.kernelParams = [
-          # helps debugging seccomp filter issues
-          "audit=1"
-        ];
-        services.netbox = {
-          enable = true;
-          package = netbox;
+    containers.machine = {
+      boot.kernelParams = [
+        # helps debugging seccomp filter issues
+        "audit=1"
+      ];
+      services.netbox = {
+        enable = true;
 
-          nginx = {
-            enable = true;
-            hostname = "localhost";
-          };
+        nginx = {
+          enable = true;
+          hostname = "localhost";
+        };
 
-          ldapConfigFile = pkgs.writeText "ldap_config.py" ''
-            import ldap
-            from django_auth_ldap.config import LDAPSearch, PosixGroupType
+        ldapConfigFile = pkgs.writeText "ldap_config.py" ''
+          import ldap
+          from django_auth_ldap.config import LDAPSearch, PosixGroupType
 
-            AUTH_LDAP_SERVER_URI = "ldap://localhost/"
+          AUTH_LDAP_SERVER_URI = "ldap://localhost/"
 
-            AUTH_LDAP_USER_SEARCH = LDAPSearch(
-                "ou=accounts,ou=posix,${ldapSuffix}",
-                ldap.SCOPE_SUBTREE,
-                "(uid=%(user)s)",
-            )
+          AUTH_LDAP_USER_SEARCH = LDAPSearch(
+              "ou=accounts,ou=posix,${ldapSuffix}",
+              ldap.SCOPE_SUBTREE,
+              "(uid=%(user)s)",
+          )
 
-            AUTH_LDAP_GROUP_SEARCH = LDAPSearch(
-                "ou=groups,ou=posix,${ldapSuffix}",
-                ldap.SCOPE_SUBTREE,
-                "(objectClass=posixGroup)",
-            )
-            AUTH_LDAP_GROUP_TYPE = PosixGroupType()
+          AUTH_LDAP_GROUP_SEARCH = LDAPSearch(
+              "ou=groups,ou=posix,${ldapSuffix}",
+              ldap.SCOPE_SUBTREE,
+              "(objectClass=posixGroup)",
+          )
+          AUTH_LDAP_GROUP_TYPE = PosixGroupType()
 
-            # Mirror LDAP group assignments.
-            AUTH_LDAP_MIRROR_GROUPS = True
+          # Mirror LDAP group assignments.
+          AUTH_LDAP_MIRROR_GROUPS = True
 
-            # For more granular permissions, we can map LDAP groups to Django groups.
-            AUTH_LDAP_FIND_GROUP_PERMS = True
-          '';
-        };
+          # For more granular permissions, we can map LDAP groups to Django groups.
+          AUTH_LDAP_FIND_GROUP_PERMS = True
+        '';
+      };
 
-        # Adapted from the sssd-ldap NixOS test
-        services.openldap = {
-          enable = true;
-          settings = {
-            children = {
-              "cn=schema".includes = [
-                "${pkgs.openldap}/etc/schema/core.ldif"
-                "${pkgs.openldap}/etc/schema/cosine.ldif"
-                "${pkgs.openldap}/etc/schema/inetorgperson.ldif"
-                "${pkgs.openldap}/etc/schema/nis.ldif"
-              ];
-              "olcDatabase={1}mdb" = {
-                attrs = {
-                  objectClass = [
-                    "olcDatabaseConfig"
-                    "olcMdbConfig"
-                  ];
-                  olcDatabase = "{1}mdb";
-                  olcDbDirectory = "/var/lib/openldap/db";
-                  olcSuffix = ldapSuffix;
-                  olcRootDN = "cn=${ldapRootUser},${ldapSuffix}";
-                  olcRootPW = ldapRootPassword;
-                };
+      # Adapted from the sssd-ldap NixOS test
+      services.openldap = {
+        enable = true;
+        settings = {
+          children = {
+            "cn=schema".includes = [
+              "${pkgs.openldap}/etc/schema/core.ldif"
+              "${pkgs.openldap}/etc/schema/cosine.ldif"
+              "${pkgs.openldap}/etc/schema/inetorgperson.ldif"
+              "${pkgs.openldap}/etc/schema/nis.ldif"
+            ];
+            "olcDatabase={1}mdb" = {
+              attrs = {
+                objectClass = [
+                  "olcDatabaseConfig"
+                  "olcMdbConfig"
+                ];
+                olcDatabase = "{1}mdb";
+                olcDbDirectory = "/var/lib/openldap/db";
+                olcSuffix = ldapSuffix;
+                olcRootDN = "cn=${ldapRootUser},${ldapSuffix}";
+                olcRootPW = ldapRootPassword;
               };
             };
           };
-          declarativeContents = {
-            ${ldapSuffix} = ''
-              dn: ${ldapSuffix}
-              objectClass: top
-              objectClass: dcObject
-              objectClass: organization
-              o: ${ldapDomain}
-
-              dn: ou=posix,${ldapSuffix}
-              objectClass: top
-              objectClass: organizationalUnit
-
-              dn: ou=accounts,ou=posix,${ldapSuffix}
-              objectClass: top
-              objectClass: organizationalUnit
-
-              dn: uid=${testUser},ou=accounts,ou=posix,${ldapSuffix}
-              objectClass: person
-              objectClass: posixAccount
-              userPassword: ${testPassword}
-              homeDirectory: /home/${testUser}
-              uidNumber: 1234
-              gidNumber: 1234
-              cn: ""
-              sn: ""
-
-              dn: ou=groups,ou=posix,${ldapSuffix}
-              objectClass: top
-              objectClass: organizationalUnit
-
-              dn: cn=${testGroup},ou=groups,ou=posix,${ldapSuffix}
-              objectClass: posixGroup
-              gidNumber: 2345
-              memberUid: ${testUser}
-            '';
-          };
         };
+        declarativeContents = {
+          ${ldapSuffix} = ''
+            dn: ${ldapSuffix}
+            objectClass: top
+            objectClass: dcObject
+            objectClass: organization
+            o: ${ldapDomain}
+
+            dn: ou=posix,${ldapSuffix}
+            objectClass: top
+            objectClass: organizationalUnit
+
+            dn: ou=accounts,ou=posix,${ldapSuffix}
+            objectClass: top
+            objectClass: organizationalUnit
+
+            dn: uid=${testUser},ou=accounts,ou=posix,${ldapSuffix}
+            objectClass: person
+            objectClass: posixAccount
+            userPassword: ${testPassword}
+            homeDirectory: /home/${testUser}
+            uidNumber: 1234
+            gidNumber: 1234
+            cn: ""
+            sn: ""
+
+            dn: ou=groups,ou=posix,${ldapSuffix}
+            objectClass: top
+            objectClass: organizationalUnit
+
+            dn: cn=${testGroup},ou=groups,ou=posix,${ldapSuffix}
+            objectClass: posixGroup
+            gidNumber: 2345
+            memberUid: ${testUser}
+          '';
+        };
+      };
 
-        users.users.nginx.extraGroups = [ "netbox" ];
+      users.users.nginx.extraGroups = [ "netbox" ];
 
-        networking.firewall.allowedTCPPorts = [ 80 ];
-      };
+      networking.firewall.allowedTCPPorts = [ 80 ];
+    };
 
     testScript =
       let
@@ -154,7 +146,7 @@ import ../../make-test-python.nix (
           t = Token.objects.create(user=u, token="0123456789abcdef0123456789abcdef01234567", version=TokenVersionChoices.V2)
           print(t.get_auth_header_prefix())
         '';
-        netboxVersion = netbox.version;
+        netboxVersion = pkgs.netbox.version;
       in
       builtins.replaceStrings
         [
diff --git a/pkgs/by-name/ne/netbox/custom-static-root.patch b/pkgs/by-name/ne/netbox/custom-static-root.patch
new file mode 100644
index 000000000000..1e295fa7e65e
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/custom-static-root.patch
@@ -0,0 +1,13 @@
+diff --git a/netbox/netbox/settings.py b/netbox/netbox/settings.py
+index f334a73a7..8e8d76f0e 100644
+--- a/netbox/netbox/settings.py
++++ b/netbox/netbox/settings.py
+@@ -604,7 +604,7 @@ X_FRAME_OPTIONS = 'SAMEORIGIN'
+ 
+ # Static files (CSS, JavaScript, Images)
+ # STATIC_ROOT is deliberately not a configuration parameter; static files are collected to <NETBOX_ROOT>/static.
+-STATIC_ROOT = os.path.join(NETBOX_ROOT, 'static')
++STATIC_ROOT = getattr(configuration, 'STATIC_ROOT', os.path.join(NETBOX_ROOT, 'static')).rstrip('/')
+ STATIC_URL = f'/{BASE_PATH}static/'
+ STATICFILES_DIRS = (
+     os.path.join(BASE_DIR, 'project-static', 'dist'),
diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
new file mode 100644
index 000000000000..14c01ff4dc22
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -0,0 +1,148 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  fetchpatch2,
+  plugins ? _ps: [ ],
+  nixosTests,
+  nix-update-script,
+}:
+let
+  py = python3.override {
+    self = py;
+    packageOverrides = _final: prev: { django = prev.django_6; };
+  };
+
+  extraBuildInputs = plugins py.pkgs;
+in
+py.pkgs.buildPythonApplication (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox";
+  version = "4.6.8";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fhEcQBYL5R9Tv9CpAf3Ce1oIzsXCjtH5j+dP9sD6kdg=";
+  };
+
+  patches = [
+    ./custom-static-root.patch
+    # TODO: remove before upgrading to NetBox v4.7
+    (fetchpatch2 {
+      name = "upgrade-django-tables2-v3.0.patch";
+      url = "https://github.com/netbox-community/netbox/commit/d57346d9f0eef8126eafcd5033ea43864faeaf0d.patch";
+      hash = "sha256-6/wdd8wDVT4eqDKMNx8tmoPTDvw8OE7atf9nzg3LZzk=";
+    })
+  ];
+
+  dependencies =
+    (
+      with py.pkgs;
+      [
+        colorama
+        django
+        django-cors-headers
+        django-debug-toolbar
+        django-filter
+        django-graphiql-debug-toolbar
+        django-htmx
+        django-mptt
+        django-pglocks
+        django-prometheus
+        django-redis
+        django-rq
+        django-storages
+        django-tables2
+        django-taggit
+        django-timezone-field
+        djangorestframework
+        drf-spectacular
+        drf-spectacular-sidecar
+        feedparser
+        jinja2
+        markdown
+        netaddr
+        nh3
+        pillow
+        psycopg
+        pyyaml
+        requests
+        social-auth-core
+        social-auth-app-django
+        sorl-thumbnail
+        strawberry-graphql
+        strawberry-graphql-django
+        svgwrite
+        tablib
+
+        # Optional dependencies, kept here for backward compatibility
+
+        # for the S3 data source backend
+        boto3
+        # for Git data source backend
+        dulwich
+        # for error reporting
+        sentry-sdk
+      ]
+      ++ psycopg.optional-dependencies.c
+      ++ psycopg.optional-dependencies.pool
+      ++ social-auth-core.optional-dependencies.openidconnect
+    )
+    ++ extraBuildInputs;
+
+  nativeBuildInputs = with py.pkgs; [
+    mkdocs-material
+    mkdocs-material-extensions
+    mkdocstrings
+    mkdocstrings-python
+  ];
+
+  postBuild = ''
+    PYTHONPATH=$PYTHONPATH:netbox/
+    ${py.pythonOnBuildForHost.interpreter} -m mkdocs build
+  '';
+
+  installPhase = ''
+    mkdir -p $out/opt/netbox
+    cp -r . $out/opt/netbox
+    chmod +x $out/opt/netbox/netbox/manage.py
+    makeWrapper $out/opt/netbox/netbox/manage.py $out/bin/netbox \
+      --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+
+  passthru = {
+    python = py;
+    # PYTHONPATH of all dependencies used by the package
+    pythonPath = py.pkgs.makePythonPath finalAttrs.passthru.dependencies;
+    inherit (py.pkgs) gunicorn;
+    tests = {
+      inherit (nixosTests) netbox;
+    };
+    updateScript = nix-update-script { };
+    plugins = lib.recurseIntoAttrs (
+      lib.makeExtensible (
+        self:
+        lib.packagesFromDirectoryRecursive {
+          inherit (py.pkgs) callPackage;
+          directory = ./plugins;
+        }
+      )
+    );
+  };
+
+  meta = {
+    homepage = "https://github.com/netbox-community/netbox";
+    changelog = "https://github.com/netbox-community/netbox/blob/${finalAttrs.src.tag}/docs/release-notes/version-${lib.versions.majorMinor finalAttrs.version}.md";
+    description = "IP address management (IPAM) and data center infrastructure management (DCIM) tool";
+    mainProgram = "netbox";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      minijackson
+      transcaffeine
+    ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix
new file mode 100644
index 000000000000..eff058bf72cc
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-attachments/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  python,
+  netbox,
+  django,
+  netaddr,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-attachments";
+  version = "11.2.3";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "Kani999";
+    repo = "netbox-attachments";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zuRwUKYywiyIm7qvOUmbxYfct+ZR+GmaQ4oxf3gMVY4=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    netbox
+    django
+    netaddr
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_attachments" ];
+
+  passthru.pluginName = "netbox_attachments";
+
+  meta = {
+    description = "Plugin to manage attachments for any model";
+    homepage = "https://github.com/Kani999/netbox-attachments";
+    changelog = "https://github.com/Kani999/netbox-attachments/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
new file mode 100644
index 000000000000..0e79cf2632fb
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-bgp";
+  version = "0.19.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-bgp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6LZLsUPC9L9L19KeXJilJvmZYcl6YwqysGO8nFAUmcI=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_bgp" ];
+
+  passthru.pluginName = "netbox_bgp";
+
+  meta = {
+    description = "NetBox plugin for BGP related objects documentation";
+    homepage = "https://github.com/netbox-community/netbox-bgp";
+    changelog = "https://github.com/netbox-community/netbox-bgp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix
new file mode 100644
index 000000000000..426769e39710
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-config-backup/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+  netboxPlugins,
+  pydriller,
+}:
+let
+  inherit (netboxPlugins) netbox-napalm-plugin;
+in
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-config-backup";
+  version = "2.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DanSheps";
+    repo = "netbox-config-backup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PT7/RCpB7SAinQ8McQV59b9ouqqUSoEqEj0ultL37cs=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [ "uuid" ]; # python builtin
+
+  dependencies = [
+    netbox-napalm-plugin
+    pydriller
+  ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_config_backup" ];
+
+  passthru.pluginName = "netbox_config_backup";
+
+  meta = {
+    description = "NetBox plugin for configuration backups using napalm";
+    homepage = "https://github.com/DanSheps/netbox-config-backup";
+    changelog = "https://github.com/DanSheps/netbox-config-backup/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-contextmenus/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-contextmenus/package.nix
new file mode 100644
index 000000000000..8fb8565f6e3d
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-contextmenus/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-contextmenus";
+  version = "1.4.14";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PieterL75";
+    repo = "netbox_contextmenus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YqyxZaHKXhMLDdBTAAKQsCBBSXikxBgcOvXEfa6f+0Y=";
+  };
+
+  build-system = [ setuptools ];
+
+  # pythonImportsCheck fails due to improperly configured django app
+
+  passthru.pluginName = "netbox_contextmenus";
+
+  meta = {
+    description = "Netbox plugin to add context buttons to the links, making navigating less clicky";
+    homepage = "https://github.com/PieterL75/netbox_contextmenus/";
+    changelog = "https://github.com/PieterL75/netbox_contextmenus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
new file mode 100644
index 000000000000..a0a16b52e530
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-contract/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  fetchFromGitHub,
+  setuptools,
+  python-dateutil,
+  drf-yasg,
+  netbox,
+  netaddr,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-contract";
+  version = "2.4.7";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "mlebreuil";
+    repo = "netbox-contract";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kCb2wOu3bf1y/p5kdjpPivxZmwdmLAUV3nIb1Y/Viiw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    python-dateutil
+    drf-yasg
+  ];
+
+  # running tests requires initialized django project
+  nativeCheckInputs = [
+    netbox
+    netaddr
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_contract" ];
+
+  passthru.pluginName = "netbox_contract";
+
+  meta = {
+    description = "Contract plugin for netbox";
+    homepage = "https://github.com/mlebreuil/netbox-contract";
+    changelog = "https://github.com/mlebreuil/netbox-contract/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
new file mode 100644
index 000000000000..18ca75acb9cb
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-custom-objects/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-custom-objects";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netboxlabs";
+    repo = "netbox-custom-objects";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3ftZQWymD23+k29t6s6IE12JMvfGBcqaGZaFyaEWwrE=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  dontCheckPythonMetadata = true;
+  pythonImportsCheck = [ "netbox_custom_objects" ];
+  passthru.pluginName = "netbox_custom_objects";
+
+  meta = {
+    description = "NetBox plugin to create new object types";
+    homepage = "https://github.com/netboxlabs/netbox-custom-objects";
+    changelog = "https://github.com/netboxlabs/netbox-custom-objects/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.netboxLimitedUse;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
new file mode 100644
index 000000000000..f665277196de
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-data-flows";
+  version = "1.5.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Alef-Burzmali";
+    repo = "netbox-data-flows";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LrClGEmei1IHK/mv0MkZQnEzbH4afg46W5miMLM9a0g=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_data_flows" ];
+
+  passthru.pluginName = "netbox_data_flows";
+
+  meta = {
+    description = "NetBox plugin to document data flows between systems and applications";
+    homepage = "https://github.com/Alef-Burzmali/netbox-data-flows";
+    changelog = "https://github.com/Alef-Burzmali/netbox-data-flows/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
new file mode 100644
index 000000000000..140d36a4205f
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-dns/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dnspython,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-plugin-dns";
+  version = "1.5.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "peteeckel";
+    repo = "netbox-plugin-dns";
+    tag = finalAttrs.version;
+    hash = "sha256-9YMUrxqjyp9qixETAf/MpSTKO4HnItPH1qQ1MqGPcv4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    dnspython
+  ];
+
+  # pythonImportsCheck fails due to improperly configured django app
+
+  passthru.pluginName = "netbox_dns";
+
+  meta = {
+    description = "Netbox plugin for managing DNS data";
+    homepage = "https://github.com/peteeckel/netbox-plugin-dns";
+    changelog = "https://github.com/peteeckel/netbox-plugin-dns/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix
new file mode 100644
index 000000000000..c57ff4dcaaa6
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-documents/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  drf-extra-fields,
+  python,
+  netbox,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-documents";
+  version = "0.8.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jasonyates";
+    repo = "netbox-documents";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hupJ5gbRj/70oslEosob4gT2y2le5vOrq30t3NWl0nQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ drf-extra-fields ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_documents" ];
+
+  passthru.pluginName = "netbox_documents";
+
+  meta = {
+    description = "Plugin designed to faciliate the storage of site, circuit, device type and device specific documents within NetBox";
+    homepage = "https://github.com/jasonyates/netbox-documents";
+    changelog = "https://github.com/jasonyates/netbox-documents/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-floorplan-plugin/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-floorplan-plugin/package.nix
new file mode 100644
index 000000000000..ee15b3fe9501
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-floorplan-plugin/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  django,
+  netaddr,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-floorplan-plugin";
+  version = "0.9.2";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-floorplan-plugin";
+    tag = finalAttrs.version;
+    hash = "sha256-I7cz0IONU+RESCA8C57Yxg5ieheryZ31ed9N9OxSeLA=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    netbox
+    django
+    netaddr
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_floorplan" ];
+
+  passthru.pluginName = "netbox_floorplan";
+
+  meta = {
+    description = "Netbox plugin providing floorplan mapping capability for locations and sites";
+    homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";
+    changelog = "https://github.com/netbox-community/netbox-floorplan-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ cobalt ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-interface-synchronization/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-interface-synchronization/package.nix
new file mode 100644
index 000000000000..c736e9605b24
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-interface-synchronization/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  django,
+  netaddr,
+  numpy,
+  psycopg,
+  requests,
+
+  # tests
+  netbox,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-interface-synchronization";
+  version = "4.5.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "NetTech2001";
+    repo = "netbox-interface-synchronization";
+    tag = finalAttrs.version;
+    hash = "sha256-DZ1xOfHop/rASWbBzVILVqvll94tQM7tRiSXwOo/QQI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    netaddr
+    requests
+    numpy
+    psycopg # not specified in pyproject.toml, but required at import time
+  ];
+
+  # netbox is required for the pythonImportsCheck; plugin does not provide unit tests
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_interface_synchronization" ];
+
+  passthru.pluginName = "netbox_interface_synchronization";
+
+  meta = {
+    description = "Netbox plugin to compare and synchronize interfaces between devices and device types";
+    homepage = "https://github.com/NetTech2001/netbox-interface-synchronization";
+    changelog = "https://github.com/NetTech2001/netbox-interface-synchronization/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
new file mode 100644
index 000000000000..a280e7aacd84
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-inventory";
+  version = "2.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ArnesSI";
+    repo = "netbox-inventory";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NTo9WYkjY4BdE3gSkzNKxjHiWVnLQGVZQ5s8e9u3VY0=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_inventory" ];
+
+  passthru.pluginName = "netbox_inventory";
+
+  meta = {
+    description = "NetBox plugin to manage hardware inventory";
+    homepage = "https://github.com/ArnesSI/netbox-inventory";
+    changelog = "https://github.com/ArnesSI/netbox-inventory/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
new file mode 100644
index 000000000000..bbfc4c2702c3
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-lifecycle/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+  django-polymorphic,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-lifecycle";
+  version = "1.1.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DanSheps";
+    repo = "netbox-lifecycle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iCBlwhaf6IFdni7FQyRPtRJVwt04w0Jc4R0CeQlIWCY=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_lifecycle" ];
+
+  dependencies = [ django-polymorphic ];
+
+  passthru.pluginName = "netbox_lifecycle";
+
+  meta = {
+    description = "NetBox plugin for managing Hardware EOL/EOS, and Support Contracts";
+    homepage = "https://github.com/DanSheps/netbox-lifecycle";
+    changelog = "https://github.com/DanSheps/netbox-lifecycle/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-lists/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-lists/package.nix
new file mode 100644
index 000000000000..83d38b775256
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-lists/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  netbox,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-lists";
+  version = "4.0.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "devon-mar";
+    repo = "netbox-lists";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RRUuvoeB3xfqlZr1v1zpRdmVZK9av52ZsADOh9s4toQ=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_lists" ];
+
+  passthru.pluginName = "netbox_lists";
+
+  meta = {
+    description = "NetBox plugin to generate IP and prefix lists. Integrates with Ansible, Terraform, Prometheus, Oxidized and more";
+    homepage = "https://github.com/devon-mar/netbox-lists";
+    changelog = "https://github.com/devon-mar/netbox-lists/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
new file mode 100644
index 000000000000..ab2b70078627
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-napalm-plugin/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+  napalm,
+  django,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-napalm-plugin";
+  version = "0.3.5";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-napalm-plugin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dtoiA6gvWL6aGBHmHTwqK8L0qRyA83GcUCGAmg9Xo8w=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ napalm ];
+
+  nativeCheckInputs = [
+    netbox
+    django
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_napalm_plugin" ];
+
+  passthru.pluginName = "netbox_napalm_plugin";
+
+  meta = {
+    description = "Netbox plugin for Napalm integration";
+    homepage = "https://github.com/netbox-community/netbox-napalm-plugin";
+    changelog = "https://github.com/netbox-community/netbox-napalm-plugin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix
new file mode 100644
index 000000000000..3480a252638c
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-plugin-prometheus-sd/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  django,
+  netaddr,
+  netbox,
+  psycopg,
+}:
+
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-plugin-prometheus-sd";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FlxPeters";
+    repo = "netbox-plugin-prometheus-sd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/TvpRRtyCNPmAuFk+wmcJldDniHEkV1t4Vvwa9Sl5eg=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    django
+    netaddr
+    psycopg # not specified in pyproject.toml, but required at import time
+  ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "netbox_prometheus_sd" ];
+
+  passthru.pluginName = "netbox_prometheus_sd";
+
+  meta = {
+    description = "Netbox plugin to provide Netbox entires to Prometheus HTTP service discovery";
+    homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
+    changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xanderio ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix
new file mode 100644
index 000000000000..c43388e2513d
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  pillow,
+  qrcode,
+  psycopg2,
+
+  # nativeCheckInputs
+  django,
+  netaddr,
+  netbox,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-qrcode";
+  version = "0.0.21";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-qrcode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A4qjpbfTULzS0UchUN9eX8jZmwoX/ej/18L/YAB8dKA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    qrcode
+    pillow
+  ];
+
+  nativeCheckInputs = [
+    django
+    netaddr
+    netbox
+    psycopg2 # not specified in pyproject.toml, but required at import time
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_qrcode" ];
+
+  passthru.pluginName = "netbox_qrcode";
+
+  meta = {
+    description = "Netbox plugin for generate QR codes for objects: Rack, Device, Cable";
+    homepage = "https://github.com/netbox-community/netbox-qrcode";
+    changelog = "https://github.com/netbox-community/netbox-qrcode/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix
new file mode 100644
index 000000000000..a4d25dfc1fc4
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-reorder-rack/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-reorder-rack";
+  version = "1.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-reorder-rack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lWC+Br66POJe3M8L+Pt5D1pWBr9qSpRLn2TcVMXKje4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  checkInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_reorder_rack" ];
+
+  passthru.pluginName = "netbox_reorder_rack";
+
+  meta = {
+    description = "NetBox plugin to allow users to reorder devices within a rack using a drag and drop UI";
+    homepage = "https://github.com/netbox-community/netbox-reorder-rack";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ minijackson ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
new file mode 100644
index 000000000000..76f3da9f2291
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-routing/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+  django-polymorphic,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-routing";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DanSheps";
+    repo = "netbox-routing";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3biANhaAi3uRtaXnAw4i6nWnHkARkkBVqyBHLXIMOdA=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_routing" ];
+
+  dependencies = [ django-polymorphic ];
+
+  passthru.pluginName = "netbox_routing";
+
+  meta = {
+    description = "NetBox plugin for tracking all kinds of routing information";
+    homepage = "https://github.com/DanSheps/netbox-routing";
+    changelog = "https://github.com/DanSheps/netbox-routing/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ benley ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
new file mode 100644
index 000000000000..afcc328a0efe
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-secrets/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+  pycryptodome,
+}:
+
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-secrets";
+  version = "3.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Onemind-Services-LLC";
+    repo = "netbox-secrets";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XB4upeu2C2ok0jmLX47tOjrjV4b/WXCpgtlRz9+MgAs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pycryptodome ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_secrets" ];
+
+  passthru.pluginName = "netbox_secrets";
+
+  meta = {
+    description = "NetBox plugin to enhance secret management with encrypted storage and flexible, user-friendly features";
+    homepage = "https://github.com/Onemind-Services-LLC/netbox-secrets";
+    changelog = "https://github.com/Onemind-Services-LLC/netbox-secrets/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
new file mode 100644
index 000000000000..ea2c490b0c57
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-security";
+  version = "1.5.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "andy-shady-org";
+    repo = "netbox-security";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DOutzFIF/ey2o9M3sb15rmbGJyzsTXfiwC5Rqks8vxc=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ netbox ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_security" ];
+
+  passthru.pluginName = "netbox_security";
+
+  meta = {
+    description = "NetBox plugin covering various security and NAT related models";
+    homepage = "https://github.com/andy-shady-org/netbox-security";
+    changelog = "https://github.com/andy-shady-org/netbox-security/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
new file mode 100644
index 000000000000..4e06008e1773
--- /dev/null
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-topology-views/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  netbox,
+  django,
+  netaddr,
+  python,
+}:
+buildPythonPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "netbox-topology-views";
+  version = "4.5.1";
+  pyproject = true;
+
+  disabled = python.pythonVersion != netbox.python.pythonVersion;
+
+  src = fetchFromGitHub {
+    owner = "netbox-community";
+    repo = "netbox-topology-views";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uKxIu8IPeEwBdRbtQaLWGwLnxvFyJ5FrScsU/ufyTuM=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    netbox
+    django
+    netaddr
+  ];
+
+  preFixup = ''
+    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
+  '';
+
+  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
+  pythonImportsCheck = [ "netbox_topology_views" ];
+
+  passthru.pluginName = "netbox_topology_views";
+
+  meta = {
+    description = "Netbox plugin for generate topology views/maps from your devices";
+    homepage = "https://github.com/netbox-community/netbox-topology-views";
+    changelog = "https://github.com/netbox-community/netbox-topology-views/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/by-name/ne/netbox_4_6/custom-static-root.patch b/pkgs/by-name/ne/netbox_4_6/custom-static-root.patch
deleted file mode 100644
index 1e295fa7e65e..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/custom-static-root.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/netbox/netbox/settings.py b/netbox/netbox/settings.py
-index f334a73a7..8e8d76f0e 100644
---- a/netbox/netbox/settings.py
-+++ b/netbox/netbox/settings.py
-@@ -604,7 +604,7 @@ X_FRAME_OPTIONS = 'SAMEORIGIN'
- 
- # Static files (CSS, JavaScript, Images)
- # STATIC_ROOT is deliberately not a configuration parameter; static files are collected to <NETBOX_ROOT>/static.
--STATIC_ROOT = os.path.join(NETBOX_ROOT, 'static')
-+STATIC_ROOT = getattr(configuration, 'STATIC_ROOT', os.path.join(NETBOX_ROOT, 'static')).rstrip('/')
- STATIC_URL = f'/{BASE_PATH}static/'
- STATICFILES_DIRS = (
-     os.path.join(BASE_DIR, 'project-static', 'dist'),
diff --git a/pkgs/by-name/ne/netbox_4_6/package.nix b/pkgs/by-name/ne/netbox_4_6/package.nix
deleted file mode 100644
index fa470b8446c5..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/package.nix
+++ /dev/null
@@ -1,148 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  fetchpatch2,
-  plugins ? _ps: [ ],
-  nixosTests,
-  nix-update-script,
-}:
-let
-  py = python3.override {
-    self = py;
-    packageOverrides = _final: prev: { django = prev.django_6; };
-  };
-
-  extraBuildInputs = plugins py.pkgs;
-in
-py.pkgs.buildPythonApplication (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox";
-  version = "4.6.8";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fhEcQBYL5R9Tv9CpAf3Ce1oIzsXCjtH5j+dP9sD6kdg=";
-  };
-
-  patches = [
-    ./custom-static-root.patch
-    # TODO: remove before upgrading to NetBox v4.7
-    (fetchpatch2 {
-      name = "upgrade-django-tables2-v3.0.patch";
-      url = "https://github.com/netbox-community/netbox/commit/d57346d9f0eef8126eafcd5033ea43864faeaf0d.patch";
-      hash = "sha256-6/wdd8wDVT4eqDKMNx8tmoPTDvw8OE7atf9nzg3LZzk=";
-    })
-  ];
-
-  dependencies =
-    (
-      with py.pkgs;
-      [
-        colorama
-        django
-        django-cors-headers
-        django-debug-toolbar
-        django-filter
-        django-graphiql-debug-toolbar
-        django-htmx
-        django-mptt
-        django-pglocks
-        django-prometheus
-        django-redis
-        django-rq
-        django-storages
-        django-tables2
-        django-taggit
-        django-timezone-field
-        djangorestframework
-        drf-spectacular
-        drf-spectacular-sidecar
-        feedparser
-        jinja2
-        markdown
-        netaddr
-        nh3
-        pillow
-        psycopg
-        pyyaml
-        requests
-        social-auth-core
-        social-auth-app-django
-        sorl-thumbnail
-        strawberry-graphql
-        strawberry-graphql-django
-        svgwrite
-        tablib
-
-        # Optional dependencies, kept here for backward compatibility
-
-        # for the S3 data source backend
-        boto3
-        # for Git data source backend
-        dulwich
-        # for error reporting
-        sentry-sdk
-      ]
-      ++ psycopg.optional-dependencies.c
-      ++ psycopg.optional-dependencies.pool
-      ++ social-auth-core.optional-dependencies.openidconnect
-    )
-    ++ extraBuildInputs;
-
-  nativeBuildInputs = with py.pkgs; [
-    mkdocs-material
-    mkdocs-material-extensions
-    mkdocstrings
-    mkdocstrings-python
-  ];
-
-  postBuild = ''
-    PYTHONPATH=$PYTHONPATH:netbox/
-    ${py.pythonOnBuildForHost.interpreter} -m mkdocs build
-  '';
-
-  installPhase = ''
-    mkdir -p $out/opt/netbox
-    cp -r . $out/opt/netbox
-    chmod +x $out/opt/netbox/netbox/manage.py
-    makeWrapper $out/opt/netbox/netbox/manage.py $out/bin/netbox \
-      --prefix PYTHONPATH : "$PYTHONPATH"
-  '';
-
-  passthru = {
-    python = py;
-    # PYTHONPATH of all dependencies used by the package
-    pythonPath = py.pkgs.makePythonPath finalAttrs.passthru.dependencies;
-    inherit (py.pkgs) gunicorn;
-    tests = {
-      netbox = nixosTests.netbox_4_6;
-    };
-    updateScript = nix-update-script { };
-    plugins = lib.recurseIntoAttrs (
-      lib.makeExtensible (
-        self:
-        lib.packagesFromDirectoryRecursive {
-          inherit (py.pkgs) callPackage;
-          directory = ./plugins;
-        }
-      )
-    );
-  };
-
-  meta = {
-    homepage = "https://github.com/netbox-community/netbox";
-    changelog = "https://github.com/netbox-community/netbox/blob/${finalAttrs.src.tag}/docs/release-notes/version-${lib.versions.majorMinor finalAttrs.version}.md";
-    description = "IP address management (IPAM) and data center infrastructure management (DCIM) tool";
-    mainProgram = "netbox";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      minijackson
-      transcaffeine
-    ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-attachments/package.nix
deleted file mode 100644
index eff058bf72cc..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-attachments/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  python,
-  netbox,
-  django,
-  netaddr,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-attachments";
-  version = "11.2.3";
-  pyproject = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "Kani999";
-    repo = "netbox-attachments";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-zuRwUKYywiyIm7qvOUmbxYfct+ZR+GmaQ4oxf3gMVY4=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_attachments" ];
-
-  passthru.pluginName = "netbox_attachments";
-
-  meta = {
-    description = "Plugin to manage attachments for any model";
-    homepage = "https://github.com/Kani999/netbox-attachments";
-    changelog = "https://github.com/Kani999/netbox-attachments/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-bgp/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-bgp/package.nix
deleted file mode 100644
index 0e79cf2632fb..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-bgp/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-bgp";
-  version = "0.19.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-bgp";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6LZLsUPC9L9L19KeXJilJvmZYcl6YwqysGO8nFAUmcI=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_bgp" ];
-
-  passthru.pluginName = "netbox_bgp";
-
-  meta = {
-    description = "NetBox plugin for BGP related objects documentation";
-    homepage = "https://github.com/netbox-community/netbox-bgp";
-    changelog = "https://github.com/netbox-community/netbox-bgp/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix
deleted file mode 100644
index 426769e39710..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-  netboxPlugins,
-  pydriller,
-}:
-let
-  inherit (netboxPlugins) netbox-napalm-plugin;
-in
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-config-backup";
-  version = "2.2.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DanSheps";
-    repo = "netbox-config-backup";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-PT7/RCpB7SAinQ8McQV59b9ouqqUSoEqEj0ultL37cs=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonRemoveDeps = [ "uuid" ]; # python builtin
-
-  dependencies = [
-    netbox-napalm-plugin
-    pydriller
-  ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_config_backup" ];
-
-  passthru.pluginName = "netbox_config_backup";
-
-  meta = {
-    description = "NetBox plugin for configuration backups using napalm";
-    homepage = "https://github.com/DanSheps/netbox-config-backup";
-    changelog = "https://github.com/DanSheps/netbox-config-backup/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contextmenus/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contextmenus/package.nix
deleted file mode 100644
index 8fb8565f6e3d..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contextmenus/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-contextmenus";
-  version = "1.4.14";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "PieterL75";
-    repo = "netbox_contextmenus";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YqyxZaHKXhMLDdBTAAKQsCBBSXikxBgcOvXEfa6f+0Y=";
-  };
-
-  build-system = [ setuptools ];
-
-  # pythonImportsCheck fails due to improperly configured django app
-
-  passthru.pluginName = "netbox_contextmenus";
-
-  meta = {
-    description = "Netbox plugin to add context buttons to the links, making navigating less clicky";
-    homepage = "https://github.com/PieterL75/netbox_contextmenus/";
-    changelog = "https://github.com/PieterL75/netbox_contextmenus/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contract/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contract/package.nix
deleted file mode 100644
index a0a16b52e530..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-contract/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  python,
-  fetchFromGitHub,
-  setuptools,
-  python-dateutil,
-  drf-yasg,
-  netbox,
-  netaddr,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-contract";
-  version = "2.4.7";
-  pyproject = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "mlebreuil";
-    repo = "netbox-contract";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kCb2wOu3bf1y/p5kdjpPivxZmwdmLAUV3nIb1Y/Viiw=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    python-dateutil
-    drf-yasg
-  ];
-
-  # running tests requires initialized django project
-  nativeCheckInputs = [
-    netbox
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_contract" ];
-
-  passthru.pluginName = "netbox_contract";
-
-  meta = {
-    description = "Contract plugin for netbox";
-    homepage = "https://github.com/mlebreuil/netbox-contract";
-    changelog = "https://github.com/mlebreuil/netbox-contract/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-custom-objects/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-custom-objects/package.nix
deleted file mode 100644
index 18ca75acb9cb..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-custom-objects/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-custom-objects";
-  version = "0.6.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "netboxlabs";
-    repo = "netbox-custom-objects";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-3ftZQWymD23+k29t6s6IE12JMvfGBcqaGZaFyaEWwrE=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  dontCheckPythonMetadata = true;
-  pythonImportsCheck = [ "netbox_custom_objects" ];
-  passthru.pluginName = "netbox_custom_objects";
-
-  meta = {
-    description = "NetBox plugin to create new object types";
-    homepage = "https://github.com/netboxlabs/netbox-custom-objects";
-    changelog = "https://github.com/netboxlabs/netbox-custom-objects/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.netboxLimitedUse;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-data-flows/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-data-flows/package.nix
deleted file mode 100644
index f665277196de..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-data-flows/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-data-flows";
-  version = "1.5.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Alef-Burzmali";
-    repo = "netbox-data-flows";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-LrClGEmei1IHK/mv0MkZQnEzbH4afg46W5miMLM9a0g=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_data_flows" ];
-
-  passthru.pluginName = "netbox_data_flows";
-
-  meta = {
-    description = "NetBox plugin to document data flows between systems and applications";
-    homepage = "https://github.com/Alef-Burzmali/netbox-data-flows";
-    changelog = "https://github.com/Alef-Burzmali/netbox-data-flows/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-dns/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-dns/package.nix
deleted file mode 100644
index 140d36a4205f..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-dns/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  dnspython,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-plugin-dns";
-  version = "1.5.11";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "peteeckel";
-    repo = "netbox-plugin-dns";
-    tag = finalAttrs.version;
-    hash = "sha256-9YMUrxqjyp9qixETAf/MpSTKO4HnItPH1qQ1MqGPcv4=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    dnspython
-  ];
-
-  # pythonImportsCheck fails due to improperly configured django app
-
-  passthru.pluginName = "netbox_dns";
-
-  meta = {
-    description = "Netbox plugin for managing DNS data";
-    homepage = "https://github.com/peteeckel/netbox-plugin-dns";
-    changelog = "https://github.com/peteeckel/netbox-plugin-dns/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-documents/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-documents/package.nix
deleted file mode 100644
index c57ff4dcaaa6..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-documents/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  drf-extra-fields,
-  python,
-  netbox,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-documents";
-  version = "0.8.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jasonyates";
-    repo = "netbox-documents";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-hupJ5gbRj/70oslEosob4gT2y2le5vOrq30t3NWl0nQ=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ drf-extra-fields ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_documents" ];
-
-  passthru.pluginName = "netbox_documents";
-
-  meta = {
-    description = "Plugin designed to faciliate the storage of site, circuit, device type and device specific documents within NetBox";
-    homepage = "https://github.com/jasonyates/netbox-documents";
-    changelog = "https://github.com/jasonyates/netbox-documents/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-floorplan-plugin/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-floorplan-plugin/package.nix
deleted file mode 100644
index ee15b3fe9501..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-floorplan-plugin/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  django,
-  netaddr,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-floorplan-plugin";
-  version = "0.9.2";
-  pyproject = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-floorplan-plugin";
-    tag = finalAttrs.version;
-    hash = "sha256-I7cz0IONU+RESCA8C57Yxg5ieheryZ31ed9N9OxSeLA=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_floorplan" ];
-
-  passthru.pluginName = "netbox_floorplan";
-
-  meta = {
-    description = "Netbox plugin providing floorplan mapping capability for locations and sites";
-    homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";
-    changelog = "https://github.com/netbox-community/netbox-floorplan-plugin/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ cobalt ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-interface-synchronization/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-interface-synchronization/package.nix
deleted file mode 100644
index c736e9605b24..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-interface-synchronization/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  django,
-  netaddr,
-  numpy,
-  psycopg,
-  requests,
-
-  # tests
-  netbox,
-  python,
-}:
-
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-interface-synchronization";
-  version = "4.5.8";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "NetTech2001";
-    repo = "netbox-interface-synchronization";
-    tag = finalAttrs.version;
-    hash = "sha256-DZ1xOfHop/rASWbBzVILVqvll94tQM7tRiSXwOo/QQI=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    django
-    netaddr
-    requests
-    numpy
-    psycopg # not specified in pyproject.toml, but required at import time
-  ];
-
-  # netbox is required for the pythonImportsCheck; plugin does not provide unit tests
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_interface_synchronization" ];
-
-  passthru.pluginName = "netbox_interface_synchronization";
-
-  meta = {
-    description = "Netbox plugin to compare and synchronize interfaces between devices and device types";
-    homepage = "https://github.com/NetTech2001/netbox-interface-synchronization";
-    changelog = "https://github.com/NetTech2001/netbox-interface-synchronization/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-inventory/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-inventory/package.nix
deleted file mode 100644
index a280e7aacd84..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-inventory/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-inventory";
-  version = "2.6.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ArnesSI";
-    repo = "netbox-inventory";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-NTo9WYkjY4BdE3gSkzNKxjHiWVnLQGVZQ5s8e9u3VY0=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_inventory" ];
-
-  passthru.pluginName = "netbox_inventory";
-
-  meta = {
-    description = "NetBox plugin to manage hardware inventory";
-    homepage = "https://github.com/ArnesSI/netbox-inventory";
-    changelog = "https://github.com/ArnesSI/netbox-inventory/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-lifecycle/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-lifecycle/package.nix
deleted file mode 100644
index bbfc4c2702c3..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-lifecycle/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-  django-polymorphic,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-lifecycle";
-  version = "1.1.9";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DanSheps";
-    repo = "netbox-lifecycle";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-iCBlwhaf6IFdni7FQyRPtRJVwt04w0Jc4R0CeQlIWCY=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_lifecycle" ];
-
-  dependencies = [ django-polymorphic ];
-
-  passthru.pluginName = "netbox_lifecycle";
-
-  meta = {
-    description = "NetBox plugin for managing Hardware EOL/EOS, and Support Contracts";
-    homepage = "https://github.com/DanSheps/netbox-lifecycle";
-    changelog = "https://github.com/DanSheps/netbox-lifecycle/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-lists/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-lists/package.nix
deleted file mode 100644
index 83d38b775256..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-lists/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  netbox,
-  python,
-}:
-
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-lists";
-  version = "4.0.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "devon-mar";
-    repo = "netbox-lists";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-RRUuvoeB3xfqlZr1v1zpRdmVZK9av52ZsADOh9s4toQ=";
-  };
-
-  build-system = [ hatchling ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_lists" ];
-
-  passthru.pluginName = "netbox_lists";
-
-  meta = {
-    description = "NetBox plugin to generate IP and prefix lists. Integrates with Ansible, Terraform, Prometheus, Oxidized and more";
-    homepage = "https://github.com/devon-mar/netbox-lists";
-    changelog = "https://github.com/devon-mar/netbox-lists/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-napalm-plugin/package.nix
deleted file mode 100644
index ab2b70078627..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-napalm-plugin/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-  napalm,
-  django,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-napalm-plugin";
-  version = "0.3.5";
-  pyproject = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-napalm-plugin";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-dtoiA6gvWL6aGBHmHTwqK8L0qRyA83GcUCGAmg9Xo8w=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ napalm ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_napalm_plugin" ];
-
-  passthru.pluginName = "netbox_napalm_plugin";
-
-  meta = {
-    description = "Netbox plugin for Napalm integration";
-    homepage = "https://github.com/netbox-community/netbox-napalm-plugin";
-    changelog = "https://github.com/netbox-community/netbox-napalm-plugin/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix
deleted file mode 100644
index 3480a252638c..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-plugin-prometheus-sd/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  poetry-core,
-
-  # dependencies
-  django,
-  netaddr,
-  netbox,
-  psycopg,
-}:
-
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-plugin-prometheus-sd";
-  version = "2.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "FlxPeters";
-    repo = "netbox-plugin-prometheus-sd";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/TvpRRtyCNPmAuFk+wmcJldDniHEkV1t4Vvwa9Sl5eg=";
-  };
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    django
-    netaddr
-    psycopg # not specified in pyproject.toml, but required at import time
-  ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "netbox_prometheus_sd" ];
-
-  passthru.pluginName = "netbox_prometheus_sd";
-
-  meta = {
-    description = "Netbox plugin to provide Netbox entires to Prometheus HTTP service discovery";
-    homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
-    changelog = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ xanderio ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-qrcode/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-qrcode/package.nix
deleted file mode 100644
index c43388e2513d..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-qrcode/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  pillow,
-  qrcode,
-  psycopg2,
-
-  # nativeCheckInputs
-  django,
-  netaddr,
-  netbox,
-  python,
-}:
-
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-qrcode";
-  version = "0.0.21";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-qrcode";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-A4qjpbfTULzS0UchUN9eX8jZmwoX/ej/18L/YAB8dKA=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    qrcode
-    pillow
-  ];
-
-  nativeCheckInputs = [
-    django
-    netaddr
-    netbox
-    psycopg2 # not specified in pyproject.toml, but required at import time
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_qrcode" ];
-
-  passthru.pluginName = "netbox_qrcode";
-
-  meta = {
-    description = "Netbox plugin for generate QR codes for objects: Rack, Device, Cable";
-    homepage = "https://github.com/netbox-community/netbox-qrcode";
-    changelog = "https://github.com/netbox-community/netbox-qrcode/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-reorder-rack/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-reorder-rack/package.nix
deleted file mode 100644
index a4d25dfc1fc4..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-reorder-rack/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-reorder-rack";
-  version = "1.1.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-reorder-rack";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-lWC+Br66POJe3M8L+Pt5D1pWBr9qSpRLn2TcVMXKje4=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  checkInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_reorder_rack" ];
-
-  passthru.pluginName = "netbox_reorder_rack";
-
-  meta = {
-    description = "NetBox plugin to allow users to reorder devices within a rack using a drag and drop UI";
-    homepage = "https://github.com/netbox-community/netbox-reorder-rack";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ minijackson ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-routing/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-routing/package.nix
deleted file mode 100644
index 76f3da9f2291..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-routing/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-  django-polymorphic,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-routing";
-  version = "0.4.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "DanSheps";
-    repo = "netbox-routing";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-3biANhaAi3uRtaXnAw4i6nWnHkARkkBVqyBHLXIMOdA=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_routing" ];
-
-  dependencies = [ django-polymorphic ];
-
-  passthru.pluginName = "netbox_routing";
-
-  meta = {
-    description = "NetBox plugin for tracking all kinds of routing information";
-    homepage = "https://github.com/DanSheps/netbox-routing";
-    changelog = "https://github.com/DanSheps/netbox-routing/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ benley ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-secrets/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-secrets/package.nix
deleted file mode 100644
index afcc328a0efe..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-secrets/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-  pycryptodome,
-}:
-
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-secrets";
-  version = "3.1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Onemind-Services-LLC";
-    repo = "netbox-secrets";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-XB4upeu2C2ok0jmLX47tOjrjV4b/WXCpgtlRz9+MgAs=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ pycryptodome ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_secrets" ];
-
-  passthru.pluginName = "netbox_secrets";
-
-  meta = {
-    description = "NetBox plugin to enhance secret management with encrypted storage and flexible, user-friendly features";
-    homepage = "https://github.com/Onemind-Services-LLC/netbox-secrets";
-    changelog = "https://github.com/Onemind-Services-LLC/netbox-secrets/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-security/package.nix
deleted file mode 100644
index ea2c490b0c57..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-security/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-security";
-  version = "1.5.10";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "andy-shady-org";
-    repo = "netbox-security";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-DOutzFIF/ey2o9M3sb15rmbGJyzsTXfiwC5Rqks8vxc=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ netbox ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_security" ];
-
-  passthru.pluginName = "netbox_security";
-
-  meta = {
-    description = "NetBox plugin covering various security and NAT related models";
-    homepage = "https://github.com/andy-shady-org/netbox-security";
-    changelog = "https://github.com/andy-shady-org/netbox-security/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-topology-views/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-topology-views/package.nix
deleted file mode 100644
index 4e06008e1773..000000000000
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-topology-views/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  netbox,
-  django,
-  netaddr,
-  python,
-}:
-buildPythonPackage (finalAttrs: {
-  __structuredAttrs = true;
-
-  pname = "netbox-topology-views";
-  version = "4.5.1";
-  pyproject = true;
-
-  disabled = python.pythonVersion != netbox.python.pythonVersion;
-
-  src = fetchFromGitHub {
-    owner = "netbox-community";
-    repo = "netbox-topology-views";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-uKxIu8IPeEwBdRbtQaLWGwLnxvFyJ5FrScsU/ufyTuM=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    netbox
-    django
-    netaddr
-  ];
-
-  preFixup = ''
-    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
-  '';
-
-  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
-  pythonImportsCheck = [ "netbox_topology_views" ];
-
-  passthru.pluginName = "netbox_topology_views";
-
-  meta = {
-    description = "Netbox plugin for generate topology views/maps from your devices";
-    homepage = "https://github.com/netbox-community/netbox-topology-views";
-    changelog = "https://github.com/netbox-community/netbox-topology-views/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ felbinger ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aac8039148c3..22cfe067e556 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2512,8 +2512,7 @@ with pkgs;
 
   ioskeley-mono = recurseIntoAttrs (callPackage ../data/fonts/ioskeley-mono { });
 
-  # Not in aliases because it wouldn't get picked up by callPackage
-  netbox = netbox_4_6;
+  netbox_4_6 = netbox;
 
   netboxPlugins = recurseIntoAttrs netbox.plugins;
 
