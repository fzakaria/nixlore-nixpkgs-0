From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zabbix{60,70,74}.plugins.{ember-plus,mongodb,mssql,nviaid-gpu,postgresql}: Init
Date: Sun, 27 Sep 2026 11:30:28 +0000
Message-ID: <567440.patch.61f0df8834f4@nixpkgs.nixlore.dev>
In-Reply-To: <567440@nixpkgs.nixlore.dev>
References: <567440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567440/commits/61f0df8834f4b76ff6bd7c1b7365b0289a7823d7
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  4 +++
 .../package.nix                               | 30 ----------------
 pkgs/servers/monitoring/zabbix/versions.nix   | 12 +++++++
 .../zabbix-agent2-plugins/ember-plus.nix      | 33 +++++++++++++++++
 .../zabbix/zabbix-agent2-plugins/mongodb.nix  | 33 +++++++++++++++++
 .../zabbix/zabbix-agent2-plugins/mssql.nix    | 33 +++++++++++++++++
 .../zabbix-agent2-plugins/postgresql.nix      | 36 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               | 12 +++++++
 9 files changed, 164 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
 create mode 100644 pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
 create mode 100644 pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/mongodb.nix
 create mode 100644 pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/mssql.nix
 create mode 100644 pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index b73e3ca56f78..9746424137ae 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -36,6 +36,10 @@
 - `zabbix.<package>` now defaults to version 7.4. If you want to keep using Zabbix 6.0, use `pkgs.zabbix60.<package>`.
   Note that Zabbix 6.0 is in limited support, and will be deprecated on February 28, 2027. Consider upgrading.
 
+- `zabbix-agent2-plugin-postgresql` is now moved to `zabbix{60,70,74}.plugins.postgresql`.
+
+- Official Zabbix plugins (ember-plus, mongodb, and mssql) have been added under `zabbix{60,70,74}.plugins.<plugin>`.
+
 - `perlPackages.NetOAuth` has been updated from 0.28 to 0.33.
   Callers that verify messages must now set `allowed_signature_methods` per message or configure `@Net::OAuth::ALLOWED_SIGNATURE_METHODS`; `verify` otherwise throws an exception.
   See the [upstream changelog](https://metacpan.org/dist/Net-OAuth/changes) for details.
diff --git a/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix b/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
deleted file mode 100644
index 938cbf8e9889..000000000000
--- a/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchurl,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "zabbix-agent2-plugin-postgresql";
-  version = "7.4.14";
-
-  src = fetchurl {
-    url = "https://cdn.zabbix.com/zabbix-agent2-plugins/sources/postgresql/zabbix-agent2-plugin-postgresql-${finalAttrs.version}.tar.gz";
-    hash = "sha256-H+WwJ9RrITeWKErMW+vcEG/Z2rAjbznVg/dK3ZM7j0I=";
-  };
-
-  vendorHash = null;
-
-  meta = {
-    description = "Required tool for Zabbix agent integrated PostgreSQL monitoring";
-    mainProgram = "postgresql";
-    homepage = "https://www.zabbix.com/integrations/postgresql";
-    license =
-      if (lib.versions.major finalAttrs.version >= "7") then
-        lib.licenses.agpl3Only
-      else
-        lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ gador ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
index 7cc388aaaeb3..560193b68883 100644
--- a/pkgs/servers/monitoring/zabbix/versions.nix
+++ b/pkgs/servers/monitoring/zabbix/versions.nix
@@ -2,13 +2,25 @@ generic: {
   v74 = generic {
     version = "7.4.14";
     hash = "sha256-795fbxmJbwIAu1JF44ZgNWZyccex6EYm0mCV8kpvu0I=";
+    emberPlusHash = "sha256-riwnpB9ziZhIy9Lqt+JBEfdMR89ZRDmaGC1ibKu6fcU=";
+    mongodbHash = "sha256-zW4wmh422+BlMgtR8+zrrOgTMMtWJbXPRu9MgZwNUt8=";
+    mssqlHash = "sha256-wygP7Li39+MfX+b3h5YJmYhDQKd/ta/sMuLtZI6UgiE=";
+    postgresqlHash = "sha256-H+WwJ9RrITeWKErMW+vcEG/Z2rAjbznVg/dK3ZM7j0I=";
   };
   v70 = generic {
     version = "7.0.30";
     hash = "sha256-wMpAeRGa3uxBNeM1HRuEkVet4HbDUsAGco5zLxcHIyw=";
+    emberPlusHash = "sha256-BXFaELxPrUSIF8+/Jpv+WfGYpJA4VK8wdL4oDFPn+/A=";
+    mongodbHash = "sha256-DhDqLXjGAQXBn9U5fVhZgxsP0MHMKgz35YI8K74mWxo=";
+    mssqlHash = "sha256-Ow15PXUq+kKyeM7j/TNZe/LKKDcmdpB04XE3SkagdRI=";
+    postgresqlHash = "sha256-7BFLstJRAh+rdDW9G7kspMYqRubdfXS9AimMDuMB8UM=";
   };
   v60 = generic {
     version = "6.0.48";
     hash = "sha256-cIibBi7O1e5YKjznoyli/lq7gX/UhoPEc8K8a1kDZJw=";
+    emberPlusHash = "sha256-KtypkgjExw0aajGGr8gFi6VCpofaI/fd+BgBUqdvgBQ=";
+    mongodbHash = "sha256-5RC9rYj4/2MkGPpCmR/hVERp1NxDSTcyn0DZRarFAIM=";
+    mssqlHash = "sha256-UoIHydaa8CPRF2uXXLQAGnX+ImMyMqE3vdMB8e8Zn1c=";
+    postgresqlHash = "sha256-uBkcF5J9BgmqNPTiMPGf4EgUHbidqrLygud7dHFLSe0=";
   };
 }
diff --git a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
new file mode 100644
index 000000000000..9c312ba7e7b9
--- /dev/null
+++ b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+}:
+
+import ../versions.nix (
+  { version, emberPlusHash, ... }:
+  buildGoModule (finalAttrs: {
+    pname = "zabbix-agent2-plugin-ember-plus";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://cdn.zabbix.com/zabbix-agent2-plugins/sources/ember-plus/zabbix-agent2-plugin-ember-plus-${finalAttrs.version}.tar.gz";
+      hash = emberPlusHash;
+    };
+
+    vendorHash = null;
+
+    meta = {
+      description = "Zabbix agent2 plugin for monitoring Ember Plus";
+      mainProgram = "ember-plus";
+      homepage = "https://www.zabbix.com/documentation/current/en/manual/appendix/config/zabbix_agent2_plugins/ember_plus_plugin";
+      license =
+        if (lib.versions.major finalAttrs.version >= "7") then
+          lib.licenses.agpl3Only
+        else
+          lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [ thelolcoder2007 ];
+      platforms = lib.platforms.linux;
+    };
+  })
+)
diff --git a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/mongodb.nix b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/mongodb.nix
new file mode 100644
index 000000000000..059205cc9645
--- /dev/null
+++ b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/mongodb.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+}:
+
+import ../versions.nix (
+  { version, mongodbHash, ... }:
+  buildGoModule (finalAttrs: {
+    pname = "zabbix-agent2-plugin-mongodb";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://cdn.zabbix.com/zabbix-agent2-plugins/sources/mongodb/zabbix-agent2-plugin-mongodb-${finalAttrs.version}.tar.gz";
+      hash = mongodbHash;
+    };
+
+    vendorHash = null;
+
+    meta = {
+      description = "Zabbix agent2 plugin for monitoring Mongodb";
+      mainProgram = "mongodb";
+      homepage = "https://www.zabbix.com/documentation/current/en/manual/appendix/config/zabbix_agent2_plugins/mongodb_plugin";
+      license =
+        if (lib.versions.major finalAttrs.version >= "7") then
+          lib.licenses.agpl3Only
+        else
+          lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [ thelolcoder2007 ];
+      platforms = lib.platforms.linux;
+    };
+  })
+)
diff --git a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/mssql.nix b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/mssql.nix
new file mode 100644
index 000000000000..295ee9324432
--- /dev/null
+++ b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/mssql.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+}:
+
+import ../versions.nix (
+  { version, mssqlHash, ... }:
+  buildGoModule (finalAttrs: {
+    pname = "zabbix-agent2-plugin-mssql";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://cdn.zabbix.com/zabbix-agent2-plugins/sources/mssql/zabbix-agent2-plugin-mssql-${finalAttrs.version}.tar.gz";
+      hash = mssqlHash;
+    };
+
+    vendorHash = null;
+
+    meta = {
+      description = "Zabbix agent2 plugin for monitoring Microsoft SQL servers";
+      mainProgram = "mssql";
+      homepage = "https://www.zabbix.com/documentation/current/en/manual/appendix/config/zabbix_agent2_plugins/mssql_plugin";
+      license =
+        if (lib.versions.major finalAttrs.version >= "7") then
+          lib.licenses.agpl3Only
+        else
+          lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [ thelolcoder2007 ];
+      platforms = lib.platforms.linux;
+    };
+  })
+)
diff --git a/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix
new file mode 100644
index 000000000000..54d7b9a54a2f
--- /dev/null
+++ b/pkgs/servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+}:
+
+import ../versions.nix (
+  { version, postgresqlHash, ... }:
+  buildGoModule (finalAttrs: {
+    pname = "zabbix-agent2-plugin-postgresql";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://cdn.zabbix.com/zabbix-agent2-plugins/sources/postgresql/zabbix-agent2-plugin-postgresql-${finalAttrs.version}.tar.gz";
+      hash = postgresqlHash;
+    };
+
+    vendorHash = null;
+
+    meta = {
+      description = "Required tool for Zabbix agent integrated PostgreSQL monitoring";
+      mainProgram = "postgresql";
+      homepage = "https://www.zabbix.com/integrations/postgresql";
+      license =
+        if (lib.versions.major finalAttrs.version >= "7") then
+          lib.licenses.agpl3Only
+        else
+          lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [
+        gador
+        thelolcoder2007
+      ];
+      platforms = lib.platforms.linux;
+    };
+  })
+)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f5d1e3ca68b5..27ea3fac8c00 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3137,6 +3137,7 @@ mapAliases {
   yubikey-manager-qt = throw "'yubikey-manager-qt' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
   yubikey-personalization-gui = throw "'yubikey-personalization-gui' has been removed due to being archived upstream. Consider using 'yubioath-flutter' instead."; # Added 2025-06-07
   zabbix72 = throw "'zabbix72' was removed as it has reached its end of life"; # Added 2026-02-11
+  zabbix-agent2-plugin-postgresql = throw "'zabbix-agent2-plugin-postgresql' is moved to 'zabbix74.plugins.postgresql'"; # Added 2026-09-27
   zandronum-alpha = throw "'zandronum-alpha' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
   zandronum-alpha-server = throw "'zandronum-alpha-server' has been removed as it was broken and the stable version has caught up"; # Added 2025-10-19
   zap-chip-gui = throw "the gui variant of zap-chip was removed as it was not really functional"; # Added 2026-05-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 963543744b99..c9e0bb0d7272 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7519,6 +7519,18 @@ with pkgs;
     web = (callPackages ../servers/monitoring/zabbix/web.nix { }).${version};
     agent2 = (callPackages ../servers/monitoring/zabbix/agent2.nix { }).${version};
 
+    plugins = {
+      ember-plus =
+        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/ember-plus.nix { }).${version};
+      mongodb =
+        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/mongodb.nix { }).${version};
+      mssql = (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/mssql.nix { }).${version};
+      nvidia-gpu =
+        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/nvidia-gpu.nix { }).${version};
+      postgresql =
+        (callPackages ../servers/monitoring/zabbix/zabbix-agent2-plugins/postgresql.nix { }).${version};
+    };
+
     # backwards compatibility
     server = server-pgsql;
   };
