From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] felix86: add basic test
Date: Fri, 03 Apr 2026 10:29:55 +0000
Message-ID: <506264.patch.99d9786c00dd@nixpkgs.nixlore.dev>
In-Reply-To: <506264@nixpkgs.nixlore.dev>
References: <506264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506264/commits/99d9786c00ddb35304eb7ae05ae92a19efbfbc9e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/felix86/package.nix |  4 +++
 pkgs/by-name/fe/felix86/test.nix    | 47 +++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/fe/felix86/test.nix

diff --git a/pkgs/by-name/fe/felix86/package.nix b/pkgs/by-name/fe/felix86/package.nix
index c39259191e98..1c93f5a9f575 100644
--- a/pkgs/by-name/fe/felix86/package.nix
+++ b/pkgs/by-name/fe/felix86/package.nix
@@ -10,6 +10,8 @@
   libx11,
   vulkan-headers,
   vulkan-loader,
+
+  callPackage,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_TESTS" true)
   ];
 
+  passthru.tests = callPackage ./test.nix { };
+
   meta = {
     description = "x86 and x86-64 userspace emulator for RISC-V Linux";
     homepage = "https://github.com/OFFTKP/felix86";
diff --git a/pkgs/by-name/fe/felix86/test.nix b/pkgs/by-name/fe/felix86/test.nix
new file mode 100644
index 000000000000..206ed69a12ff
--- /dev/null
+++ b/pkgs/by-name/fe/felix86/test.nix
@@ -0,0 +1,47 @@
+# Run with:
+#   nix-build -A pkgsCross.riscv64.felix86.passthru.tests
+
+{
+  pkgs,
+  ...
+}:
+
+pkgs.testers.nixosTest {
+  name = "felix86";
+
+  # FIX:
+  # generate-driver-symbols: line 3: syntax error near unexpected token `lambda'
+  skipTypeCheck = true;
+
+  nodes.machine =
+    {
+      pkgs,
+      ...
+    }:
+    {
+      nixpkgs.crossSystem.system = "riscv64-linux";
+
+      # grub depends on Perl, which fails to build
+      boot.loader.systemd-boot.enable = true;
+
+      # /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1: /nix/store/xgll7lrnl7l7q5p43lb3nn9y760gp9qh-xxd-tinyxxd-riscv64-unknown-linux-gnu-1.3.10/bin/xxd: cannot execute binary file: Exec format error
+      environment.stub-ld.enable = false;
+
+      programs.felix86.enable = true;
+      programs.felix86.rootfs =
+        (pkgs.pkgsCross.gnu64.buildFHSEnv {
+          name = "felix86-rootfs";
+          targetPkgs = pkgs: [
+            pkgs.bash
+            pkgs.coreutils
+          ];
+        }).fhsenv;
+    };
+
+  testScript =
+    # python
+    ''
+      machine.wait_for_unit("multi-user.target")
+      machine.succeed("felix86 --help")
+    '';
+}
