From: "Sophie" <sophie.d21401@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nixos-generate-config: Find LUKS devices recursively
Date: Fri, 13 Feb 2026 16:37:38 +0000
Message-ID: <490157.patch.c8d52696b4c1@nixpkgs.nixlore.dev>
In-Reply-To: <490157@nixpkgs.nixlore.dev>
References: <490157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490157/commits/c8d52696b4c126c123e4afdbdb2c359f14e915bf
X-GitHub-Login: rosebeats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, if virtual devices (like LVM logical volumes) were contained
within a LUKS device, mounting the virtual device would not pull in the
hardware config to decrypt the LUKS device. This would cause the OS to
not decrypt the LUKS device and be unable to mount currently mounted
device after the next boot. Now, we will recursively search for any LUKS
devices that needs to be decrypted in order to mount the device.

Fixes #490144
---
 .../installer/tools/nixos-generate-config.pl  | 49 +++++++++++++------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 1586a09aee5f..0467ec5f953d 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -352,6 +352,34 @@ sub findStableDevPath {
     return $dev;
 }
 
+# Recursively searches for any LUKS devices that would need to be decrypted
+# in order to accesss the passed in device
+sub findLuksDevices {
+    my ($deviceName) = @_;
+    my @entries;
+
+    my $dmUuid = read_file("/sys/class/block/$deviceName/dm/uuid",  err_mode => 'quiet');
+    if ($dmUuid =~ /^CRYPT-LUKS/)
+    {
+        my @slaves = glob("/sys/class/block/$deviceName/slaves/*");
+        if (scalar @slaves == 1) {
+            my $slave = "/dev/" . basename($slaves[0]);
+            if (-e $slave) {
+                my $dmName = read_file("/sys/class/block/$deviceName/dm/name");
+                chomp $dmName;
+                push @entries, { name => $dmName, slave => $slave }
+            }
+        }
+    }
+
+    my @slaves = glob("/sys/class/block/$deviceName/slaves/*");
+    for my $slave (@slaves) {
+        push @entries, findLuksDevices(basename($slave))
+    }
+
+    return @entries
+}
+
 push @attrs, "services.xserver.videoDrivers = [ \"$videoDriver\" ];" if $videoDriver;
 
 # Generate the swapDevices option from the currently activated swap
@@ -544,21 +572,12 @@ EOF
     # boot.initrd.luks.devices entry.
     if (-e $device) {
         my $deviceName = basename(abs_path($device));
-        my $dmUuid = read_file("/sys/class/block/$deviceName/dm/uuid",  err_mode => 'quiet');
-        if ($dmUuid =~ /^CRYPT-LUKS/)
-        {
-            my @slaves = glob("/sys/class/block/$deviceName/slaves/*");
-            if (scalar @slaves == 1) {
-                my $slave = "/dev/" . basename($slaves[0]);
-                if (-e $slave) {
-                    my $dmName = read_file("/sys/class/block/$deviceName/dm/name");
-                    chomp $dmName;
-                    # Ensure to add an entry only once
-                    my $luksDevice = "  boot.initrd.luks.devices.\"$dmName\".device";
-                    if ($fileSystems !~ /^\Q$luksDevice\E/m) {
-                        $fileSystems .= "$luksDevice = \"${\(findStableDevPath $slave)}\";\n\n";
-                    }
-                }
+        my @luksEntries = findLuksDevices($deviceName);
+        for my $entry (@luksEntries) {
+            # Ensure to add an entry only once
+            my $luksDevice = "  boot.initrd.luks.devices.\"$entry->{name}\".device";
+            if($fileSystems !~ /^\Q$luksDevice\E/m) {
+                $fileSystems .= "$luksDevice = \"${\(findStableDevPath $entry->{slave})}\";\n\n";
             }
         }
         if (-e "/sys/class/block/$deviceName/md/uuid") {
