From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "treewide: build journal readers against systemdLibs with compression"
Date: Thu, 08 Oct 2026 12:33:13 +0000
Message-ID: <571705.patch.77892d967fde@nixpkgs.nixlore.dev>
In-Reply-To: <571705@nixpkgs.nixlore.dev>
References: <571705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571705/commits/77892d967fdebc4796bffd4ef73a8335c466ab21
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit bb78d36b795063426d18eebb1289360e2ba62be4.

It was a temporary fix on master while waiting for e1435844ada43e9634d8491f6e1501820620aeac.
---
 pkgs/by-name/fl/fluent-bit/package.nix            | 6 +-----
 pkgs/by-name/gr/grafana-alloy/package.nix         | 6 ++----
 pkgs/by-name/no/node-problem-detector/package.nix | 6 +-----
 pkgs/by-name/rs/rsyslog/package.nix               | 6 +-----
 pkgs/by-name/sy/syslogng/package.nix              | 4 +---
 pkgs/misc/logging/beats/7.x.nix                   | 7 ++-----
 pkgs/tools/networking/dd-agent/datadog-agent.nix  | 6 ++----
 7 files changed, 10 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
index 8b008a32845a..941936e653e0 100644
--- a/pkgs/by-name/fl/fluent-bit/package.nix
+++ b/pkgs/by-name/fl/fluent-bit/package.nix
@@ -27,10 +27,6 @@
   zstd,
 }:
 
-let
-  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
-  systemdLibs' = systemdLibs.override { withCompression = true; };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluent-bit";
   version = "5.1.0";
@@ -82,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # libbpf doesn't build for Darwin yet.
     libbpf
-    systemdLibs'
+    systemdLibs
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index ce2480005dc2..734317fcbab8 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -16,8 +16,6 @@
 
 let
   beylaVersion = "v3.9.8";
-  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
-  systemdLibs' = systemdLibs.override { withCompression = true; };
 in
 
 buildGoModule (finalAttrs: {
@@ -98,7 +96,7 @@ buildGoModule (finalAttrs: {
     // lib.optionalAttrs (stdenv.hostPlatform.isLinux) {
       # Uses go-systemd, which uses libsystemd headers.
       # https://github.com/coreos/go-systemd/issues/351
-      NIX_CFLAGS_COMPILE = "-I${lib.getDev systemdLibs'}/include";
+      NIX_CFLAGS_COMPILE = "-I${lib.getDev systemdLibs}/include";
     };
 
   nativeBuildInputs = [
@@ -125,7 +123,7 @@ buildGoModule (finalAttrs: {
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf \
       --set-rpath "${
-        lib.makeLibraryPath [ (lib.getLib systemdLibs') ]
+        lib.makeLibraryPath [ (lib.getLib systemdLibs) ]
       }:$(patchelf --print-rpath $out/bin/alloy)" \
       $out/bin/alloy
   '';
diff --git a/pkgs/by-name/no/node-problem-detector/package.nix b/pkgs/by-name/no/node-problem-detector/package.nix
index b799914ba6cf..660d52ebf43c 100644
--- a/pkgs/by-name/no/node-problem-detector/package.nix
+++ b/pkgs/by-name/no/node-problem-detector/package.nix
@@ -6,10 +6,6 @@
   systemdLibs,
 }:
 
-let
-  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
-  systemdLibs' = systemdLibs.override { withCompression = true; };
-in
 buildGoModule (finalAttrs: {
   pname = "node-problem-detector";
   version = "1.36.0";
@@ -38,7 +34,7 @@ buildGoModule (finalAttrs: {
     export CGO_ENABLED=${if stdenv.hostPlatform.isLinux then "1" else "0"}
   '';
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs' ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
 
   tags = lib.optionals stdenv.hostPlatform.isLinux [ "journald" ];
 
diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index c9aaa14c012e..56834705cf57 100644
--- a/pkgs/by-name/rs/rsyslog/package.nix
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -64,10 +64,6 @@
   nixosTests,
 }:
 
-let
-  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
-  systemdLibs' = systemdLibs.override { withCompression = true; };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsyslog";
   version = "8.2608.0";
@@ -123,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withHiredis hiredis
   ++ lib.optional withMaxminddb libmaxminddb
   ++ lib.optional withMysql libmysqlclient
-  ++ lib.optional withSystemd systemdLibs';
+  ++ lib.optional withSystemd systemdLibs;
 
   configureFlags = [
     "--sysconfdir=/etc"
diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
index d5701f672e75..69219ca98c07 100644
--- a/pkgs/by-name/sy/syslogng/package.nix
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -62,8 +62,6 @@ let
       ply
     ];
   py = python3.withPackages python-deps;
-  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
-  systemdLibs' = systemdLibs.override { withCompression = true; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "syslog-ng";
@@ -96,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     eventlog
     glib
     py
-    systemdLibs'
+    systemdLibs
     riemann_c_client
     protobufc
     libnet
diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index d326c60d196b..3edff0c66936 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -10,9 +10,6 @@
 }:
 
 let
-  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
-  systemdLibs' = systemdLibs.override { withCompression = true; };
-
   beat =
     package: extraArgs:
     buildGoModule (
@@ -54,10 +51,10 @@ rec {
   };
   filebeat7 = beat "filebeat" {
     meta.description = "Lightweight shipper for logfiles";
-    buildInputs = [ systemdLibs' ];
+    buildInputs = [ systemdLibs ];
     tags = [ "withjournald" ];
     postFixup = ''
-      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemdLibs') ]} "$out/bin/filebeat"
+      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemdLibs) ]} "$out/bin/filebeat"
     '';
   };
   heartbeat7 = beat "heartbeat" {
diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 71876b0ea008..003aa2c5c0f4 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -24,8 +24,6 @@ let
   repo = "datadog-agent";
   goPackagePath = "github.com/${owner}/${repo}";
   version = "7.75.0";
-  # TODO: remove when https://github.com/NixOS/nixpkgs/pull/571072 hits master
-  systemdLibs' = systemdLibs.override { withCompression = true; };
 
   src = fetchFromGitHub {
     inherit owner repo;
@@ -64,7 +62,7 @@ buildGoModule rec {
     pkg-config
     makeWrapper
   ];
-  buildInputs = [ rtloader ] ++ lib.optionals withSystemd [ systemdLibs' ];
+  buildInputs = [ rtloader ] ++ lib.optionals withSystemd [ systemdLibs ];
 
   proxyVendor = true;
 
@@ -116,7 +114,7 @@ buildGoModule rec {
       --set PYTHONPATH "$out/${python.sitePackages}"''
   + lib.optionalString withSystemd " --prefix LD_LIBRARY_PATH : ${
      lib.makeLibraryPath [
-       (lib.getLib systemdLibs')
+       (lib.getLib systemdLibs)
        rtloader
      ]
    }";
