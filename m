From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: build journal readers against systemdLibs with compression
Date: Tue, 06 Oct 2026 22:26:46 +0000
Message-ID: <571091.patch.bb78d36b7950@nixpkgs.nixlore.dev>
In-Reply-To: <571091@nixpkgs.nixlore.dev>
References: <571091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571091/commits/bb78d36b795063426d18eebb1289360e2ba62be4
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise libsystemd silently skips compressed journald files, so after
#569813 these packages no longer read any journal entries. Override
locally until #571072 hits master.
---
 pkgs/by-name/fl/fluent-bit/package.nix            | 6 +++++-
 pkgs/by-name/gr/grafana-alloy/package.nix         | 6 ++++--
 pkgs/by-name/no/node-problem-detector/package.nix | 6 +++++-
 pkgs/by-name/rs/rsyslog/package.nix               | 6 +++++-
 pkgs/by-name/sy/syslogng/package.nix              | 4 +++-
 pkgs/misc/logging/beats/7.x.nix                   | 7 +++++--
 pkgs/tools/networking/dd-agent/datadog-agent.nix  | 6 ++++--
 7 files changed, 31 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
index 941936e653e0..8b008a32845a 100644
--- a/pkgs/by-name/fl/fluent-bit/package.nix
+++ b/pkgs/by-name/fl/fluent-bit/package.nix
@@ -27,6 +27,10 @@
   zstd,
 }:
 
+let
+  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
+  systemdLibs' = systemdLibs.override { withCompression = true; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluent-bit";
   version = "5.1.0";
@@ -78,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # libbpf doesn't build for Darwin yet.
     libbpf
-    systemdLibs
+    systemdLibs'
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 734317fcbab8..ce2480005dc2 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -16,6 +16,8 @@
 
 let
   beylaVersion = "v3.9.8";
+  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
+  systemdLibs' = systemdLibs.override { withCompression = true; };
 in
 
 buildGoModule (finalAttrs: {
@@ -96,7 +98,7 @@ buildGoModule (finalAttrs: {
     // lib.optionalAttrs (stdenv.hostPlatform.isLinux) {
       # Uses go-systemd, which uses libsystemd headers.
       # https://github.com/coreos/go-systemd/issues/351
-      NIX_CFLAGS_COMPILE = "-I${lib.getDev systemdLibs}/include";
+      NIX_CFLAGS_COMPILE = "-I${lib.getDev systemdLibs'}/include";
     };
 
   nativeBuildInputs = [
@@ -123,7 +125,7 @@ buildGoModule (finalAttrs: {
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf \
       --set-rpath "${
-        lib.makeLibraryPath [ (lib.getLib systemdLibs) ]
+        lib.makeLibraryPath [ (lib.getLib systemdLibs') ]
       }:$(patchelf --print-rpath $out/bin/alloy)" \
       $out/bin/alloy
   '';
diff --git a/pkgs/by-name/no/node-problem-detector/package.nix b/pkgs/by-name/no/node-problem-detector/package.nix
index 660d52ebf43c..b799914ba6cf 100644
--- a/pkgs/by-name/no/node-problem-detector/package.nix
+++ b/pkgs/by-name/no/node-problem-detector/package.nix
@@ -6,6 +6,10 @@
   systemdLibs,
 }:
 
+let
+  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
+  systemdLibs' = systemdLibs.override { withCompression = true; };
+in
 buildGoModule (finalAttrs: {
   pname = "node-problem-detector";
   version = "1.36.0";
@@ -34,7 +38,7 @@ buildGoModule (finalAttrs: {
     export CGO_ENABLED=${if stdenv.hostPlatform.isLinux then "1" else "0"}
   '';
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs' ];
 
   tags = lib.optionals stdenv.hostPlatform.isLinux [ "journald" ];
 
diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index 56834705cf57..c9aaa14c012e 100644
--- a/pkgs/by-name/rs/rsyslog/package.nix
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -64,6 +64,10 @@
   nixosTests,
 }:
 
+let
+  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
+  systemdLibs' = systemdLibs.override { withCompression = true; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsyslog";
   version = "8.2608.0";
@@ -119,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withHiredis hiredis
   ++ lib.optional withMaxminddb libmaxminddb
   ++ lib.optional withMysql libmysqlclient
-  ++ lib.optional withSystemd systemdLibs;
+  ++ lib.optional withSystemd systemdLibs';
 
   configureFlags = [
     "--sysconfdir=/etc"
diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
index 69219ca98c07..d5701f672e75 100644
--- a/pkgs/by-name/sy/syslogng/package.nix
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -62,6 +62,8 @@ let
       ply
     ];
   py = python3.withPackages python-deps;
+  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
+  systemdLibs' = systemdLibs.override { withCompression = true; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "syslog-ng";
@@ -94,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     eventlog
     glib
     py
-    systemdLibs
+    systemdLibs'
     riemann_c_client
     protobufc
     libnet
diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index 3edff0c66936..d326c60d196b 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -10,6 +10,9 @@
 }:
 
 let
+  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
+  systemdLibs' = systemdLibs.override { withCompression = true; };
+
   beat =
     package: extraArgs:
     buildGoModule (
@@ -51,10 +54,10 @@ rec {
   };
   filebeat7 = beat "filebeat" {
     meta.description = "Lightweight shipper for logfiles";
-    buildInputs = [ systemdLibs ];
+    buildInputs = [ systemdLibs' ];
     tags = [ "withjournald" ];
     postFixup = ''
-      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemdLibs) ]} "$out/bin/filebeat"
+      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemdLibs') ]} "$out/bin/filebeat"
     '';
   };
   heartbeat7 = beat "heartbeat" {
diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 003aa2c5c0f4..71876b0ea008 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -24,6 +24,8 @@ let
   repo = "datadog-agent";
   goPackagePath = "github.com/${owner}/${repo}";
   version = "7.75.0";
+  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
+  systemdLibs' = systemdLibs.override { withCompression = true; };
 
   src = fetchFromGitHub {
     inherit owner repo;
@@ -62,7 +64,7 @@ buildGoModule rec {
     pkg-config
     makeWrapper
   ];
-  buildInputs = [ rtloader ] ++ lib.optionals withSystemd [ systemdLibs ];
+  buildInputs = [ rtloader ] ++ lib.optionals withSystemd [ systemdLibs' ];
 
   proxyVendor = true;
 
@@ -114,7 +116,7 @@ buildGoModule rec {
       --set PYTHONPATH "$out/${python.sitePackages}"''
   + lib.optionalString withSystemd " --prefix LD_LIBRARY_PATH : ${
      lib.makeLibraryPath [
-       (lib.getLib systemdLibs)
+       (lib.getLib systemdLibs')
        rtloader
      ]
    }";
