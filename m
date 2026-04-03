From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] felix86: use binfmt inside the test; cleanup
Date: Fri, 03 Apr 2026 10:29:56 +0000
Message-ID: <506264.patch.5b48f79e2b7f@nixpkgs.nixlore.dev>
In-Reply-To: <506264@nixpkgs.nixlore.dev>
References: <506264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506264/commits/5b48f79e2b7f664df5cf0d2298db3e35bca2ade1
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/felix86.nix |  9 +++++-
 pkgs/by-name/fe/felix86/test.nix   | 47 ++++++++++++++++--------------
 2 files changed, 33 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/programs/felix86.nix b/nixos/modules/programs/felix86.nix
index 92ab34bfe321..0840c528d630 100644
--- a/nixos/modules/programs/felix86.nix
+++ b/nixos/modules/programs/felix86.nix
@@ -29,6 +29,13 @@ in
       example = "/opt/felix86/rootfs";
       description = "Path to the rootfs for felix86.";
     };
+
+    # TODO: only for testing. remove later
+    disableBinfmt = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Avoid cyclic dependency between Linux and RISC-V emulation";
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -49,7 +56,7 @@ in
           fixBinary = false; # cannot have fixBinary when the interpreter is invoked through a shell
         };
       in
-      {
+      lib.mkIf (!cfg.disableBinfmt) {
         felix86-x86_64 = commonOptions // {
           magicOrExtension = ''\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\x3e\x00'';
           mask = ''\xff\xff\xff\xff\xff\xfe\xfe\x00\x00\x00\x00\xff\xff\xff\xff\xff\xfe\xff\xff\xff'';
diff --git a/pkgs/by-name/fe/felix86/test.nix b/pkgs/by-name/fe/felix86/test.nix
index 206ed69a12ff..341cbc84fe0b 100644
--- a/pkgs/by-name/fe/felix86/test.nix
+++ b/pkgs/by-name/fe/felix86/test.nix
@@ -1,5 +1,5 @@
 # Run with:
-#   nix-build -A pkgsCross.riscv64.felix86.passthru.tests
+#   NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A felix86.passthru.tests
 
 {
   pkgs,
@@ -9,33 +9,28 @@
 pkgs.testers.nixosTest {
   name = "felix86";
 
-  # FIX:
-  # generate-driver-symbols: line 3: syntax error near unexpected token `lambda'
-  skipTypeCheck = true;
-
   nodes.machine =
     {
+      config,
       pkgs,
       ...
     }:
     {
-      nixpkgs.crossSystem.system = "riscv64-linux";
-
-      # grub depends on Perl, which fails to build
-      boot.loader.systemd-boot.enable = true;
-
-      # /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1: /nix/store/xgll7lrnl7l7q5p43lb3nn9y760gp9qh-xxd-tinyxxd-riscv64-unknown-linux-gnu-1.3.10/bin/xxd: cannot execute binary file: Exec format error
-      environment.stub-ld.enable = false;
-
-      programs.felix86.enable = true;
-      programs.felix86.rootfs =
-        (pkgs.pkgsCross.gnu64.buildFHSEnv {
-          name = "felix86-rootfs";
-          targetPkgs = pkgs: [
-            pkgs.bash
-            pkgs.coreutils
-          ];
-        }).fhsenv;
+      boot.binfmt.emulatedSystems = [ "riscv64-linux" ];
+
+      programs.felix86 = {
+        enable = true;
+        disableBinfmt = true;
+        package = pkgs.pkgsCross.riscv64.felix86;
+        rootfs =
+          (pkgs.pkgsCross.gnu64.buildFHSEnv {
+            name = "felix86-rootfs";
+            targetPkgs = pkgs: [
+              pkgs.bash
+              pkgs.coreutils
+            ];
+          }).fhsenv;
+      };
     };
 
   testScript =
@@ -44,4 +39,12 @@ pkgs.testers.nixosTest {
       machine.wait_for_unit("multi-user.target")
       machine.succeed("felix86 --help")
     '';
+
+  interactive.nodes.machine = {
+    virtualisation.graphics = false;
+    environment.systemPackages = [
+      pkgs.binutils
+    ];
+  };
+  interactive.sshBackdoor.enable = true;
 }
