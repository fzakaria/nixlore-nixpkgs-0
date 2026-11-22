From: =?utf-8?q?Pawe=C5=82_Gronowski?= <git@grono.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub: Reject empty or size-mismatched boot images
Date: Sun, 22 Nov 2026 12:52:31 +0000
Message-ID: <591722.patch.b47c0ba4474c@nixpkgs.nixlore.dev>
In-Reply-To: <591722@nixpkgs.nixlore.dev>
References: <591722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591722/commits/b47c0ba4474c560616aba22cec9f592279ca632e
X-GitHub-Login: vvoland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds a sanity check for the boot images to the GRUB menu
generation.
It checks that the files are not empty, which is a cheap way to prevent
creating an unbootable generation in cases where the VM host hits ENOSPC
error.

Obviously this doesn't prevent creation of boot entries for corrupted
boot images, but it's sufficient in the cases I hit.

Signed-off-by: Paweł Gronowski <git@grono.dev>
---
 .../system/boot/loader/grub/install-grub.pl   | 22 +++--
 nixos/tests/grub/basic.nix                    | 96 +++++++++++--------
 2 files changed, 71 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index f61c91f02db8..dd108dccc8d9 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -443,17 +443,25 @@ make_path("$bootPath/kernels", { mode => 0755 }) if $copyKernels;
 
 sub copyToKernelsDir {
     my ($path) = @_;
+    my $sourceSize = -s $path;
+    defined $sourceSize or die "cannot stat boot image $path: $!\n";
+    $sourceSize > 0 or die "cannot install empty boot image $path\n";
     return $grubStore->path . substr($path, length("/nix/store")) unless $copyKernels;
     $path =~ /\/nix\/store\/(.*)/ or die;
     my $name = $1; $name =~ s/\//-/g;
     my $dst = "$bootPath/kernels/$name";
-    # Don't copy the file if $dst already exists.  This means that we
-    # have to create $dst atomically to prevent partially copied
-    # kernels or initrd if this script is ever interrupted.
-    if (! -e $dst) {
-        my $tmp = "$dst.tmp";
-        copy $path, $tmp or die "cannot copy $path to $tmp: $!\n";
-        rename $tmp, $dst or die "cannot rename $tmp to $dst: $!\n";
+    # Existing copies are reused, so publish new copies atomically to avoid
+    # reusing partially copied kernels or initrds after an interruption.
+    my $exists = -e $dst;
+    my $image = $exists ? $dst : "$dst.tmp";
+    if (!$exists) {
+        copy $path, $image or die "cannot copy $path to $image: $!\n";
+    }
+    my $size = -s $image;
+    defined $size or die "cannot stat boot image $image: $!\n";
+    $size == $sourceSize or die "boot image $image has size $size, expected $sourceSize bytes from $path\n";
+    if (!$exists) {
+        rename $image, $dst or die "cannot rename $image to $dst: $!\n";
     }
     $copied{$dst} = 1;
     return ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/kernels/$name";
diff --git a/nixos/tests/grub/basic.nix b/nixos/tests/grub/basic.nix
index 697681b1dc45..0bd6272b799c 100644
--- a/nixos/tests/grub/basic.nix
+++ b/nixos/tests/grub/basic.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "grub";
 
@@ -21,43 +21,59 @@
       };
     };
 
-  testScript = ''
-    def grub_login_as(user, password):
-        """
-        Enters user and password to log into GRUB
-        """
-        machine.wait_for_console_text("Enter username:")
-        machine.send_chars(user + "\n")
-        machine.wait_for_console_text("Enter password:")
-        machine.send_chars(password + "\n")
-
-
-    def grub_select_all_configurations():
-        """
-        Selects "All configurations" from the GRUB menu
-        to trigger a login request.
-        """
-        machine.send_monitor_command("sendkey down")
-        machine.send_monitor_command("sendkey ret")
-
-
-    machine.start()
-
-    # wait for grub screen
-    machine.wait_for_console_text("GNU GRUB")
-
-    grub_select_all_configurations()
-    with subtest("Invalid credentials are rejected"):
-        grub_login_as("wronguser", "wrongsecret")
-        machine.wait_for_console_text("access denied")
-
-    grub_select_all_configurations()
-    with subtest("Valid credentials are accepted"):
-        grub_login_as("alice", "supersecret")
-        machine.send_chars("\n")  # press enter to boot
-        machine.wait_for_console_text("Linux version")
-
-    with subtest("Machine boots correctly"):
-        machine.wait_for_unit("multi-user.target")
-  '';
+  testScript =
+    { nodes, ... }:
+    let
+      emptySystem = pkgs.runCommand "grub-empty-source" { } ''
+        mkdir $out
+        touch $out/kernel $out/initrd
+      '';
+    in
+    ''
+      def grub_login_as(user, password):
+          """
+          Enters user and password to log into GRUB
+          """
+          machine.wait_for_console_text("Enter username:")
+          machine.send_chars(user + "\n")
+          machine.wait_for_console_text("Enter password:")
+          machine.send_chars(password + "\n")
+
+
+      def grub_select_all_configurations():
+          """
+          Selects "All configurations" from the GRUB menu
+          to trigger a login request.
+          """
+          machine.send_monitor_command("sendkey down")
+          machine.send_monitor_command("sendkey ret")
+
+
+      machine.start()
+
+      # wait for grub screen
+      machine.wait_for_console_text("GNU GRUB")
+
+      grub_select_all_configurations()
+      with subtest("Invalid credentials are rejected"):
+          grub_login_as("wronguser", "wrongsecret")
+          machine.wait_for_console_text("access denied")
+
+      grub_select_all_configurations()
+      with subtest("Valid credentials are accepted"):
+          grub_login_as("alice", "supersecret")
+          machine.send_chars("\n")  # press enter to boot
+          machine.wait_for_console_text("Linux version")
+
+      with subtest("Machine boots correctly"):
+          machine.wait_for_unit("multi-user.target")
+
+      with subtest("Reject an empty source without copying kernels"):
+          # A separate boot filesystem would enable copying regardless of copyKernels.
+          assert machine.succeed("stat -c %d /boot") == machine.succeed("stat -c %d /nix/store")
+          previous_menu = machine.succeed("cat /boot/grub/grub.cfg")
+          output = machine.fail("${nodes.machine.system.build.installBootLoader} ${emptySystem} 2>&1")
+          assert "cannot install empty boot image ${emptySystem}/kernel" in output, output
+          assert machine.succeed("cat /boot/grub/grub.cfg") == previous_menu
+    '';
 }
