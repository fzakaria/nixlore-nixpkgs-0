From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/grub: fix the EFI tests on aarch64 and read the menu as linear text
Date: Fri, 28 Aug 2026 01:10:53 +0000
Message-ID: <557215.patch.292e002e41e3@nixpkgs.nixlore.dev>
In-Reply-To: <557215@nixpkgs.nixlore.dev>
References: <557215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557215/commits/292e002e41e32a517c0ef8208023ee801b16391d
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GRUB serial-console setup assumed the x86-only "serial" terminal for
every test. That breaks the EFI tests on aarch64-linux, and it leaves
GRUB's cursor/clear escape sequences in the captured console:

- GRUB's own "serial" terminal (8250/16550 COM ports) only exists on
  x86. On EFI, GRUB exposes the platform serial via the EFI SerialIO
  protocol as the terminfo terminal "serial_efi0", which EDK2 routes to
  the serial port the test driver reads. Use it in grub/efi.nix and the
  EFI installer tests; the non-EFI tests keep using the x86-only
  "serial" terminal.

- Use the "dumb" terminfo type so GRUB emits the menu as plain
  sequential text without cursor-address or clear-screen escape
  sequences, keeping the captured console log linear and readable.

- Attach the os-prober test to grub2's passthru.tests, so it is run
  whenever GRUB changes.

Assisted-by: opencode (DeepSeek v4 Flash)
---
 nixos/tests/grub/basic.nix           |  6 ++++--
 nixos/tests/grub/efi.nix             | 10 +++++++++-
 nixos/tests/grub/hashed-password.nix |  6 ++++--
 nixos/tests/grub/mirrored-boots.nix  |  5 ++++-
 nixos/tests/installer.nix            | 14 +++++++++++++-
 pkgs/by-name/gr/grub2/package.nix    |  1 +
 6 files changed, 35 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/grub/basic.nix b/nixos/tests/grub/basic.nix
index 697681b1dc45..8d40e852cd0d 100644
--- a/nixos/tests/grub/basic.nix
+++ b/nixos/tests/grub/basic.nix
@@ -16,8 +16,10 @@
         enable = true;
         users.alice.password = "supersecret";
 
-        # OCR is not accurate enough
-        extraConfig = "serial; terminal_output serial";
+        # OCR is not accurate enough. Use GRUB's own serial terminal and the
+        # "dumb" terminfo type so the menu is emitted as plain sequential text
+        # without cursor-address or clear-screen escape sequences.
+        extraConfig = "serial; terminal_output serial; terminfo serial dumb";
       };
     };
 
diff --git a/nixos/tests/grub/efi.nix b/nixos/tests/grub/efi.nix
index 953548bb24bb..308d116af2a9 100644
--- a/nixos/tests/grub/efi.nix
+++ b/nixos/tests/grub/efi.nix
@@ -22,7 +22,15 @@
 
         # Read GRUB from the serial console so its output can be matched
         # deterministically with wait_for_console_text, rather than via OCR.
-        extraConfig = "serial; terminal_output serial";
+        #
+        # GRUB's own "serial" terminal (8250/16550 COM ports) only exists on
+        # x86. On EFI, GRUB exposes the platform serial via the EFI SerialIO
+        # protocol as the terminfo terminal "serial_efi0", which EDK2 routes
+        # to the serial port the test reads; this works on both x86_64 and
+        # aarch64. We switch it to the "dumb" terminfo type so GRUB emits
+        # plain sequential text without cursor-address or clear-screen escape
+        # sequences, keeping the console log linear and readable.
+        extraConfig = "terminal_output serial_efi0; terminfo serial_efi0 dumb";
       };
       boot.loader.efi.canTouchEfiVariables = true;
     };
diff --git a/nixos/tests/grub/hashed-password.nix b/nixos/tests/grub/hashed-password.nix
index 191468f8b69a..b89d3295623d 100644
--- a/nixos/tests/grub/hashed-password.nix
+++ b/nixos/tests/grub/hashed-password.nix
@@ -30,8 +30,10 @@
 
         # Read GRUB from the serial console so its output can be matched
         # deterministically; OCR would work but is flakier, which matters for
-        # the multi-step interactive login exercised below.
-        extraConfig = "serial; terminal_output serial";
+        # the multi-step interactive login exercised below. Use the "dumb"
+        # terminfo type so the menu is emitted as plain sequential text
+        # without cursor-address or clear-screen escape sequences.
+        extraConfig = "serial; terminal_output serial; terminfo serial dumb";
       };
     };
 
diff --git a/nixos/tests/grub/mirrored-boots.nix b/nixos/tests/grub/mirrored-boots.nix
index f3059bf675bc..dbf357967d17 100644
--- a/nixos/tests/grub/mirrored-boots.nix
+++ b/nixos/tests/grub/mirrored-boots.nix
@@ -31,7 +31,10 @@
 
         # Read GRUB from the serial console so its output can be matched
         # deterministically with wait_for_console_text, rather than via OCR.
-        extraConfig = "serial; terminal_output serial";
+        # Use the "dumb" terminfo type so the menu is emitted as plain
+        # sequential text without cursor-address or clear-screen escape
+        # sequences.
+        extraConfig = "serial; terminal_output serial; terminfo serial dumb";
       };
     };
 
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index c3319c00dcc1..6e176c7935c5 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -46,7 +46,19 @@ let
         boot.initrd.systemd.enable = ${boolToString systemdStage1};
 
         ${optionalString (bootLoader == "grub") ''
-          boot.loader.grub.extraConfig = "serial; terminal_output serial";
+          # Read GRUB from the serial console so its output can be matched
+          # deterministically with wait_for_console_text. GRUB's own "serial"
+          # terminal (8250/16550 COM ports) only exists on x86; on EFI, GRUB
+          # exposes the platform serial via the EFI SerialIO protocol as the
+          # terminfo terminal "serial_efi0", which EDK2 routes to the serial
+          # port. Use the "dumb" terminfo type so the menu is emitted as
+          # plain sequential text without cursor-address or clear-screen
+          # escape sequences.
+          boot.loader.grub.extraConfig =
+            if grubUseEfi then
+              "terminal_output serial_efi0; terminfo serial_efi0 dumb"
+            else
+              "serial; terminal_output serial; terminfo serial dumb";
           ${
             if grubUseEfi then
               ''
diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
index 6ab78b82c4eb..0e4403df8c57 100644
--- a/pkgs/by-name/gr/grub2/package.nix
+++ b/pkgs/by-name/gr/grub2/package.nix
@@ -333,6 +333,7 @@ stdenv.mkDerivation rec {
     nixos-install-simple = nixosTests.installer.simple;
     nixos-install-grub-uefi = nixosTests.installer.simpleUefiGrub;
     nixos-install-grub-uefi-spec = nixosTests.installer.simpleUefiGrubSpecialisation;
+    nixos-os-prober = nixosTests.os-prober;
   };
 
   meta = {
