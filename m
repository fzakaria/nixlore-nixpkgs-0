From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gocryptfs: init
Date: Mon, 01 Jun 2026 17:01:41 +0000
Message-ID: <526791.patch.27c905ab1a41@nixpkgs.nixlore.dev>
In-Reply-To: <526791@nixpkgs.nixlore.dev>
References: <526791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526791/commits/27c905ab1a41116277b1ddf3e75d6642b97b36c8
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/gocryptfs.nix | 57 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 nixos/tests/gocryptfs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f76f15b9eb41..ee33521ff66b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -673,6 +673,7 @@ in
   gobgpd = runTest ./gobgpd.nix;
   gocd-agent = runTest ./gocd-agent.nix;
   gocd-server = runTest ./gocd-server.nix;
+  gocryptfs = runTest ./gocryptfs.nix;
   gokapi = runTest ./gokapi.nix;
   gollum = runTest ./gollum.nix;
   gonic = runTest ./gonic.nix;
diff --git a/nixos/tests/gocryptfs.nix b/nixos/tests/gocryptfs.nix
new file mode 100644
index 000000000000..7474bdd56f23
--- /dev/null
+++ b/nixos/tests/gocryptfs.nix
@@ -0,0 +1,57 @@
+{
+  name = "gocryptfs";
+  meta = {
+    maintainers = [ ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+
+      environment.systemPackages = [
+        pkgs.gocryptfs
+        pkgs.openssl
+      ];
+
+      specialisation.fstab-test.configuration = {
+        fileSystems."/plain" = {
+          device = "/encrypted";
+          fsType = "fuse.gocryptfs";
+          options = [
+            "nofail"
+            "allow_other"
+            "passfile=/tmp/password.txt"
+          ];
+        };
+      };
+    };
+
+  testScript = ''
+
+    # Generate a password
+    machine.execute("openssl rand -base64 32 > /tmp/password.txt")
+
+    # Initialize an encrypted vault
+    machine.execute("mkdir -p /encrypted /plain")
+    machine.execute("gocryptfs -init /encrypted  -passfile /password.txt -quiet")
+
+    # Open and mount vault
+    machine.execute("gocryptfs /encrypted /plain  -passfile /tmp/password.txt -quiet")
+
+    machine.execute("echo test > /plain/data.txt")
+    machine.execute("echo test > /tmp/data.txt")
+
+    # Unmount
+    machine.execute("fusermount -u /plain")
+
+    # Switch to the specialisation
+    machine.succeed("/run/current-system/specialisation/fstab-test/bin/switch-to-configuration test")
+
+    # Wait for mount
+    machine.wait_for_unit("local-fs.target")
+
+    # Check data
+    machine.succeed("diff /plain/data.txt /tmp/data.txt")
+
+  '';
+}
