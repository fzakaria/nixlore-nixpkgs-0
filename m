From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/hddtemp: add NixOS integration test
Date: Mon, 08 Dec 2025 22:51:20 +0000
Message-ID: <469112.patch.f95f5b2a4945@nixpkgs.nixlore.dev>
In-Reply-To: <469112@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112/commits/f95f5b2a4945018a05bf137d69cba01fa9d652a6
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/hddtemp.nix             | 35 +++++++++++++++++++++++++++++
 pkgs/by-name/hd/hddtemp/package.nix |  3 +++
 3 files changed, 39 insertions(+)
 create mode 100644 nixos/tests/hddtemp.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 077989af66f8..d7af76a85b2f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -784,6 +784,7 @@ in
     imports = [ ./hbase.nix ];
     _module.args.getPackage = pkgs: pkgs.hbase_2_5;
   };
+  hddtemp = runTest ./hddtemp.nix;
   headplane = runTest ./headplane.nix;
   headscale = runTest ./headscale.nix;
   healthchecks = runTest ./web-apps/healthchecks.nix;
diff --git a/nixos/tests/hddtemp.nix b/nixos/tests/hddtemp.nix
new file mode 100644
index 000000000000..dad1ca522621
--- /dev/null
+++ b/nixos/tests/hddtemp.nix
@@ -0,0 +1,35 @@
+{ pkgs, ... }: {
+  name = "hddtemp";
+  meta = {
+    inherit (pkgs.hddtemp.meta) maintainers;
+  };
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      virtualisation.qemu.options = [
+        "-drive file=${pkgs.emptyFile},format=raw,if=ide,media=disk,snapshot=on"
+      ];
+
+      environment.systemPackages = [ pkgs.netcat ];
+
+      hardware.sensor.hddtemp = {
+        enable = true;
+        drives = [
+          "/dev/sda"
+        ];
+        extraArgs = [ "--listen=127.0.0.1" ];
+        dbEntries = [
+          # custom SMART decoding rule for QEMU disk
+          ''"QEMU HARDDISK"   190 C "QEMU hard disk"''
+        ];
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("hddtemp.service")
+    output = machine.succeed("nc -w1 localhost 7634")
+    assert output == "|/dev/sda|QEMU HARDDISK|31|C|", output
+  '';
+}
diff --git a/pkgs/by-name/hd/hddtemp/package.nix b/pkgs/by-name/hd/hddtemp/package.nix
index 7e8aadce0940..6711d2e88358 100644
--- a/pkgs/by-name/hd/hddtemp/package.nix
+++ b/pkgs/by-name/hd/hddtemp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  nixosTests,
 }:
 let
   db = fetchurl {
@@ -41,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.nixos = nixosTests.hddtemp;
+
   meta = {
     description = "Tool for displaying hard disk temperature";
     homepage = "https://savannah.nongnu.org/projects/hddtemp/";
