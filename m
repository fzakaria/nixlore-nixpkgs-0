From: "Oliver Lantwin" <oliver.lantwin@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/cvmfs: init
Date: Tue, 12 May 2026 15:58:22 +0000
Message-ID: <519473.patch.de446d44df8d@nixpkgs.nixlore.dev>
In-Reply-To: <519473@nixpkgs.nixlore.dev>
References: <519473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519473/commits/de446d44df8da94e3bdec66d5f6387f809a0d07c
X-GitHub-Login: olantwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests config generation, user creation, key installation,
automount unit activation, and binary availability.
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/cvmfs.nix     | 49 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 nixos/tests/cvmfs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e49f415dc2a1..121531d2cf4f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -436,6 +436,7 @@ in
   cups-pdf = runTest ./cups-pdf.nix;
   curl-impersonate = runTest ./curl-impersonate.nix;
   custom-ca = import ./custom-ca.nix { inherit pkgs runTest; };
+  cvmfs = runTest ./cvmfs.nix;
   cyrus-imap = runTest ./cyrus-imap.nix;
   dae = runTest ./dae.nix;
   darling-dmg = runTest ./darling-dmg.nix;
diff --git a/nixos/tests/cvmfs.nix b/nixos/tests/cvmfs.nix
new file mode 100644
index 000000000000..1ab474396c21
--- /dev/null
+++ b/nixos/tests/cvmfs.nix
@@ -0,0 +1,49 @@
+{ lib, ... }:
+{
+  name = "cvmfs";
+
+  meta.maintainers = with lib.maintainers; [ olantwin ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.cvmfs = {
+        enable = true;
+        repositories = [ "sft.cern.ch" ];
+        httpProxy = "DIRECT";
+        clientProfile = "single";
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    # Service user exists
+    machine.succeed("id cvmfs")
+
+    # Config files generated correctly
+    machine.succeed("test -f /etc/cvmfs/default.conf")
+    machine.succeed("test -f /etc/cvmfs/default.local")
+    machine.succeed("grep -q sft.cern.ch /etc/cvmfs/default.local")
+    machine.succeed("grep -q DIRECT /etc/cvmfs/default.local")
+
+    # Public keys installed
+    machine.succeed("test -d /etc/cvmfs/keys/cern.ch")
+
+    # FUSE module loaded
+    machine.succeed("lsmod | grep -q fuse")
+
+    # Automount unit active
+    machine.succeed("systemctl is-active cvmfs-sft.cern.ch.automount")
+
+    # Cache directory exists with correct ownership
+    machine.succeed("stat -c '%U:%G' /var/cache/cvmfs | grep -q cvmfs:cvmfs")
+
+    # Mount helpers available
+    machine.succeed("which mount.cvmfs")
+    machine.succeed("which mount.fuse.cvmfs2")
+
+    # Binary runs
+    machine.succeed("cvmfs2 --help")
+  '';
+}
