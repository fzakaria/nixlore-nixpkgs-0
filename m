From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for logging and monitoring agents
Date: Sat, 03 Oct 2026 13:43:40 +0000
Message-ID: <569813.patch.4af7897531cd@nixpkgs.nixlore.dev>
In-Reply-To: <569813@nixpkgs.nixlore.dev>
References: <569813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569813/commits/4af7897531cda42c4609f54be8bbbc948dc43ca6
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-bit/package.nix            | 4 ++--
 pkgs/by-name/gr/grafana-alloy/package.nix         | 6 +++---
 pkgs/by-name/ic/icinga2/package.nix               | 4 ++--
 pkgs/by-name/no/node-problem-detector/package.nix | 4 ++--
 pkgs/by-name/rs/rsyslog/package.nix               | 6 +++---
 pkgs/by-name/sy/syslogng/package.nix              | 4 ++--
 pkgs/misc/logging/beats/7.x.nix                   | 6 +++---
 pkgs/tools/misc/graylog/graylog.nix               | 4 ++--
 pkgs/tools/networking/dd-agent/datadog-agent.nix  | 8 ++++----
 pkgs/tools/system/netdata/default.nix             | 4 ++--
 10 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
index 41c20d4c4920..941936e653e0 100644
--- a/pkgs/by-name/fl/fluent-bit/package.nix
+++ b/pkgs/by-name/fl/fluent-bit/package.nix
@@ -22,7 +22,7 @@
   pkg-config,
   rdkafka,
   sqlite,
-  systemd,
+  systemdLibs,
   versionCheckHook,
   zstd,
 }:
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # libbpf doesn't build for Darwin yet.
     libbpf
-    systemd
+    systemdLibs
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 95e24d8005b3..734317fcbab8 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -5,7 +5,7 @@
   fetchNpmDeps,
   buildGoModule,
   buildNpmPackage,
-  systemd,
+  systemdLibs,
   installShellFiles,
   versionCheckHook,
   nixosTests,
@@ -96,7 +96,7 @@ buildGoModule (finalAttrs: {
     // lib.optionalAttrs (stdenv.hostPlatform.isLinux) {
       # Uses go-systemd, which uses libsystemd headers.
       # https://github.com/coreos/go-systemd/issues/351
-      NIX_CFLAGS_COMPILE = "-I${lib.getDev systemd}/include";
+      NIX_CFLAGS_COMPILE = "-I${lib.getDev systemdLibs}/include";
     };
 
   nativeBuildInputs = [
@@ -123,7 +123,7 @@ buildGoModule (finalAttrs: {
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf \
       --set-rpath "${
-        lib.makeLibraryPath [ (lib.getLib systemd) ]
+        lib.makeLibraryPath [ (lib.getLib systemdLibs) ]
       }:$(patchelf --print-rpath $out/bin/alloy)" \
       $out/bin/alloy
   '';
diff --git a/pkgs/by-name/ic/icinga2/package.nix b/pkgs/by-name/ic/icinga2/package.nix
index 89d1240705ed..812ba81ee48c 100644
--- a/pkgs/by-name/ic/icinga2/package.nix
+++ b/pkgs/by-name/ic/icinga2/package.nix
@@ -6,7 +6,7 @@
   cmake,
   flex,
   bison,
-  systemd,
+  systemdLibs,
   boost,
   libedit,
   openssl,
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     libedit
     openssl
-    systemd
+    systemdLibs
   ]
   ++ lib.optional withOtel protobuf
   ++ lib.optional withPostgresql libpq;
diff --git a/pkgs/by-name/no/node-problem-detector/package.nix b/pkgs/by-name/no/node-problem-detector/package.nix
index 90ca6a87dbfd..660d52ebf43c 100644
--- a/pkgs/by-name/no/node-problem-detector/package.nix
+++ b/pkgs/by-name/no/node-problem-detector/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  systemd,
+  systemdLibs,
 }:
 
 buildGoModule (finalAttrs: {
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
     export CGO_ENABLED=${if stdenv.hostPlatform.isLinux then "1" else "0"}
   '';
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ systemd ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
 
   tags = lib.optionals stdenv.hostPlatform.isLinux [ "journald" ];
 
diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index 23e80a74a6bb..56834705cf57 100644
--- a/pkgs/by-name/rs/rsyslog/package.nix
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -15,8 +15,8 @@
   libyaml,
   withKrb5 ? true,
   libkrb5,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   withJemalloc ? true,
   jemalloc,
   withMysql ? true,
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withHiredis hiredis
   ++ lib.optional withMaxminddb libmaxminddb
   ++ lib.optional withMysql libmysqlclient
-  ++ lib.optional withSystemd systemd;
+  ++ lib.optional withSystemd systemdLibs;
 
   configureFlags = [
     "--sysconfdir=/etc"
diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
index 3c9edf4f23ea..69219ca98c07 100644
--- a/pkgs/by-name/sy/syslogng/package.nix
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -14,7 +14,7 @@
   pkg-config,
   glib,
   hiredis,
-  systemd,
+  systemdLibs,
   perl,
   python3,
   riemann_c_client,
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     eventlog
     glib
     py
-    systemd
+    systemdLibs
     riemann_c_client
     protobufc
     libnet
diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index dcfc51edb400..3edff0c66936 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -5,7 +5,7 @@
   buildGoModule,
   libpcap,
   nixosTests,
-  systemd,
+  systemdLibs,
   config,
 }:
 
@@ -51,10 +51,10 @@ rec {
   };
   filebeat7 = beat "filebeat" {
     meta.description = "Lightweight shipper for logfiles";
-    buildInputs = [ systemd ];
+    buildInputs = [ systemdLibs ];
     tags = [ "withjournald" ];
     postFixup = ''
-      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemd) ]} "$out/bin/filebeat"
+      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemdLibs) ]} "$out/bin/filebeat"
     '';
   };
   heartbeat7 = beat "heartbeat" {
diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
index 7a605a9693f5..7c433e7fdd96 100644
--- a/pkgs/tools/misc/graylog/graylog.nix
+++ b/pkgs/tools/misc/graylog/graylog.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   openjdk11_headless,
   openjdk17_headless,
-  systemd,
+  systemdLibs,
   nixosTests,
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     "--set-default"
     "JAVA_HOME"
     "${if (lib.versionAtLeast version "5.0") then openjdk17_headless else openjdk11_headless}"
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ systemd ]}"
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ systemdLibs ]}"
   ];
 
   passthru.tests = { inherit (nixosTests) graylog; };
diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 4819d8953ad9..003aa2c5c0f4 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -7,9 +7,9 @@
   fetchFromGitHub,
   pythonPackages,
   pkg-config,
-  systemd,
+  systemdLibs,
   hostname,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   withDocker ? true,
   extraTags ? [ ],
   testers,
@@ -62,7 +62,7 @@ buildGoModule rec {
     pkg-config
     makeWrapper
   ];
-  buildInputs = [ rtloader ] ++ lib.optionals withSystemd [ systemd ];
+  buildInputs = [ rtloader ] ++ lib.optionals withSystemd [ systemdLibs ];
 
   proxyVendor = true;
 
@@ -114,7 +114,7 @@ buildGoModule rec {
       --set PYTHONPATH "$out/${python.sitePackages}"''
   + lib.optionalString withSystemd " --prefix LD_LIBRARY_PATH : ${
      lib.makeLibraryPath [
-       (lib.getLib systemd)
+       (lib.getLib systemdLibs)
        rtloader
      ]
    }";
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 892cc036ebed..5bb9578574fb 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -40,7 +40,7 @@
   sqlite,
   stdenv,
   symlinkJoin,
-  systemd,
+  systemdLibs,
   zlib,
 
   withCloudUi ? false,
@@ -127,7 +127,7 @@ stdenv.mkDerivation (
       libnetfilter_acct
     ]
     ++ lib.optionals withSsl [ openssl ]
-    ++ lib.optionals (withSystemdJournal || withSystemdUnits) [ systemd ];
+    ++ lib.optionals (withSystemdJournal || withSystemdUnits) [ systemdLibs ];
 
     patches = [
       # Allow ndsudo to use non-hardcoded `PATH`
