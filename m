From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/grub: add support for loading device-tree
Date: Sat, 27 Sep 2025 07:44:08 +0000
Message-ID: <446563.patch.a7bcf3552dc2@nixpkgs.nixlore.dev>
In-Reply-To: <446563@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563/commits/a7bcf3552dc29f3801e7acec4d56a2b2d054532a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/grub/grub.nix        | 4 ++++
 nixos/modules/system/boot/loader/grub/install-grub.pl | 8 ++++++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
index c18d5431bd8a..04d94b3084c1 100644
--- a/nixos/modules/system/boot/loader/grub/grub.nix
+++ b/nixos/modules/system/boot/loader/grub/grub.nix
@@ -845,6 +845,10 @@ in
 
       environment.systemPackages = mkIf (grub != null) [ grub ];
 
+      boot.bootspec.extensions."org.nixos.grub" = {
+        devicetree = lib.mkIf config.boot.loader.loadDeviceTree "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
+      };
+
       boot.loader.grub.extraPrepareConfig = concatStrings (
         mapAttrsToList (
           fileName: sourcePath:
diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 12a3bcded24c..f2c788bc9341 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -467,6 +467,13 @@ sub addEntry {
 
     my $kernel = copyToKernelsDir(Cwd::abs_path("$path/kernel"));
     my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
+    my $json_text = read_file("$path/boot.json");
+    my $data = decode_json($json_text);
+    my $devicetree;
+    if (exists $data->{"org.nixos.grub"} && exists $data->{"org.nixos.grub"}->{devicetree}) {
+        $devicetree = $data->{"org.nixos.grub"}->{devicetree};
+    }
+    my $fdtfile = defined $devicetree ? copyToKernelsDir(Cwd::abs_path("$devicetree")) : undef;
 
     # Include second initrd with secrets
     if (-e -x "$path/append-initrd-secrets") {
@@ -518,6 +525,7 @@ sub addEntry {
     }
     $conf .= "  $extraPerEntryConfig\n" if $extraPerEntryConfig;
     $conf .= "  multiboot $xen $xenParams\n" if $xen;
+    $conf .= "  devicetree $fdtfile\n" if $fdtfile;
     $conf .= "  " . ($xen ? "module" : "linux") . " $kernel $kernelParams\n";
     $conf .= "  " . ($xen ? "module" : "initrd") . " $initrd\n";
     $conf .= "}\n\n";
