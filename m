From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fingerd: add NixOS integration test
Date: Fri, 01 May 2026 21:31:35 +0000
Message-ID: <515621.patch.c1e225085683@nixpkgs.nixlore.dev>
In-Reply-To: <515621@nixpkgs.nixlore.dev>
References: <515621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515621/commits/c1e2250856838a32b0708e882ab06227cf1f3e83
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Register a VM test that starts fingerd and checks that a local finger request returns the test user and public plan.

Assisted-by: Codex (gpt-6-luna)
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/fingerd.nix   | 70 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 nixos/tests/fingerd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 782908e3a6b5..8bc2f19c2125 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -647,6 +647,7 @@ in
   fider = runTest ./fider.nix;
   filebrowser = runTest ./filebrowser.nix;
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
+  fingerd = runTest ./fingerd.nix;
   firefly-iii = runTest ./firefly-iii.nix;
   firefly-iii-data-importer = runTest ./firefly-iii-data-importer.nix;
   firefox = runTest {
diff --git a/nixos/tests/fingerd.nix b/nixos/tests/fingerd.nix
new file mode 100644
index 000000000000..96a2d5aca1e0
--- /dev/null
+++ b/nixos/tests/fingerd.nix
@@ -0,0 +1,70 @@
+{ lib, ... }:
+let
+  testUser = "alice";
+  testPlan = "NixOS fingerd smoke test";
+  port = 79;
+in
+{
+  name = "fingerd";
+  meta.maintainers = with lib.maintainers; [ philocalyst ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      imports = [ ../modules/profiles/minimal.nix ];
+
+      users.users.${testUser} = {
+        isNormalUser = true;
+        createHome = true;
+        homeMode = "755";
+        description = "Alice Example";
+      };
+
+      services.fingerd = {
+        enable = true;
+        aliasFile = null;
+      };
+
+      systemd.services.fingerd-test-data = {
+        wantedBy = [ "multi-user.target" ];
+        before = [ "fingerd.service" ];
+        serviceConfig.Type = "oneshot";
+        script = ''
+          cat > /home/${testUser}/.plan <<'EOF'
+          ${testPlan}
+          EOF
+          chown ${testUser} /home/${testUser}/.plan
+          chmod 0644 /home/${testUser}/.plan
+        '';
+      };
+
+      environment.systemPackages = [
+        (pkgs.writeScriptBin "test-finger" ''
+          #!${pkgs.python3}/bin/python3
+
+          import socket
+
+          with socket.create_connection(("127.0.0.1", ${toString port}), timeout=5) as sock:
+              sock.sendall(b"${testUser}\r\n")
+              data = bytearray()
+              while True:
+                  chunk = sock.recv(4096)
+                  if not chunk:
+                      break
+                  data.extend(chunk)
+
+          print(data.decode("utf-8", errors="replace"))
+        '')
+      ];
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("fingerd.service")
+    machine.wait_for_open_port(${toString port})
+
+    machine.succeed("test-finger | grep -F '${testUser}'")
+    machine.succeed("test-finger | grep -F '${testPlan}'")
+  '';
+}
