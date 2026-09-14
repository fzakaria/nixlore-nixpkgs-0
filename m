From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/syslog-ng: init
Date: Mon, 14 Sep 2026 03:46:16 +0000
Message-ID: <563082.patch.21b87eb5b036@nixpkgs.nixlore.dev>
In-Reply-To: <563082@nixpkgs.nixlore.dev>
References: <563082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563082/commits/21b87eb5b036662154ee0f07ba786ab2b9265bce
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/syslog-ng.nix            | 67 ++++++++++++++++++++++++++++
 pkgs/by-name/sy/syslogng/package.nix |  3 ++
 3 files changed, 71 insertions(+)
 create mode 100644 nixos/tests/syslog-ng.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f62042715f11..8a4e9ad9377d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1781,6 +1781,7 @@ in
   syncthing-relay = runTest ./syncthing/relay.nix;
   sysfs = runTest ./sysfs.nix;
   sysinit-reactivation = runTest ./sysinit-reactivation.nix;
+  syslog-ng = runTest ./syslog-ng.nix;
   system-services-compliance = recurseIntoAttrs (
     import ./system-services-compliance.nix {
       inherit
diff --git a/nixos/tests/syslog-ng.nix b/nixos/tests/syslog-ng.nix
new file mode 100644
index 000000000000..68878067138a
--- /dev/null
+++ b/nixos/tests/syslog-ng.nix
@@ -0,0 +1,67 @@
+{ lib, ... }:
+{
+  name = "syslog-ng";
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
+  containers.sender = {
+    services.syslog-ng = {
+      enable = true;
+      extraConfig = ''
+        source s_local {
+          system();
+          internal();
+        };
+        destination d_receiver {
+          network("receiver" transport("udp") port(514));
+        };
+        log {
+          source(s_local);
+          destination(d_receiver);
+        };
+      '';
+    };
+
+    systemd.services.hello-logger = {
+      environment.MESSAGE = "greetings from hello-logger";
+      serviceConfig.Type = "oneshot";
+      script = ''
+        echo "$MESSAGE"
+      '';
+    };
+  };
+
+  containers.receiver = {
+    services.syslog-ng = {
+      enable = true;
+      extraConfig = ''
+        source s_network {
+          network(transport("udp") port(514));
+        };
+        destination d_file {
+          file("/var/log/received.log");
+        };
+        log {
+          source(s_network);
+          destination(d_file);
+        };
+      '';
+    };
+
+    networking.firewall.allowedUDPPorts = [ 514 ];
+  };
+
+  testScript =
+    { containers, ... }:
+    let
+      inherit (containers.sender.systemd.services.hello-logger.environment) MESSAGE;
+    in
+    ''
+      start_all()
+
+      sender.wait_for_unit("syslog-ng.service")
+      receiver.wait_for_unit("syslog-ng.service")
+
+      sender.systemctl("start hello-logger.service")
+      receiver.wait_until_succeeds("grep -q '${MESSAGE}' /var/log/received.log")
+    '';
+}
diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
index 3c9edf4f23ea..c2a7e9e1dfc2 100644
--- a/pkgs/by-name/sy/syslogng/package.nix
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -36,6 +36,7 @@
   withGrpc ? true,
   grpc,
   protobuf,
+  nixosTests,
 }:
 let
   python-deps =
@@ -139,6 +140,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.nixos = nixosTests.syslog-ng;
+
   meta = {
     homepage = "https://www.syslog-ng.com";
     description = "Next-generation syslogd with advanced networking and filtering capabilities";
