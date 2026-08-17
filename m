From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/tests: nix.enable where needed
Date: Mon, 17 Aug 2026 21:51:43 +0000
Message-ID: <553728.patch.480dc5ac71f9@nixpkgs.nixlore.dev>
In-Reply-To: <553728@nixpkgs.nixlore.dev>
References: <553728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553728/commits/480dc5ac71f97c77df00026093877bcab49a8152
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/activation/nix-channel.nix          | 4 ++++
 nixos/tests/atticd.nix                          | 4 ++++
 nixos/tests/binary-cache.nix                    | 3 +++
 nixos/tests/harmonia.nix                        | 2 ++
 nixos/tests/hydra/common.nix                    | 1 +
 nixos/tests/installed-tests/flatpak-builder.nix | 1 +
 nixos/tests/installer.nix                       | 3 +++
 nixos/tests/iscsi-root.nix                      | 2 ++
 nixos/tests/lix.nix                             | 2 ++
 nixos/tests/lorri/default.nix                   | 2 ++
 nixos/tests/misc.nix                            | 1 +
 nixos/tests/nar-serve.nix                       | 2 ++
 nixos/tests/ncps.nix                            | 5 +++++
 nixos/tests/nix-config.nix                      | 1 +
 nixos/tests/nix-daemon-firewall.nix             | 1 +
 nixos/tests/nix-daemon-unprivileged.nix         | 1 +
 nixos/tests/nix-local-store.nix                 | 2 ++
 nixos/tests/nix-required-mounts/default.nix     | 1 +
 nixos/tests/nix-serve-ssh.nix                   | 3 +++
 nixos/tests/nix-serve.nix                       | 1 +
 nixos/tests/nix/upgrade.nix                     | 2 ++
 nixos/tests/nixos-generate-config.nix           | 2 ++
 nixos/tests/nixos-rebuild-specialisations.nix   | 1 +
 nixos/tests/nixos-rebuild-store-path.nix        | 1 +
 nixos/tests/nixos-rebuild-target-host.nix       | 4 +++-
 nixos/tests/nixseparatedebuginfod2.nix          | 3 +++
 nixos/tests/qemu-vm-store.nix                   | 4 ++++
 nixos/tests/replace-dependencies/default.nix    | 2 ++
 nixos/tests/rsyncd.nix                          | 2 ++
 nixos/tests/rush.nix                            | 4 ++++
 nixos/tests/systemd-boot.nix                    | 2 ++
 nixos/tests/varnish.nix                         | 2 ++
 nixos/tests/vinyl-cache.nix                     | 2 ++
 33 files changed, 72 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/activation/nix-channel.nix b/nixos/tests/activation/nix-channel.nix
index 4452a89bdb74..77275c94e469 100644
--- a/nixos/tests/activation/nix-channel.nix
+++ b/nixos/tests/activation/nix-channel.nix
@@ -7,6 +7,10 @@
   meta.maintainers = with lib.maintainers; [ nikstur ];
 
   nodes.machine = {
+    # - nix.enable gates nix.channel.enable behaviors
+    # - disabled by default. See all-tests.nix / tag(no-nix-by-default)
+    nix.enable = true;
+
     nix.channel.enable = true;
   };
 
diff --git a/nixos/tests/atticd.nix b/nixos/tests/atticd.nix
index 5768da1def7a..ac4b7a737512 100644
--- a/nixos/tests/atticd.nix
+++ b/nixos/tests/atticd.nix
@@ -15,6 +15,8 @@ in
 
   nodes = {
     local = {
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
       services.atticd = {
         enable = true;
 
@@ -27,6 +29,8 @@ in
     };
 
     s3 = {
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
       services.atticd = {
         enable = true;
         settings = {
diff --git a/nixos/tests/binary-cache.nix b/nixos/tests/binary-cache.nix
index c74595bd90f0..6d80f904aebd 100644
--- a/nixos/tests/binary-cache.nix
+++ b/nixos/tests/binary-cache.nix
@@ -7,6 +7,9 @@
     { pkgs, ... }:
     {
       imports = [ ../modules/installer/cd-dvd/channel.nix ];
+
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
       environment.systemPackages = with pkgs; [
         openssl
         python3
diff --git a/nixos/tests/harmonia.nix b/nixos/tests/harmonia.nix
index d648cd2b00f0..9e8b756e74ed 100644
--- a/nixos/tests/harmonia.nix
+++ b/nixos/tests/harmonia.nix
@@ -18,6 +18,7 @@
 
       # check that extra-allowed-users is effective for harmonia
       nix.settings.allowed-users = [ ];
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 
     client01 = {
@@ -27,6 +28,7 @@
           "cache.example.com-1:eIGQXcGQpc00x6/XFcyacLEUmC07u4RAEHt5Y8vdglo="
         ];
       };
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
   };
 
diff --git a/nixos/tests/hydra/common.nix b/nixos/tests/hydra/common.nix
index 5726bbb0aff1..60c7143acc29 100644
--- a/nixos/tests/hydra/common.nix
+++ b/nixos/tests/hydra/common.nix
@@ -44,5 +44,6 @@
       };
       services.postfix.enable = true;
       nix.settings.substituters = [ ];
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 }
diff --git a/nixos/tests/installed-tests/flatpak-builder.nix b/nixos/tests/installed-tests/flatpak-builder.nix
index 322a4b841378..d24aff453261 100644
--- a/nixos/tests/installed-tests/flatpak-builder.nix
+++ b/nixos/tests/installed-tests/flatpak-builder.nix
@@ -14,6 +14,7 @@ makeInstalledTest {
       with pkgs;
       [ flatpak-builder ] ++ flatpak-builder.installedTestsDependencies;
     virtualisation.diskSize = 2048;
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
   };
 
   testRunnerFlags = [
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index af8feebd1a1b..f00b231cf622 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -684,6 +684,9 @@ let
       nodes =
         let
           commonConfig = {
+            # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+            nix.enable = true;
+
             # builds stuff in the VM, needs more juice
             virtualisation.diskSize = 12 * 1024;
             virtualisation.cores = 8;
diff --git a/nixos/tests/iscsi-root.nix b/nixos/tests/iscsi-root.nix
index 6872dfbda94c..57f9d11cc72d 100644
--- a/nixos/tests/iscsi-root.nix
+++ b/nixos/tests/iscsi-root.nix
@@ -108,6 +108,8 @@ in
 
         system.extraDependencies = [ nodes.initiatorRootDisk.system.build.toplevel ];
 
+        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
         nix.settings = {
           substituters = lib.mkForce [ ];
           hashed-mirrors = null;
diff --git a/nixos/tests/lix.nix b/nixos/tests/lix.nix
index f941af3c1233..7d3317528bda 100644
--- a/nixos/tests/lix.nix
+++ b/nixos/tests/lix.nix
@@ -2,6 +2,8 @@
   name = "lix";
 
   nodes.machine = { pkgs, ... }: {
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
     nix.package = pkgs.lix;
 
     environment.etc."test.nix".text = ''
diff --git a/nixos/tests/lorri/default.nix b/nixos/tests/lorri/default.nix
index a9ad56456733..a30329066eb6 100644
--- a/nixos/tests/lorri/default.nix
+++ b/nixos/tests/lorri/default.nix
@@ -6,6 +6,8 @@ import ../make-test-python.nix {
     {
       imports = [ ../../modules/profiles/minimal.nix ];
       environment.systemPackages = [ pkgs.lorri ];
+
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 
   testScript = ''
diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index 12c0275b3a23..3be912c9ab84 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -66,6 +66,7 @@ in
       boot.kernel.sysctl."vm.swappiness" = 1;
       boot.kernelParams = [ "vsyscall=emulate" ];
       system.extraDependencies = [ foo ];
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 
   testScript = ''
diff --git a/nixos/tests/nar-serve.nix b/nixos/tests/nar-serve.nix
index d05d3f136251..dadf44ce771c 100644
--- a/nixos/tests/nar-serve.nix
+++ b/nixos/tests/nar-serve.nix
@@ -23,6 +23,8 @@
 
         networking.firewall.allowedTCPPorts = [ 8383 ];
 
+        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
         # virtualisation.diskSize = 2 * 1024;
       };
   };
diff --git a/nixos/tests/ncps.nix b/nixos/tests/ncps.nix
index 87b1c33424b8..a139b9772526 100644
--- a/nixos/tests/ncps.nix
+++ b/nixos/tests/ncps.nix
@@ -25,6 +25,8 @@
 
       networking.firewall.allowedTCPPorts = [ 5000 ];
       system.extraDependencies = [ pkgs.emptyFile ];
+
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 
     ncps = {
@@ -49,6 +51,8 @@
       };
 
       networking.firewall.allowedTCPPorts = [ 8501 ];
+
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 
     client = {
@@ -58,6 +62,7 @@
           "ncps:UtiE6C+3Tx0kgpP34vjyX/BKK6QZ/D1OzDYX72aCPJg="
         ];
       };
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
   };
 
diff --git a/nixos/tests/nix-config.nix b/nixos/tests/nix-config.nix
index 005dd71b2f63..85ec2e9b399a 100644
--- a/nixos/tests/nix-config.nix
+++ b/nixos/tests/nix-config.nix
@@ -9,6 +9,7 @@
         extra-nix-path = [ "extra=/etc/value.nix" ];
       };
       environment.etc."value.nix".text = "42";
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
   testScript = ''
     start_all()
diff --git a/nixos/tests/nix-daemon-firewall.nix b/nixos/tests/nix-daemon-firewall.nix
index 0b75b9659589..ab488683dc7f 100644
--- a/nixos/tests/nix-daemon-firewall.nix
+++ b/nixos/tests/nix-daemon-firewall.nix
@@ -100,6 +100,7 @@ let
       # Gives us access inside the nix sandbox
       extra-sandbox-paths = [ "${pkgs.pkgsStatic.busybox}" ];
     };
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
 
     # Easy way to get files to the system
     environment.etc = {
diff --git a/nixos/tests/nix-daemon-unprivileged.nix b/nixos/tests/nix-daemon-unprivileged.nix
index 34aa3d8b83ce..6605b5b0bb61 100644
--- a/nixos/tests/nix-daemon-unprivileged.nix
+++ b/nixos/tests/nix-daemon-unprivileged.nix
@@ -19,6 +19,7 @@
         "auto-allocate-uids"
       ];
     };
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
 
     # Easiest way to get a file onto the machine
     environment.etc."test.nix".text = ''
diff --git a/nixos/tests/nix-local-store.nix b/nixos/tests/nix-local-store.nix
index c4b98b0e3a1c..d756805958d5 100644
--- a/nixos/tests/nix-local-store.nix
+++ b/nixos/tests/nix-local-store.nix
@@ -7,6 +7,8 @@
       experimental-features = [ "nix-command" ];
       log-lines = 26;
     };
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
     # Easiest way to get a file onto the machine
     environment.etc."test.nix".text = ''
       derivation {
diff --git a/nixos/tests/nix-required-mounts/default.nix b/nixos/tests/nix-required-mounts/default.nix
index 60f894ce0bcc..267d077583b3 100644
--- a/nixos/tests/nix-required-mounts/default.nix
+++ b/nixos/tests/nix-required-mounts/default.nix
@@ -16,6 +16,7 @@ in
       nix.settings.substituters = lib.mkForce [ ];
       nix.settings.system-features = [ "supported-feature" ];
       nix.settings.experimental-features = [ "nix-command" ];
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
       programs.nix-required-mounts.enable = true;
       programs.nix-required-mounts.allowedPatterns.supported-feature = {
         onFeatures = [ "supported-feature" ];
diff --git a/nixos/tests/nix-serve-ssh.nix b/nixos/tests/nix-serve-ssh.nix
index e5b3adc37b3a..dfcf1ddd53ef 100644
--- a/nixos/tests/nix-serve-ssh.nix
+++ b/nixos/tests/nix-serve-ssh.nix
@@ -12,6 +12,9 @@ in
 {
   name = "nix-ssh-serve";
   meta.maintainers = [ lib.maintainers.shlevy ];
+  defaults = {
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+  };
   nodes = {
     server.nix.sshServe = {
       enable = true;
diff --git a/nixos/tests/nix-serve.nix b/nixos/tests/nix-serve.nix
index d3b4668540a1..64f92b84da51 100644
--- a/nixos/tests/nix-serve.nix
+++ b/nixos/tests/nix-serve.nix
@@ -8,6 +8,7 @@
       environment.systemPackages = [
         pkgs.hello
       ];
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
   testScript =
     let
diff --git a/nixos/tests/nix/upgrade.nix b/nixos/tests/nix/upgrade.nix
index a014313aa53a..182f5a80269a 100644
--- a/nixos/tests/nix/upgrade.nix
+++ b/nixos/tests/nix/upgrade.nix
@@ -45,6 +45,8 @@ pkgs.testers.nixosTest {
     imports = [ nixos-module ];
 
     nix.package = nixVersions.stable;
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
     system.extraDependencies = [
       fallback-paths-external
     ];
diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
index 175849bcac62..425d1b0eca42 100644
--- a/nixos/tests/nixos-generate-config.nix
+++ b/nixos/tests/nixos-generate-config.nix
@@ -19,6 +19,8 @@
         services.desktopManager.gnome.enable = true;
       ''
     ];
+
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
   };
   testScript = ''
     start_all()
diff --git a/nixos/tests/nixos-rebuild-specialisations.nix b/nixos/tests/nixos-rebuild-specialisations.nix
index 96ae337c8c58..e80a53f2f806 100644
--- a/nixos/tests/nixos-rebuild-specialisations.nix
+++ b/nixos/tests/nixos-rebuild-specialisations.nix
@@ -20,6 +20,7 @@
           hashed-mirrors = null;
           connect-timeout = 1;
         };
+        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
 
         system.includeBuildDependencies = true;
 
diff --git a/nixos/tests/nixos-rebuild-store-path.nix b/nixos/tests/nixos-rebuild-store-path.nix
index c451ff865744..5d8fc0fff71c 100644
--- a/nixos/tests/nixos-rebuild-store-path.nix
+++ b/nixos/tests/nixos-rebuild-store-path.nix
@@ -20,6 +20,7 @@
           hashed-mirrors = null;
           connect-timeout = 1;
         };
+        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
 
         system.includeBuildDependencies = true;
 
diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index 7245dbc1c0bd..4ba480b06eca 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -5,7 +5,9 @@
   # TODO: remove overlay from  nixos/modules/profiles/installation-device.nix
   #        make it a _small package instead, then remove pkgsReadOnly = false;.
   node.pkgsReadOnly = false;
-
+  defaults = {
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+  };
   nodes = {
     deployer =
       { lib, pkgs, ... }:
diff --git a/nixos/tests/nixseparatedebuginfod2.nix b/nixos/tests/nixseparatedebuginfod2.nix
index 054e0bba5689..37d454ce94c6 100644
--- a/nixos/tests/nixseparatedebuginfod2.nix
+++ b/nixos/tests/nixseparatedebuginfod2.nix
@@ -1,6 +1,9 @@
 { pkgs, lib, ... }:
 {
   name = "nixseparatedebuginfod2";
+  defaults = {
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+  };
   # A binary cache with debug info and source for gnumake
   nodes.cache =
     { pkgs, ... }:
diff --git a/nixos/tests/qemu-vm-store.nix b/nixos/tests/qemu-vm-store.nix
index 1824ef559159..be4a3e9fef16 100644
--- a/nixos/tests/qemu-vm-store.nix
+++ b/nixos/tests/qemu-vm-store.nix
@@ -5,6 +5,10 @@
 
   meta.maintainers = with lib.maintainers; [ nikstur ];
 
+  defaults = {
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+  };
+
   nodes = {
     sharedWritable = {
       virtualisation.writableStore = true;
diff --git a/nixos/tests/replace-dependencies/default.nix b/nixos/tests/replace-dependencies/default.nix
index 7eb038193f51..c70f16609dad 100644
--- a/nixos/tests/replace-dependencies/default.nix
+++ b/nixos/tests/replace-dependencies/default.nix
@@ -8,6 +8,8 @@ import ../make-test-python.nix (
       { ... }:
       {
         nix.settings.experimental-features = [ "ca-derivations" ];
+        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
         system.extraDependencies = [ pkgs.stdenvNoCC ];
       };
 
diff --git a/nixos/tests/rsyncd.nix b/nixos/tests/rsyncd.nix
index 6fe658058389..732f1014d541 100644
--- a/nixos/tests/rsyncd.nix
+++ b/nixos/tests/rsyncd.nix
@@ -25,6 +25,8 @@
               };
             };
           };
+          # TODO: Remove dependency on nix. (Not needed, and I don't understand /nix/store above)
+          nix.enable = true;
         };
     in
     {
diff --git a/nixos/tests/rush.nix b/nixos/tests/rush.nix
index 0fcd87d15f58..7f30f279dc7a 100644
--- a/nixos/tests/rush.nix
+++ b/nixos/tests/rush.nix
@@ -7,6 +7,10 @@ in
   name = "rush";
   meta = { inherit (pkgs.rush.meta) maintainers platforms; };
 
+  defaults = {
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+  };
+
   nodes = {
     client =
       { ... }:
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 020644db86a8..9d503882a43c 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -41,6 +41,8 @@ let
       boot.loader.efi.canTouchEfiVariables = true;
       environment.systemPackages = [ pkgs.efibootmgr ];
       system.switch.enable = true;
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+
       # Needed for machine-id to be persisted between reboots.
       # Must be a valid (non-zero) ID, otherwise sd_id128_get_machine()
       # returns -ENOMEDIUM and dbus-broker refuses to start.
diff --git a/nixos/tests/varnish.nix b/nixos/tests/varnish.nix
index a234765aed63..fe820c5807e7 100644
--- a/nixos/tests/varnish.nix
+++ b/nixos/tests/varnish.nix
@@ -23,6 +23,7 @@ in
         services.nix-serve = {
           enable = true;
         };
+        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
 
         services.varnish = {
           inherit package;
@@ -86,6 +87,7 @@ in
           require-sigs = false;
           substituters = lib.mkForce [ "http://varnish" ];
         };
+        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
       };
   };
 
diff --git a/nixos/tests/vinyl-cache.nix b/nixos/tests/vinyl-cache.nix
index aec9415b333f..6e9d351f1f6f 100644
--- a/nixos/tests/vinyl-cache.nix
+++ b/nixos/tests/vinyl-cache.nix
@@ -28,6 +28,7 @@ in
         services.nix-serve = {
           enable = true;
         };
+        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
 
         services.vinyl-cache = {
           inherit package;
@@ -97,6 +98,7 @@ in
           require-sigs = false;
           substituters = lib.mkForce [ "http://vinyl" ];
         };
+        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
       };
   };
 
