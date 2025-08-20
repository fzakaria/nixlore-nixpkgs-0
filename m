From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/profiles: add bashless profile
Date: Wed, 20 Aug 2025 23:09:01 +0000
Message-ID: <435428.patch.0e0be1398ad9@nixpkgs.nixlore.dev>
In-Reply-To: <435428@nixpkgs.nixlore.dev>
References: <435428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435428/commits/0e0be1398ad9889dbae82866060614bf540510b9
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/bashless.nix         |  46 +++++++++
 nixos/tests/activation/bashless-closure.nix |  78 ++++++++++++++
 nixos/tests/activation/bashless-image.nix   | 109 ++++++++++++++++++++
 nixos/tests/activation/bashless.nix         |  50 +++++++++
 nixos/tests/all-tests.nix                   |   3 +
 5 files changed, 286 insertions(+)
 create mode 100644 nixos/modules/profiles/bashless.nix
 create mode 100644 nixos/tests/activation/bashless-closure.nix
 create mode 100644 nixos/tests/activation/bashless-image.nix
 create mode 100644 nixos/tests/activation/bashless.nix

diff --git a/nixos/modules/profiles/bashless.nix b/nixos/modules/profiles/bashless.nix
new file mode 100644
index 000000000000..b6764a92f4f8
--- /dev/null
+++ b/nixos/modules/profiles/bashless.nix
@@ -0,0 +1,46 @@
+{ lib, ... }:
+
+{
+
+  # Bashless builds on perlless
+  imports = [ ./perlless.nix ];
+
+  # Remove bash from activation
+  system.nixos-init.enable = lib.mkDefault true;
+  system.activatable = lib.mkDefault false;
+  environment.shell.enable = lib.mkDefault false;
+  programs.bash.enable = lib.mkDefault false;
+
+  # Random bash remnants
+  environment.corePackages = lib.mkForce [ ];
+  # Contains bash completions
+  nix.enable = lib.mkDefault false;
+  # The fuse{,3} package contains a runtime dependency on bash.
+  programs.fuse.enable = lib.mkDefault false;
+  documentation.man.man-db.enable = lib.mkDefault false;
+  # autovt depends on bash
+  console.enable = lib.mkDefault false;
+  # dhcpcd and openresolv depend on bash
+  networking.useNetworkd = lib.mkDefault true;
+  # bcache tools depend on bash.
+  boot.bcache.enable = lib.mkDefault false;
+  # iptables depends on bash and nixos-firewall-tool is a bash script
+  networking.firewall.enable = lib.mkDefault false;
+  # the wrapper script is in bash
+  security.enableWrappers = lib.mkDefault false;
+  # kexec script is written in bash
+  boot.kexec.enable = lib.mkDefault false;
+  # Relies on bash scripts
+  powerManagement.enable = lib.mkDefault false;
+  # Has some bash inside
+  systemd.shutdownRamfs.enable = lib.mkDefault false;
+  # Relies on the gzip command which depends on bash
+  services.logrotate.enable = lib.mkDefault false;
+  # Service relies on bash scripts
+  services.timesyncd.enable = lib.mkDefault false;
+
+  # Check that the system does not contain a Nix store path that contains the
+  # string "bash".
+  system.forbiddenDependenciesRegexes = [ "bash" ];
+
+}
diff --git a/nixos/tests/activation/bashless-closure.nix b/nixos/tests/activation/bashless-closure.nix
new file mode 100644
index 000000000000..660090dd30c3
--- /dev/null
+++ b/nixos/tests/activation/bashless-closure.nix
@@ -0,0 +1,78 @@
+{
+  nixos,
+  stdenvNoCC,
+  jq,
+  zstd,
+  cpio,
+}:
+
+let
+  machine = nixos (
+    { lib, modulesPath, ... }:
+    {
+      imports = [ "${modulesPath}/profiles/bashless.nix" ];
+
+      fileSystems."/" = {
+        device = "/dev/disk/by-partlabel/root";
+        fsType = "ext4";
+      };
+
+      system.stateVersion = lib.trivial.release;
+    }
+  );
+in
+{
+  # Keep this around for easier debugging, e.g. with nix why-depends.
+  inherit (machine) toplevel;
+
+  machine = stdenvNoCC.mkDerivation {
+    name = "bashless-closure-machine";
+
+    __structuredAttrs = true;
+
+    exportReferencesGraph.closure = [ machine.toplevel ];
+
+    preferLocalBuild = true;
+
+    nativeBuildInputs = [
+      jq
+    ];
+
+    buildCommand = ''
+      set +e
+      jq -r '.closure[].path' < "$NIX_ATTRS_JSON_FILE" | grep bash
+
+      exit_code=$?
+      if [ $exit_code -eq 0 ]; then
+          echo "Error: toplevel contains bash"
+          exit 1
+      fi
+
+      touch $out
+    '';
+  };
+
+  initrd = stdenvNoCC.mkDerivation {
+    name = "bashless-closure-initrd";
+
+    preferLocalBuild = true;
+
+    nativeBuildInputs = [
+      zstd
+      cpio
+    ];
+
+    buildCommand = ''
+      set +e
+      zstd -dfc ${machine.toplevel}/initrd | cpio --quiet -t | grep bash
+
+      exit_code=$?
+      if [ $exit_code -eq 0 ]; then
+          echo "Error: initrd contains bash"
+          exit 1
+      fi
+
+      touch $out
+    '';
+  };
+}
diff --git a/nixos/tests/activation/bashless-image.nix b/nixos/tests/activation/bashless-image.nix
new file mode 100644
index 000000000000..9b5f868ac6a0
--- /dev/null
+++ b/nixos/tests/activation/bashless-image.nix
@@ -0,0 +1,109 @@
+# Tests a bashless image. The forbiddenDependenciesRegexes from the bashless
+# profile ensures that the closure doesn't contain any bash.
+
+{ lib, ... }:
+
+let
+  storePartitionLabel = "root";
+in
+{
+
+  name = "activation-bashless-image";
+
+  meta.maintainers = with lib.maintainers; [ nikstur ];
+
+  nodes.machine =
+    {
+      config,
+      pkgs,
+      modulesPath,
+      ...
+    }:
+    {
+      imports = [
+        "${modulesPath}/image/repart.nix"
+        "${modulesPath}/profiles/bashless.nix"
+      ];
+
+      # Backdoor uses bash
+      testing.backdoor = false;
+
+      virtualisation = {
+        directBoot.enable = false;
+        mountHostNixStore = false;
+        useEFIBoot = true;
+      };
+
+      boot.loader.grub.enable = false;
+
+      virtualisation.fileSystems = lib.mkForce {
+        "/" = {
+          fsType = "tmpfs";
+          options = [ "mode=0755" ];
+        };
+
+        "/nix/store" = {
+          device = "/dev/disk/by-partlabel/${storePartitionLabel}";
+          fsType = "erofs"; # Saves ~250MiB over ext4
+        };
+      };
+
+      image.repart = {
+        name = "bashless-image";
+        mkfsOptions = {
+          erofs = [ "-z lz4" ]; # Saves ~150MiB over no compression
+        };
+        partitions = {
+          "esp" = {
+            contents = {
+              "/EFI/BOOT/BOOT${lib.toUpper config.nixpkgs.hostPlatform.efiArch}.EFI".source =
+                "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+            };
+            repartConfig = {
+              Type = "esp";
+              Format = "vfat";
+              SizeMinBytes = if config.nixpkgs.hostPlatform.isx86_64 then "64M" else "96M";
+            };
+          };
+          "root" = {
+            storePaths = [ config.system.build.toplevel ];
+            nixStorePrefix = "/";
+            repartConfig = {
+              Type = "linux-generic";
+              Format = config.fileSystems."/nix/store".fsType;
+              Label = storePartitionLabel;
+              Minimize = "best";
+            };
+          };
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      import os
+      import subprocess
+      import tempfile
+
+      tmp_disk_image = tempfile.NamedTemporaryFile()
+
+      subprocess.run([
+        "${nodes.machine.virtualisation.qemu.package}/bin/qemu-img",
+        "create",
+        "-f",
+        "qcow2",
+        "-b",
+        "${nodes.machine.system.build.image}/${nodes.machine.image.fileName}",
+        "-F",
+        "raw",
+        tmp_disk_image.name,
+      ])
+
+      # Set NIX_DISK_IMAGE so that the qemu script finds the right disk image.
+      os.environ['NIX_DISK_IMAGE'] = tmp_disk_image.name
+
+      machine.start()
+      machine.wait_for_console_text("Startup finished.")
+    '';
+}
diff --git a/nixos/tests/activation/bashless.nix b/nixos/tests/activation/bashless.nix
new file mode 100644
index 000000000000..06028a81db30
--- /dev/null
+++ b/nixos/tests/activation/bashless.nix
@@ -0,0 +1,50 @@
+# This is a smoke test that tests that basic functionality is still available
+# with the bashless profile. For this, however, we have to re-enable bash.
+
+{ lib, ... }:
+
+{
+
+  name = "activation-bashless";
+
+  meta.maintainers = with lib.maintainers; [ nikstur ];
+
+  nodes.machine =
+    { pkgs, modulesPath, ... }:
+    {
+      imports = [ "${modulesPath}/profiles/bashless.nix" ];
+
+      # Forcibly re-set options that would normally be set by the bashless
+      # profile but that we have to re-enable to make the test instrumentation
+      # work.
+      environment.binsh = lib.mkForce null;
+      boot.initrd.systemd.shell.enable = false;
+
+      # This ensures that we only have the store paths of our closure in the
+      # in the guest. This is necessary so we can grep in the store.
+      virtualisation.mountHostNixStore = false;
+      virtualisation.useNixStoreImage = true;
+
+      # Re-enable just enough of a normal NixOS system to be able to run tests
+      programs.bash.enable = true;
+      environment.shell.enable = true;
+      environment.systemPackages = [
+        pkgs.coreutils
+        pkgs.gnugrep
+      ];
+
+      # Unset the regex because the tests instrumentation needs bash.
+      system.forbiddenDependenciesRegexes = lib.mkForce [ ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("/bin/sh doesn't exist"):
+      machine.fail("stat /bin/sh")
+
+    bash_store_paths = machine.succeed("ls /nix/store | grep bash || true")
+    print(bash_store_paths)
+  '';
+
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e471baaf7849..60602dde2415 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -186,6 +186,9 @@ in
   acme = import ./acme/default.nix { inherit runTest; };
   acme-dns = runTest ./acme-dns.nix;
   activation = pkgs.callPackage ../modules/system/activation/test.nix { };
+  activation-bashless = runTest ./activation/bashless.nix;
+  activation-bashless-closure = pkgs.callPackage ./activation/bashless-closure.nix { };
+  activation-bashless-image = runTest ./activation/bashless-image.nix;
   activation-etc-overlay-immutable = runTest ./activation/etc-overlay-immutable.nix;
   activation-etc-overlay-mutable = runTest ./activation/etc-overlay-mutable.nix;
   activation-lib = pkgs.callPackage ../modules/system/activation/lib/test.nix { };
