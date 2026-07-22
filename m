From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/netatalk: test an AFP mount round-trip with netatalk-client
Date: Wed, 22 Jul 2026 14:53:25 +0000
Message-ID: <544588.patch.2f4d9bab5b1a@nixpkgs.nixlore.dev>
In-Reply-To: <544588@nixpkgs.nixlore.dev>
References: <544588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544588/commits/2f4d9bab5b1aac72acea82cd1c0b9b494ecfe0c1
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/netatalk.nix  | 87 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 nixos/tests/netatalk.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b76170e0e6e9..d4a17b2fd9fb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1241,6 +1241,7 @@ in
   nebula.connectivity = runTest ./nebula/connectivity.nix;
   nebula.reload = runTest ./nebula/reload.nix;
   neo4j = runTest ./neo4j.nix;
+  netatalk = runTest ./netatalk.nix;
   netbird = runTest ./netbird.nix;
   netbird-relay = runTest ./netbird-relay.nix;
   netbox = runTest ./web-apps/netbox/default.nix;
diff --git a/nixos/tests/netatalk.nix b/nixos/tests/netatalk.nix
new file mode 100644
index 000000000000..6a0651d41c4b
--- /dev/null
+++ b/nixos/tests/netatalk.nix
@@ -0,0 +1,87 @@
+{ lib, ... }:
+{
+  name = "netatalk";
+
+  meta.maintainers = with lib.maintainers; [ nulleric ];
+
+  nodes = {
+    server =
+      { ... }:
+      {
+        services.netatalk = {
+          enable = true;
+          settings = {
+            Global = {
+              # uams_dhx2.so is a symlink to the PAM-backed UAM, so the
+              # system password of the user below is what authenticates.
+              "uam list" = "uams_dhx2.so";
+            };
+            share = {
+              path = "/srv/afp";
+              "valid users" = "alice";
+            };
+          };
+        };
+
+        networking.firewall.allowedTCPPorts = [ 548 ];
+
+        users.users.alice = {
+          isNormalUser = true;
+          password = "alice";
+        };
+
+        systemd.tmpfiles.rules = [ "d /srv/afp 0700 alice users -" ];
+      };
+
+    client =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [ pkgs.netatalk-client ];
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("netatalk.service")
+    server.wait_for_open_port(548)
+    client.wait_for_unit("multi-user.target")
+
+    with subtest("server answers an unauthenticated status request"):
+        status = client.succeed("afpgetstatus server")
+        assert "AFP" in status, f"no AFP version in status reply: {status}"
+
+    with subtest("client mounts the volume over AFP"):
+        # The manager daemon is what forks a per-mount daemon for each mount
+        # request; a plain afpfsd would answer status but not mount. Its
+        # output goes to the journal because the forked child holds stdout
+        # open, which would otherwise block succeed() forever.
+        client.succeed("afpfsd --manager --logmethod syslog >/dev/null 2>&1")
+        client.wait_until_succeeds("afpc fs status")
+        client.succeed("mkdir -p /mnt/afp")
+        client.succeed("afpc fs mount -u alice -p alice server:share /mnt/afp")
+        client.wait_until_succeeds("afpc fs status /mnt/afp")
+
+    with subtest("a file written on the client lands on the server"):
+        client.succeed("echo from-client > /mnt/afp/client.txt")
+        server.wait_until_succeeds("test -f /srv/afp/client.txt")
+        server.succeed("grep -q from-client /srv/afp/client.txt")
+        # The AFP login maps onto the Unix user, so ownership must follow.
+        server.succeed("test \"$(stat -c %U /srv/afp/client.txt)\" = alice")
+
+    with subtest("a file written on the server is visible on the client"):
+        server.succeed("echo from-server > /srv/afp/server.txt")
+        server.succeed("chown alice:users /srv/afp/server.txt")
+        client.wait_until_succeeds("grep -q from-server /mnt/afp/server.txt")
+
+    with subtest("the volume got a CNID catalog"):
+        # Kept backend-agnostic on purpose: dbd writes a directory here and
+        # sqlite (the default from 4.6.0) writes share.sqlite.
+        server.succeed("ls /var/lib/netatalk/CNID | grep -q share")
+
+    with subtest("the client unmounts cleanly"):
+        client.succeed("afpc fs unmount /mnt/afp")
+        client.fail("mountpoint -q /mnt/afp")
+        client.succeed("afpc fs exit")
+  '';
+}
