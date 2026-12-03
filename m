From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests: added openrc
Date: Thu, 03 Dec 2026 10:34:16 +0000
Message-ID: <597017.patch.617a5ab42582@nixpkgs.nixlore.dev>
In-Reply-To: <597017@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017/commits/617a5ab4258251a8bfff508018de50e1a3618064
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/service/openrc/test.nix | 105 +++++++++++++++++++
 nixos/tests/all-tests.nix                    |   1 +
 2 files changed, 106 insertions(+)
 create mode 100644 nixos/modules/system/service/openrc/test.nix

diff --git a/nixos/modules/system/service/openrc/test.nix b/nixos/modules/system/service/openrc/test.nix
new file mode 100644
index 000000000000..9919a4bae59c
--- /dev/null
+++ b/nixos/modules/system/service/openrc/test.nix
@@ -0,0 +1,105 @@
+# Run:
+#   nix-build -A nixosTests.modularServiceOpenrc
+
+{ lib, ... }:
+{
+  name = "modular-service-openrc";
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      fooDaemon = pkgs.writeShellScript "foo-daemon" ''
+        echo started > /var/lib/foo/state
+        trap '${pkgs.coreutils}/bin/echo reloaded > /var/lib/foo/state' HUP
+        while true; do ${pkgs.coreutils}/bin/sleep 3600 & wait $! || true; done
+      '';
+    in
+    {
+      system.modularServices.systemd.enable = false;
+      system.modularServices.openrc.enable = true;
+
+      systemd.tmpfiles.rules = [
+        "d /var/lib/foo 0755 root root -"
+      ];
+
+      system.services.foo = {
+        process = {
+          argv = [ fooDaemon ];
+          reloadSignal = "HUP";
+        };
+        openrc.service = {
+          description = "Foo service";
+          directory = "/var/lib/foo";
+        };
+      };
+
+      system.services.bar = {
+        process.argv = [
+          (pkgs.writeShellScript "bar-daemon" ''
+            while true; do ${pkgs.coreutils}/bin/sleep 3600 & wait $! || true; done
+          '')
+        ];
+        openrc.service.depend = {
+          need = [ "foo" ];
+          after = [ "foo" ];
+        };
+        services.db = {
+          process.argv = [
+            (pkgs.writeShellScript "bar-db-daemon" ''
+              while true; do ${pkgs.coreutils}/bin/sleep 3600 & wait $! || true; done
+            '')
+          ];
+          openrc.service.depend = {
+            need = [ "bar" ];
+            after = [ "bar" ];
+            keyword = [ "-shutdown" ];
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("openrc-modular-services.service")
+
+    # Generated init scripts / runlevel links
+    machine.succeed("test -f /etc/init.d/foo")
+    machine.succeed("test -e /etc/runlevels/default/foo")
+    machine.succeed("test -f /etc/init.d/bar")
+    machine.succeed("test -f /etc/init.d/bar-db")
+    machine.fail("test -e /etc/systemd/system/foo.service")
+
+    # Dependency/ordering mapping rendered into depend()
+    machine.succeed("grep -F 'depend() {' /etc/init.d/bar")
+    machine.succeed("grep -F 'need foo' /etc/init.d/bar")
+    machine.succeed("grep -F 'after foo' /etc/init.d/bar")
+    machine.succeed("grep -F 'need bar' /etc/init.d/bar-db")
+    machine.succeed("grep -F 'after bar' /etc/init.d/bar-db")
+    machine.succeed("grep -F 'keyword -shutdown' /etc/init.d/bar-db")
+
+    # Limited mapping fields rendered
+    machine.succeed("grep -F 'description=' /etc/init.d/foo")
+    machine.succeed("grep -F 'Foo service' /etc/init.d/foo")
+    machine.succeed("grep -F 'directory=/var/lib/foo' /etc/init.d/foo")
+
+    # Runtime: bridge started services and rc-service can manage them
+    machine.succeed("rc-service foo status")
+    machine.succeed("rc-service bar status")
+    machine.succeed("rc-service bar-db status")
+
+    # Service actually ran
+    machine.succeed("test \"$(cat /var/lib/foo/state)\" = started")
+
+    # Reload uses mapped signal/pidfile
+    machine.succeed("rc-service foo reload")
+    machine.wait_until_succeeds("test \"$(cat /var/lib/foo/state)\" = reloaded")
+
+    # Stop/start round-trip
+    machine.succeed("rc-service foo stop")
+    machine.fail("rc-service foo status")
+    machine.succeed("rc-service foo start")
+    machine.succeed("rc-service foo status")
+  '';
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..4ea5014a0160 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1162,6 +1162,7 @@ in
   modularService = pkgsLinux.callPackage ../modules/system/service/systemd/test.nix {
     inherit evalSystem;
   };
+  modularServiceOpenrc = runTest ../modules/system/service/openrc/test.nix;
   moduleStateRevisions = pkgs.callPackage ./moduleStateRevisions.nix { };
   molly-brown = runTest ./molly-brown.nix;
   mollysocket = runTest ./mollysocket.nix;
