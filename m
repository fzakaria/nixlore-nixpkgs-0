From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nspawn: allow `specialisation`
Date: Fri, 19 Jun 2026 21:43:10 +0000
Message-ID: <533439.patch.a7442b6929ee@nixpkgs.nixlore.dev>
In-Reply-To: <533439@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439/commits/a7442b6929eeb08ec0261a9eb7abd539b16e9064
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables use of specialisations in the nspawn test driver, now that the
operations they could not perform for this have been skipped.

Assisted-by: Claude:claude-opus-4-8

Signed-off-by: cinereal <cinereal@riseup.net>
---
 .../development/writing-nixos-tests.section.md      |  2 --
 .../virtualisation/nspawn-container/default.nix     |  8 --------
 nixos/tests/nspawn-activation.nix                   | 13 +++++++++++--
 3 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 407e3df3fe22..364d56ff22cf 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -146,8 +146,6 @@ Some advantages of virtual machines over containers are:
   (kernel modules, etc.).
 - Virtual machines support testing graphical applications on X11.
 - Virtual machines allow testing NixOS modules that use systemd's namespacing options (such as `ProtectSystem=` or `MountAPIVFS=`).
-- Virtual machines allow testing [`specialisation`](options.html#opt-specialisation).
-  (Switching to a specialisation requires the creation of SUID/SGID wrappers, which is disallowed in `systemd-nspawn` within the Nix sandbox.)
 - Virtual machines allow the execution of `setuid` binaries.
 
 Refer to the sections on [QEMU virtual machines](#ssec-nixos-test-qemu-vms)
diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index 9100b580768b..21e14969000c 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -69,14 +69,6 @@ in
     boot.isNspawnContainer = true;
 
     assertions = [
-      {
-        assertion = config.specialisation == { };
-        message = ''
-          Setting 'specialisation' is disallowed for systemd-nspawn container configurations.
-          Activating a specialisation requires creating SUID wrappers (e.g., for 'sudo'),
-          which is prohibited within the Nix build sandbox where the test is run.
-        '';
-      }
       {
         # Check every interface defined in allInterfaces.
         # Containers try to create a bridge "${config.system.name}-${interfaceName}"
diff --git a/nixos/tests/nspawn-activation.nix b/nixos/tests/nspawn-activation.nix
index 57faca7fc830..45fe4f1721bf 100644
--- a/nixos/tests/nspawn-activation.nix
+++ b/nixos/tests/nspawn-activation.nix
@@ -10,8 +10,9 @@
 #   * `resolvconf.service` would run `setfacl /run/resolvconf` -- the noacl
 #     `/run` tmpfs returns ENOTSUP.
 #
-# This declares a setuid wrapper and resolvconf, then asserts a real
-# `switch-to-configuration test` exits 0 and the wrapper can be invoked.
+# This declares a setuid wrapper, resolvconf, and a specialisation, then
+# asserts a real `switch-to-configuration test` exits 0, the wrapper can be
+# invoked, and the specialisation can be switched into.
 #
 # It also asserts the fidelity gap directly: the wrapper is non-setuid and
 # cap-less here, so a test that needs real privilege escalation (setuid,
@@ -39,6 +40,11 @@
 
       # test `setfacl` on the container's noacl `/run` tmpfs
       networking.resolvconf.enable = true;
+
+      # a specialisation with a trivial config change
+      specialisation.other.configuration = {
+        environment.memoryAllocator.provider = "libc";
+      };
     };
 
   testScript =
@@ -75,5 +81,8 @@
       # real privilege escalation is out of scope here, use the QEMU driver.
       machine.succeed("! test -u /run/wrappers/bin/test-wrapper")
       machine.succeed("! getcap /run/wrappers/bin/test-wrapper | grep -q cap_")
+
+      # A specialisation can be switched into under nspawn (previously forbidden).
+      machine.succeed("/run/booted-system/specialisation/other/bin/switch-to-configuration test")
     '';
 }
