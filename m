From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Containerd: basis tests and test for absolute symlinks in rootfs user lookup for /etc/passwd patch https://github.com/containerd/containerd/pull/12732
Date: Thu, 22 Jan 2026 16:56:28 +0000
Message-ID: <482748.patch.6e1b850224b5@nixpkgs.nixlore.dev>
In-Reply-To: <482748@nixpkgs.nixlore.dev>
References: <482748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482748/commits/6e1b850224b52dfee912a25526d8e6e4039ac26f
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix  |  1 +
 nixos/tests/containerd.nix | 80 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 nixos/tests/containerd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ef52e8d0c3e9..587e4ece6ff6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -393,6 +393,7 @@ in
   console-xkb-and-i18n = runTest ./console-xkb-and-i18n.nix;
   consul = runTest ./consul.nix;
   consul-template = runTest ./consul-template.nix;
+  containerd = runTest ./containerd.nix;
   containers-bridge = runTest ./containers-bridge.nix;
   containers-custom-pkgs = runTest ./containers-custom-pkgs.nix;
   containers-ephemeral = runTest ./containers-ephemeral.nix;
diff --git a/nixos/tests/containerd.nix b/nixos/tests/containerd.nix
new file mode 100644
index 000000000000..b8abd067d5ce
--- /dev/null
+++ b/nixos/tests/containerd.nix
@@ -0,0 +1,80 @@
+{ lib, pkgs, ... }:
+
+let
+  # Create passwd file
+  etcFiles = pkgs.runCommand "containerd-symlink-passwd" { } ''
+        mkdir -p $out/etc
+        cat > $out/etc/passwd <<'EOF'
+    root:x:0:0:root:/root:/bin/sh
+    testuser:x:1000:0:test user:/home/testuser:/bin/sh
+    EOF
+  '';
+
+  passwdSymlinkImage = pkgs.dockerTools.buildLayeredImage {
+    name = "nixos-symlink-passwd-test";
+    tag = "latest";
+
+    contents = [
+      pkgs.busybox
+      etcFiles
+    ];
+
+    extraCommands = ''
+      mkdir -p etc home/testuser
+      rm -f etc/passwd
+      ln -sf ${etcFiles}/etc/passwd etc/passwd
+      test -L etc/passwd
+    '';
+
+    config = {
+      # Forces containerd to read /etc/passwd in the rootfs
+      User = "testuser";
+      Cmd = [
+        "/bin/sh"
+        "-lc"
+        "id -u; echo OK"
+      ];
+    };
+  };
+in
+{
+  name = "containerd";
+  meta.maintainers = with lib.maintainers; [ eskytthe ];
+
+  nodes = {
+    machine =
+      { ... }:
+      {
+        virtualisation.containerd.enable = true;
+        environment.systemPackages = [
+          pkgs.containerd
+          pkgs.gnugrep
+          pkgs.coreutils
+        ];
+      };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("containerd.service")
+    machine.wait_until_succeeds("${pkgs.containerd}/bin/ctr version")
+
+    machine.succeed("${pkgs.containerd}/bin/ctr images import --no-unpack ${passwdSymlinkImage}")
+    machine.succeed("${pkgs.containerd}/bin/ctr images ls")
+
+    ref = machine.succeed("${pkgs.containerd}/bin/ctr images ls -q | ${pkgs.gnugrep}/bin/grep -E '(^|/)nixos-symlink-passwd-test(:|@)' | head -n 1").strip()
+    print("Imported image ref: " + ref)
+    assert ref != ""
+
+    # Runtime test of fix(oci): handle absolute symlinks in rootfs user lookup for /etc/passwd
+    # https://github.com/containerd/containerd/pull/12732
+    # TODO: Still issue for /etc/group:
+    # https://github.com/containerd/containerd/issues/12683#issuecomment-3773170623
+    out = machine.succeed("${pkgs.containerd}/bin/ctr run --rm --net-host --snapshotter native " + ref + " container1")
+    print("ctr run output:\\n" + out)
+    # User id and return string from Cmd in image
+    assert "1000" in out
+    assert "OK" in out
+  '';
+}
