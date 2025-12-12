From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/util-linux: add tests
Date: Fri, 12 Dec 2025 12:51:31 +0000
Message-ID: <470137.patch.96d5cca107d9@nixpkgs.nixlore.dev>
In-Reply-To: <470137@nixpkgs.nixlore.dev>
References: <470137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470137/commits/96d5cca107d9690501ee552364f32fac7869201d
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a NixOS test that runs the upstream test-suite for util-linux.

Co-authored-by: Alexander Bantyev <balsoft@balsoft.ru>
Co-authored-by: João Reis <joao.reis@tweag.io>
---
 nixos/tests/all-tests.nix              |   1 +
 nixos/tests/util-linux.nix             | 106 +++++++++++++++++++++++++
 pkgs/by-name/ut/util-linux/package.nix |   2 +-
 3 files changed, 108 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/util-linux.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3576dc1124c..c752a75028e0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1853,6 +1853,7 @@ in
   userborn-subids-immutable-etc = runTest ./userborn-subids-immutable-etc.nix;
   userborn-subids-mutable-etc = runTest ./userborn-subids-mutable-etc.nix;
   ustreamer = runTest ./ustreamer.nix;
+  util-linux = runTest ./util-linux.nix;
   utils = pkgs.callPackage ./utils { inherit runTest; };
   utmp = runTest ./utmp.nix;
   uwsgi = runTest ./uwsgi.nix;
diff --git a/nixos/tests/util-linux.nix b/nixos/tests/util-linux.nix
new file mode 100644
index 000000000000..ebb9f00a7c7f
--- /dev/null
+++ b/nixos/tests/util-linux.nix
@@ -0,0 +1,106 @@
+{ pkgs, lib, ... }:
+
+{
+  name = "util-linux";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      balsoft
+      joaosreis
+    ];
+  };
+
+  nodes.machine =
+    { ... }:
+    let
+      util-linux-with-check = pkgs.util-linux.tests.withCheck.overrideAttrs (old: {
+        nativeCheckInputs = old.nativeCheckInputs ++ [
+          pkgs.util-linux
+          pkgs.which
+          pkgs.systemd
+        ];
+
+        preCheck = ''
+          exclude=(
+            # su is not built
+            su/shell
+            # unreliable tests
+            blkid/cache
+            fdisk/gpt-resize
+            fsck/ismounted
+            libmount/loop-overlay
+            lsclocks/lsclocks
+            lsns/ioctl_ns
+            lsns/netns-from-sock
+            script/options
+            waitpid/pidfd-ino
+            waitpid/waitpid
+          )
+        '';
+
+        checkPhase = ''
+          runHook preCheck
+
+          make -j$NIX_BUILD_CORES check-programs
+
+          ./tests/run.sh --parallel --show-diff --use-system-commands --exclude="''${exclude[*]}"
+
+          runHook postCheck
+        '';
+
+        # Save some resources by not installing
+        dontInstall = true;
+        dontFixup = true;
+        dontBuild = true;
+      });
+    in
+    {
+      networking.useDHCP = false;
+
+      networking.interfaces = lib.mkForce { };
+
+      environment.systemPackages = [
+        (pkgs.writeShellScriptBin "util-linux-test" ''
+          source ${util-linux-with-check.inputDerivation}
+          ${lib.getExe' pkgs.coreutils "mkdir"} -p "$NIX_BUILD_TOP"
+          cd "$PWD"
+          # Run the derivation build
+          exec "$_derivation_original_builder" $_derivation_original_args
+        '')
+      ];
+
+      virtualisation.memorySize = 4096;
+      # virtualisation.cores >= 2 needed for chrt tests
+      virtualisation.cores = 2;
+
+      users = {
+        enforceIdUniqueness = false;
+
+        users = {
+          user1 = {
+            uid = 1;
+            group = "user1";
+          };
+          user2 = {
+            uid = 2;
+            group = "user2";
+          };
+        };
+
+        groups = {
+          user1.gid = 1;
+          user2.gid = 2;
+        };
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("multi-user.target")
+
+    # needed for mount/special tests
+    machine.succeed("mkdir /sbin")
+
+    machine.succeed("systemd-cat -t TEST -p notice util-linux-test")
+  '';
+}
diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 6db5de67d366..81d550faac61 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -220,7 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
     hasCol = stdenv.hostPlatform.libc == "glibc";
 
     tests = {
-      inherit (nixosTests) pam-lastlog;
+      inherit (nixosTests) pam-lastlog util-linux;
 
       withCheck = finalAttrs.finalPackage.overrideAttrs (old: {
         nativeCheckInputs = [
