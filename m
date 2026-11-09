From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polkit: open helper sandbox for per-service u2f and yubico
Date: Mon, 09 Nov 2026 14:45:11 +0000
Message-ID: <585509.patch.0872a5f84bc2@nixpkgs.nixlore.dev>
In-Reply-To: <585509@nixpkgs.nixlore.dev>
References: <585509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585509/commits/0872a5f84bc2c1f47a38335a9999f9f374ecaee8
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow polkit-1's PAM stack instead of the global enables, so enabling
u2f or yubico only for polkit-1 reaches /dev/hidraw*.

Assisted-by: DeepSeek Harness (claude-opus-5-5)
---
 .../manual/release-notes/rl-2611.section.md   |  4 +++
 nixos/modules/security/polkit.nix             |  5 +--
 nixos/tests/pam/pam-u2f-polkit.nix            | 33 +++++++++++++++----
 3 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index de00adf22235..b4a58a0f4cbd 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -668,6 +668,10 @@ The above example can be migrated via the following structured code block:
 
 - `security.polkit.settings` added for RFC42 style configuration of the polkitd daemon.
 
+- `security.polkit` now opens the `polkit-agent-helper@` sandbox for U2F and Yubico devices when `security.pam.services.polkit-1.u2f.enable` or `security.pam.services.polkit-1.yubicoAuth` is set.
+  It previously followed the global `security.pam.u2f.enable` and `security.pam.yubico.enable`.
+  The per-service options default to the global ones, so only configurations that disable them for `polkit-1` see a change.
+
 - `boot.supportedFilesystems.ntfs` installs `ntfsprogs-plus` instead of `ntfs3g` on kernel version 7.1 and later, unless `boot.supportedFilesystems.ntfs-3g` is explicitly enabled.
 
 - `services.i2pd` has been refactored to take [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-compliant `settings`. In order to migrate, you will need to move existing config under `settings` and rename them in accordance with the [upstream config format](https://docs.i2pd.website/en/latest/user-guide/configuration/#available-options). In addition, `inTunnels` and `outTunnels` needs to be renamed to `serverTunnels` and `clientTunnels` respectively.
diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index 841554ab5729..283caea157d5 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -16,6 +16,7 @@ let
     ;
 
   cfg = config.security.polkit;
+  pamService = config.security.pam.services.polkit-1;
 
   iniFmt = pkgs.formats.ini { };
 in
@@ -140,7 +141,7 @@ in
       # The upstream unit uses PrivateDevices=yes and ProtectHome=yes,
       # which prevents PAM modules from accessing hardware (e.g. FIDO
       # tokens via /dev/hidraw*) or reading key files from home directories.
-      (mkIf config.security.pam.u2f.enable {
+      (mkIf pamService.u2f.enable {
         # Override upstream PrivateDevices=yes to allow access to /dev/hidraw*
         PrivateDevices = false;
         DeviceAllow = [
@@ -151,7 +152,7 @@ in
         # ~/.config/Yubico/u2f_keys (the default key file location)
         ProtectHome = "read-only";
       })
-      (mkIf config.security.pam.yubico.enable {
+      (mkIf pamService.yubicoAuth {
         # Override upstream PrivateDevices=yes to allow access to /dev/hidraw*
         PrivateDevices = false;
         DeviceAllow = [ "char-hidraw rw" ];
diff --git a/nixos/tests/pam/pam-u2f-polkit.nix b/nixos/tests/pam/pam-u2f-polkit.nix
index 0db4d0b1b578..0fcc6382c819 100644
--- a/nixos/tests/pam/pam-u2f-polkit.nix
+++ b/nixos/tests/pam/pam-u2f-polkit.nix
@@ -5,7 +5,7 @@
 
   qemu.package = hostPkgs.qemu_test.override { u2fEmuSupport = true; };
 
-  nodes.machine =
+  nodes.globalU2f =
     { pkgs, ... }:
     {
       virtualisation.qemu.options = [
@@ -22,13 +22,24 @@
       ];
     };
 
+  nodes.polkitU2f = {
+    security.polkit.enable = true;
+    security.pam.services.polkit-1.u2f.enable = true;
+  };
+
+  nodes.globalU2fPolkitOff = {
+    security.polkit.enable = true;
+    security.pam.u2f.enable = true;
+    security.pam.services.polkit-1.u2f.enable = false;
+  };
+
   testScript = ''
-    machine.wait_for_unit("multi-user.target")
+    globalU2f.wait_for_unit("multi-user.target")
 
     # The upstream polkit-agent-helper@.service has PrivateDevices=yes and
     # DevicePolicy=strict with only /dev/null allowed. This blocks hidraw.
     # Verify that: run a command under the upstream defaults and show it fails.
-    machine.fail(
+    globalU2f.fail(
         "systemd-run --wait --pipe "
         "--property=PrivateDevices=yes "
         "--property=DevicePolicy=strict "
@@ -38,14 +49,14 @@
 
     # The PR overrides PrivateDevices=no and adds DeviceAllow for hidraw.
     # Verify that the actual polkit-agent-helper@ unit got these overrides.
-    props = machine.succeed("systemctl show polkit-agent-helper@dummy.service")
+    props = globalU2f.succeed("systemctl show polkit-agent-helper@dummy.service")
     assert "PrivateDevices=no" in props, f"Expected PrivateDevices=no, got: {props}"
     assert "ProtectHome=read-only" in props, f"Expected ProtectHome=read-only, got: {props}"
 
     # Run fido2-token under the same constraints as the fixed service.
     # This proves the device is not just visible but actually usable
     # inside the polkit-agent-helper@ sandbox.
-    machine.succeed(
+    globalU2f.succeed(
         "systemd-run --wait --pipe "
         "--property=PrivateDevices=no "
         "--property=DevicePolicy=strict "
@@ -76,7 +87,7 @@
 
     # Also verify that pamu2fcfg can register a credential inside the sandbox
     # (needs hidraw + urandom access)
-    machine.succeed(
+    globalU2f.succeed(
         "systemd-run --wait --pipe "
         "--property=PrivateDevices=no "
         "--property=DevicePolicy=strict "
@@ -86,5 +97,15 @@
         "--property=ProtectHome=read-only "
         "pamu2fcfg"
     )
+
+    polkitU2f.wait_for_unit("multi-user.target")
+    props = polkitU2f.succeed("systemctl show polkit-agent-helper@dummy.service")
+    assert "PrivateDevices=no" in props, f"Expected PrivateDevices=no, got: {props}"
+    assert "ProtectHome=read-only" in props, f"Expected ProtectHome=read-only, got: {props}"
+
+    globalU2fPolkitOff.wait_for_unit("multi-user.target")
+    props = globalU2fPolkitOff.succeed("systemctl show polkit-agent-helper@dummy.service")
+    assert "PrivateDevices=yes" in props, f"Expected PrivateDevices=yes, got: {props}"
+    assert "ProtectHome=yes" in props, f"Expected ProtectHome=yes, got: {props}"
   '';
 }
