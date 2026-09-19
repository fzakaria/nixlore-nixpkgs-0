From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] typedb, typedb-console, nixos/typedb: address review findings
Date: Sat, 19 Sep 2026 23:13:22 +0000
Message-ID: <565068.patch.ed169b042104@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/ed169b042104b0b2a4413e58abd1b8880131bde8
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable structured attributes, register the NixOS test, quote TypeQL safely, derive firewall ports from typed host/port options, and escape systemd arguments.
---
 nixos/modules/services/databases/typedb.nix | 62 ++++++++++++++-------
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/typedb.nix                      | 32 ++++++-----
 pkgs/by-name/ty/typedb-console/package.nix  |  1 +
 pkgs/by-name/ty/typedb/package.nix          |  9 +--
 5 files changed, 67 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/databases/typedb.nix b/nixos/modules/services/databases/typedb.nix
index 74dff92059ba..60d29c3fa232 100644
--- a/nixos/modules/services/databases/typedb.nix
+++ b/nixos/modules/services/databases/typedb.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
@@ -14,24 +15,44 @@ in
 
       package = lib.mkPackageOption pkgs "typedb" { };
 
-      listenAddress = lib.mkOption {
+      listenHost = lib.mkOption {
         type = lib.types.str;
-        default = "127.0.0.1:1729";
-        example = "127.0.0.1:1729";
+        default = "127.0.0.1";
+        example = "127.0.0.1";
         description = ''
-          Address (host:port) the TypeDB driver protocol listens on.
-          Loopback by default; set a LAN address together with
-          {option}`openFirewall` only on trusted networks (TypeDB has no
-          read-only role; any credential holder can write).
+          Host the TypeDB driver protocol listens on. Loopback by default;
+          set a LAN address together with {option}`openFirewall` only on
+          trusted networks (TypeDB has no read-only role; any credential
+          holder can write).
         '';
       };
 
-      httpListenAddress = lib.mkOption {
+      listenPort = lib.mkOption {
+        type = lib.types.port;
+        default = 1729;
+        example = 1729;
+        description = ''
+          Port the TypeDB driver protocol listens on. Opened in the firewall
+          when {option}`openFirewall` is enabled.
+        '';
+      };
+
+      httpListenHost = lib.mkOption {
         type = lib.types.str;
-        default = "127.0.0.1:8000";
-        example = "127.0.0.1:8000";
+        default = "127.0.0.1";
+        example = "127.0.0.1";
+        description = ''
+          Host the TypeDB HTTP endpoint listens on.
+        '';
+      };
+
+      httpListenPort = lib.mkOption {
+        type = lib.types.port;
+        default = 8000;
+        example = 8000;
         description = ''
-          Address (host:port) the TypeDB HTTP endpoint listens on.
+          Port the TypeDB HTTP endpoint listens on. Opened in the firewall
+          when {option}`openFirewall` is enabled.
         '';
       };
 
@@ -39,8 +60,9 @@ in
         type = lib.types.bool;
         default = false;
         description = ''
-          Open the firewall for the driver and HTTP ports. Off by default;
-          the service binds loopback unless the addresses above say otherwise.
+          Open the firewall for the configured driver and HTTP ports. Off by
+          default; the service binds loopback unless the host options above
+          say otherwise.
         '';
       };
 
@@ -79,6 +101,8 @@ in
 
   config =
     let
+      listenAddress = "${cfg.listenHost}:${toString cfg.listenPort}";
+      httpListenAddress = "${cfg.httpListenHost}:${toString cfg.httpListenPort}";
       # The server mandates a config file (it resolves a bare `config.yml`
       # against the executable directory, never CWD defaults), so the
       # module renders one. This mirrors upstream `server/config.yml`
@@ -87,11 +111,11 @@ in
       # remain available via extraFlags and override file values.
       configFile = pkgs.writeText "typedb-config.yml" ''
         server:
-          listen-address: "${cfg.listenAddress}"
+          listen-address: "${listenAddress}"
           advertise-address:
           http:
             enabled: true
-            listen-address: "${cfg.httpListenAddress}"
+            listen-address: "${httpListenAddress}"
             advertise-address:
           admin:
             enabled: false
@@ -132,9 +156,9 @@ in
       environment.systemPackages = [ cfg.package ];
 
       networking.firewall = lib.mkIf cfg.openFirewall {
-        allowedTCPPorts = [
-          1729
-          8000
+        allowedTCPPorts = lib.unique [
+          cfg.listenPort
+          cfg.httpListenPort
         ];
       };
 
@@ -144,7 +168,7 @@ in
         after = [ "network.target" ];
 
         serviceConfig = {
-          ExecStart = lib.concatStringsSep " " (
+          ExecStart = utils.escapeSystemdExecArgs (
             [
               "${cfg.package}/bin/typedb-server"
               "--config=${configFile}"
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0415a43bcdfa..d65d08598126 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1531,6 +1531,7 @@ in
   tuptime = runTest ./tuptime.nix;
   turbovnc-headless-server = runTest ./turbovnc-headless-server.nix;
   turn-rs = runTest ./turn-rs.nix;
+  typedb = runTest ./typedb.nix;
   tusd = runTest ./tusd/default.nix;
   tuxguitar = runTest ./tuxguitar.nix;
   twingate = runTest ./twingate.nix;
diff --git a/nixos/tests/typedb.nix b/nixos/tests/typedb.nix
index dd02129f9b1f..ba80587ece40 100644
--- a/nixos/tests/typedb.nix
+++ b/nixos/tests/typedb.nix
@@ -23,32 +23,34 @@
 
     console = "typedb-console --address 127.0.0.1:1729 --tls-disabled --username admin --password password"
 
-    # Schema + write + read through the Console client.
-    server.succeed(
+    # Schema + write + read through the Console client. TypeQL variables
+    # stay inside single quotes so the guest shell passes `$p` and `$n`
+    # through unchanged.
+    out = server.succeed(
         f"{console}"
-        ' --command "database create testdb"'
-        ' --command "transaction testdb schema"'
-        ' --command "define entity person, owns name; attribute name, value string;"'
-        ' --command "commit"'
-        ' --command "transaction testdb write"'
+        " --command 'database create testdb'"
+        " --command 'transaction testdb schema'"
+        " --command 'define entity person, owns name; attribute name, value string;'"
+        " --command 'commit'"
+        " --command 'transaction testdb write'"
         " --command 'insert $p isa person, has name \"ada\";'"
-        ' --command "commit"'
-        ' --command "transaction testdb read"'
-        ' --command "match $p isa person, has name $n; select $n;"'
-        " | grep -q ada"
+        " --command 'commit'"
+        " --command 'transaction testdb read'"
+        " --command 'match $p isa person, has name $n; select $n;'"
     )
+    assert "ada" in out, f"console query output should contain the inserted name: {out}"
 
     # Restart persistence: reboot, same query still answers.
     server.shutdown()
     server.start()
     server.wait_for_unit("typedb.service")
     server.wait_for_open_port(1729)
-    server.succeed(
+    out = server.succeed(
         f"{console}"
-        ' --command "transaction testdb read"'
-        ' --command "match $p isa person, has name $n; select $n;"'
-        " | grep -q ada"
+        " --command 'transaction testdb read'"
+        " --command 'match $p isa person, has name $n; select $n;'"
     )
+    assert "ada" in out, f"post-reboot query should still contain the inserted name: {out}"
   '';
 
   meta.maintainers = with lib.maintainers; [ caniko ];
diff --git a/pkgs/by-name/ty/typedb-console/package.nix b/pkgs/by-name/ty/typedb-console/package.nix
index 55e0f02f9912..328447e77070 100644
--- a/pkgs/by-name/ty/typedb-console/package.nix
+++ b/pkgs/by-name/ty/typedb-console/package.nix
@@ -15,6 +15,7 @@ let
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
   pname = "typedb-console";
   version = "3.13.0";
 
diff --git a/pkgs/by-name/ty/typedb/package.nix b/pkgs/by-name/ty/typedb/package.nix
index 3067aeda096e..e5248e777a27 100644
--- a/pkgs/by-name/ty/typedb/package.nix
+++ b/pkgs/by-name/ty/typedb/package.nix
@@ -23,6 +23,7 @@ let
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
   pname = "typedb";
   version = "3.13.0";
 
@@ -34,10 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   # importCargoLock (real `cargo vendor` with full git trees) rather than
-  # fetchCargoVendor: the vendored git checkouts keep sibling directories
-  # (typedb-protocol's build script compiles ../../proto/*.proto), which
-  # subtree-copy vendoring drops. Git revisions pinned with fixed-output
-  # hashes; recompute after any lock change touching them.
+  # fetchCargoVendor: the locally patched protocol tree is available while
+  # the lock and vendor outputs are processed offline. Git revisions are
+  # pinned with fixed-output hashes; recompute after any lock change
+  # touching them.
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
