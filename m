From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rsyslog: migrate to by-name
Date: Sun, 05 Apr 2026 13:27:50 +0000
Message-ID: <506949.patch.37bb196f05a5@nixpkgs.nixlore.dev>
In-Reply-To: <506949@nixpkgs.nixlore.dev>
References: <506949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506949/commits/37bb196f05a5d4c89c2082e081112873387f9b51
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsyslog/package.nix   | 198 ++++++++++++++++++++++++++
 pkgs/tools/system/rsyslog/default.nix | 198 --------------------------
 pkgs/top-level/all-packages.nix       |   5 -
 3 files changed, 198 insertions(+), 203 deletions(-)
 create mode 100644 pkgs/by-name/rs/rsyslog/package.nix
 delete mode 100644 pkgs/tools/system/rsyslog/default.nix

diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
new file mode 100644
index 000000000000..63d385b09431
--- /dev/null
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -0,0 +1,198 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  autoreconfHook,
+  libestr,
+  json_c,
+  zlib,
+  docutils,
+  libfastjson,
+  withKrb5 ? true,
+  libkrb5,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
+  withJemalloc ? true,
+  jemalloc,
+  withMysql ? true,
+  libmysqlclient,
+  withPostgres ? true,
+  libpq,
+  withDbi ? true,
+  libdbi,
+  withNetSnmp ? true,
+  net-snmp,
+  withUuid ? true,
+  libuuid,
+  withCurl ? true,
+  curl,
+  withGnutls ? true,
+  gnutls,
+  withGcrypt ? true,
+  libgcrypt,
+  withLognorm ? true,
+  liblognorm,
+  withMaxminddb ? true,
+  libmaxminddb,
+  withOpenssl ? true,
+  openssl,
+  withRelp ? true,
+  librelp,
+  withKsi ? false, # Currently Broken
+  libksi,
+  withLogging ? true,
+  liblogging,
+  withNet ? true,
+  libnet,
+  withHadoop ? false, # Currently Broken
+  hadoop,
+  withRdkafka ? true,
+  rdkafka,
+  withMongo ? true,
+  mongoc,
+  withCzmq ? true,
+  czmq,
+  withRabbitmq ? true,
+  rabbitmq-c,
+  withHiredis ? true,
+  hiredis,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rsyslog";
+  version = "8.2512.0";
+
+  src = fetchurl {
+    url = "https://www.rsyslog.com/files/download/rsyslog/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-k8UAJdkLbHlfo1DVaj2DK/zkUEPqm9aCQNnCqTlLxik=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    docutils
+  ];
+
+  buildInputs = [
+    libfastjson
+    libestr
+    json_c
+    zlib
+  ]
+  ++ lib.optional withKrb5 libkrb5
+  ++ lib.optional withJemalloc jemalloc
+  ++ lib.optional withPostgres libpq
+  ++ lib.optional withDbi libdbi
+  ++ lib.optional withNetSnmp net-snmp
+  ++ lib.optional withUuid libuuid
+  ++ lib.optional withCurl curl
+  ++ lib.optional withGnutls gnutls
+  ++ lib.optional withGcrypt libgcrypt
+  ++ lib.optional withLognorm liblognorm
+  ++ lib.optional withOpenssl openssl
+  ++ lib.optional withRelp librelp
+  ++ lib.optional withKsi libksi
+  ++ lib.optional withLogging liblogging
+  ++ lib.optional withNet libnet
+  ++ lib.optional withHadoop hadoop
+  ++ lib.optional withRdkafka rdkafka
+  ++ lib.optionals withMongo [ mongoc ]
+  ++ lib.optional withCzmq czmq
+  ++ lib.optional withRabbitmq rabbitmq-c
+  ++ lib.optional withHiredis hiredis
+  ++ lib.optional withMaxminddb libmaxminddb
+  ++ lib.optional withMysql libmysqlclient
+  ++ lib.optional withSystemd systemd;
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--with-systemdsystemunitdir=\${out}/etc/systemd/system"
+    (lib.enableFeature true "largefile")
+    (lib.enableFeature true "regexp")
+    (lib.enableFeature withKrb5 "gssapi-krb5")
+    (lib.enableFeature true "klog")
+    (lib.enableFeature true "kmsg")
+    (lib.enableFeature withSystemd "imjournal")
+    (lib.enableFeature true "inet")
+    (lib.enableFeature withJemalloc "jemalloc")
+    (lib.enableFeature true "unlimited-select")
+    (lib.enableFeature withCurl "clickhouse")
+    (lib.enableFeature false "debug")
+    (lib.enableFeature false "debug-symbols")
+    (lib.enableFeature true "debugless")
+    (lib.enableFeature false "valgrind")
+    (lib.enableFeature false "diagtools")
+    (lib.enableFeature withCurl "fmhttp")
+    (lib.enableFeature true "usertools")
+    (lib.enableFeature withMysql "mysql")
+    (lib.enableFeature withPostgres "pgsql")
+    (lib.enableFeature withDbi "libdbi")
+    (lib.enableFeature withNetSnmp "snmp")
+    (lib.enableFeature withUuid "uuid")
+    (lib.enableFeature withCurl "elasticsearch")
+    (lib.enableFeature withGnutls "gnutls")
+    (lib.enableFeature withGcrypt "libgcrypt")
+    (lib.enableFeature true "rsyslogrt")
+    (lib.enableFeature true "rsyslogd")
+    (lib.enableFeature true "mail")
+    (lib.enableFeature withLognorm "mmnormalize")
+    (lib.enableFeature withMaxminddb "mmdblookup")
+    (lib.enableFeature true "mmjsonparse")
+    (lib.enableFeature true "mmaudit")
+    (lib.enableFeature true "mmanon")
+    (lib.enableFeature true "mmutf8fix")
+    (lib.enableFeature true "mmcount")
+    (lib.enableFeature true "mmsequence")
+    (lib.enableFeature true "mmfields")
+    (lib.enableFeature true "mmpstrucdata")
+    (lib.enableFeature withOpenssl "mmrfc5424addhmac")
+    (lib.enableFeature withRelp "relp")
+    (lib.enableFeature withKsi "ksi-ls12")
+    (lib.enableFeature withLogging "liblogging-stdlog")
+    (lib.enableFeature withLogging "rfc3195")
+    (lib.enableFeature true "imfile")
+    (lib.enableFeature false "imsolaris")
+    (lib.enableFeature true "imptcp")
+    (lib.enableFeature true "impstats")
+    (lib.enableFeature true "omprog")
+    (lib.enableFeature withNet "omudpspoof")
+    (lib.enableFeature true "omstdout")
+    (lib.enableFeature withSystemd "omjournal")
+    (lib.enableFeature true "pmlastmsg")
+    (lib.enableFeature true "pmcisconames")
+    (lib.enableFeature true "pmciscoios")
+    (lib.enableFeature true "pmaixforwardedfrom")
+    (lib.enableFeature true "pmsnare")
+    (lib.enableFeature true "omruleset")
+    (lib.enableFeature true "omuxsock")
+    (lib.enableFeature true "mmsnmptrapd")
+    (lib.enableFeature withHadoop "omhdfs")
+    (lib.enableFeature withRdkafka "omkafka")
+    (lib.enableFeature withMongo "ommongodb")
+    (lib.enableFeature withCzmq "imczmq")
+    (lib.enableFeature withCzmq "omczmq")
+    (lib.enableFeature withRabbitmq "omrabbitmq")
+    (lib.enableFeature withHiredis "omhiredis")
+    (lib.enableFeature withCurl "omhttp")
+    (lib.enableFeature true "generate-man-pages")
+  ];
+
+  env.NIX_CFLAGS_LINK = "-lz";
+
+  passthru.tests = {
+    nixos-rsyslogd = nixosTests.rsyslogd;
+  };
+
+  meta = {
+    homepage = "https://www.rsyslog.com/";
+    description = "Enhanced syslog implementation";
+    mainProgram = "rsyslogd";
+    changelog = "https://raw.githubusercontent.com/rsyslog/rsyslog/v${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/tools/system/rsyslog/default.nix b/pkgs/tools/system/rsyslog/default.nix
deleted file mode 100644
index d7b4b16ad734..000000000000
--- a/pkgs/tools/system/rsyslog/default.nix
+++ /dev/null
@@ -1,198 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  autoreconfHook,
-  libestr,
-  json_c,
-  zlib,
-  docutils,
-  libfastjson,
-  withKrb5 ? true,
-  libkrb5,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
-  withJemalloc ? true,
-  jemalloc,
-  withMysql ? true,
-  libmysqlclient,
-  withPostgres ? true,
-  libpq,
-  withDbi ? true,
-  libdbi,
-  withNetSnmp ? true,
-  net-snmp,
-  withUuid ? true,
-  libuuid,
-  withCurl ? true,
-  curl,
-  withGnutls ? true,
-  gnutls,
-  withGcrypt ? true,
-  libgcrypt,
-  withLognorm ? true,
-  liblognorm,
-  withMaxminddb ? true,
-  libmaxminddb,
-  withOpenssl ? true,
-  openssl,
-  withRelp ? true,
-  librelp,
-  withKsi ? true,
-  libksi,
-  withLogging ? true,
-  liblogging,
-  withNet ? true,
-  libnet,
-  withHadoop ? true,
-  hadoop,
-  withRdkafka ? true,
-  rdkafka,
-  withMongo ? true,
-  mongoc,
-  withCzmq ? true,
-  czmq,
-  withRabbitmq ? true,
-  rabbitmq-c,
-  withHiredis ? true,
-  hiredis,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rsyslog";
-  version = "8.2512.0";
-
-  src = fetchurl {
-    url = "https://www.rsyslog.com/files/download/rsyslog/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-k8UAJdkLbHlfo1DVaj2DK/zkUEPqm9aCQNnCqTlLxik=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    docutils
-  ];
-
-  buildInputs = [
-    libfastjson
-    libestr
-    json_c
-    zlib
-  ]
-  ++ lib.optional withKrb5 libkrb5
-  ++ lib.optional withJemalloc jemalloc
-  ++ lib.optional withPostgres libpq
-  ++ lib.optional withDbi libdbi
-  ++ lib.optional withNetSnmp net-snmp
-  ++ lib.optional withUuid libuuid
-  ++ lib.optional withCurl curl
-  ++ lib.optional withGnutls gnutls
-  ++ lib.optional withGcrypt libgcrypt
-  ++ lib.optional withLognorm liblognorm
-  ++ lib.optional withOpenssl openssl
-  ++ lib.optional withRelp librelp
-  ++ lib.optional withKsi libksi
-  ++ lib.optional withLogging liblogging
-  ++ lib.optional withNet libnet
-  ++ lib.optional withHadoop hadoop
-  ++ lib.optional withRdkafka rdkafka
-  ++ lib.optionals withMongo [ mongoc ]
-  ++ lib.optional withCzmq czmq
-  ++ lib.optional withRabbitmq rabbitmq-c
-  ++ lib.optional withHiredis hiredis
-  ++ lib.optional withMaxminddb libmaxminddb
-  ++ lib.optional withMysql libmysqlclient
-  ++ lib.optional withSystemd systemd;
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    "--with-systemdsystemunitdir=\${out}/etc/systemd/system"
-    (lib.enableFeature true "largefile")
-    (lib.enableFeature true "regexp")
-    (lib.enableFeature withKrb5 "gssapi-krb5")
-    (lib.enableFeature true "klog")
-    (lib.enableFeature true "kmsg")
-    (lib.enableFeature withSystemd "imjournal")
-    (lib.enableFeature true "inet")
-    (lib.enableFeature withJemalloc "jemalloc")
-    (lib.enableFeature true "unlimited-select")
-    (lib.enableFeature withCurl "clickhouse")
-    (lib.enableFeature false "debug")
-    (lib.enableFeature false "debug-symbols")
-    (lib.enableFeature true "debugless")
-    (lib.enableFeature false "valgrind")
-    (lib.enableFeature false "diagtools")
-    (lib.enableFeature withCurl "fmhttp")
-    (lib.enableFeature true "usertools")
-    (lib.enableFeature withMysql "mysql")
-    (lib.enableFeature withPostgres "pgsql")
-    (lib.enableFeature withDbi "libdbi")
-    (lib.enableFeature withNetSnmp "snmp")
-    (lib.enableFeature withUuid "uuid")
-    (lib.enableFeature withCurl "elasticsearch")
-    (lib.enableFeature withGnutls "gnutls")
-    (lib.enableFeature withGcrypt "libgcrypt")
-    (lib.enableFeature true "rsyslogrt")
-    (lib.enableFeature true "rsyslogd")
-    (lib.enableFeature true "mail")
-    (lib.enableFeature withLognorm "mmnormalize")
-    (lib.enableFeature withMaxminddb "mmdblookup")
-    (lib.enableFeature true "mmjsonparse")
-    (lib.enableFeature true "mmaudit")
-    (lib.enableFeature true "mmanon")
-    (lib.enableFeature true "mmutf8fix")
-    (lib.enableFeature true "mmcount")
-    (lib.enableFeature true "mmsequence")
-    (lib.enableFeature true "mmfields")
-    (lib.enableFeature true "mmpstrucdata")
-    (lib.enableFeature withOpenssl "mmrfc5424addhmac")
-    (lib.enableFeature withRelp "relp")
-    (lib.enableFeature withKsi "ksi-ls12")
-    (lib.enableFeature withLogging "liblogging-stdlog")
-    (lib.enableFeature withLogging "rfc3195")
-    (lib.enableFeature true "imfile")
-    (lib.enableFeature false "imsolaris")
-    (lib.enableFeature true "imptcp")
-    (lib.enableFeature true "impstats")
-    (lib.enableFeature true "omprog")
-    (lib.enableFeature withNet "omudpspoof")
-    (lib.enableFeature true "omstdout")
-    (lib.enableFeature withSystemd "omjournal")
-    (lib.enableFeature true "pmlastmsg")
-    (lib.enableFeature true "pmcisconames")
-    (lib.enableFeature true "pmciscoios")
-    (lib.enableFeature true "pmaixforwardedfrom")
-    (lib.enableFeature true "pmsnare")
-    (lib.enableFeature true "omruleset")
-    (lib.enableFeature true "omuxsock")
-    (lib.enableFeature true "mmsnmptrapd")
-    (lib.enableFeature withHadoop "omhdfs")
-    (lib.enableFeature withRdkafka "omkafka")
-    (lib.enableFeature withMongo "ommongodb")
-    (lib.enableFeature withCzmq "imczmq")
-    (lib.enableFeature withCzmq "omczmq")
-    (lib.enableFeature withRabbitmq "omrabbitmq")
-    (lib.enableFeature withHiredis "omhiredis")
-    (lib.enableFeature withCurl "omhttp")
-    (lib.enableFeature true "generate-man-pages")
-  ];
-
-  env.NIX_CFLAGS_LINK = "-lz";
-
-  passthru.tests = {
-    nixos-rsyslogd = nixosTests.rsyslogd;
-  };
-
-  meta = {
-    homepage = "https://www.rsyslog.com/";
-    description = "Enhanced syslog implementation";
-    mainProgram = "rsyslogd";
-    changelog = "https://raw.githubusercontent.com/rsyslog/rsyslog/v${finalAttrs.version}/ChangeLog";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b74acf1f8d7..3b21df77052b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1935,11 +1935,6 @@ with pkgs;
 
   roundcubePlugins = recurseIntoAttrs (callPackage ../servers/roundcube/plugins { });
 
-  rsyslog = callPackage ../tools/system/rsyslog {
-    withHadoop = false; # Currently Broken
-    withKsi = false; # Currently Broken
-  };
-
   rsyslog-light = rsyslog.override {
     withKrb5 = false;
     withSystemd = false;
