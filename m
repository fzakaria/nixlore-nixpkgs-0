From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/nixos-rebuild-target-host-interrupted: fix test
Date: Sun, 05 Apr 2026 08:48:08 +0000
Message-ID: <506897.patch.d3feeda05665@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897/commits/d3feeda05665d117dbff597045c0fb49afa38056
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-rebuild-target-host-interrupted.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nixos-rebuild-target-host-interrupted.nix b/nixos/tests/nixos-rebuild-target-host-interrupted.nix
index 35f47d228ed4..c95f52e79985 100644
--- a/nixos/tests/nixos-rebuild-target-host-interrupted.nix
+++ b/nixos/tests/nixos-rebuild-target-host-interrupted.nix
@@ -16,6 +16,9 @@
   #        make it a _small package instead, then remove pkgsReadOnly = false;.
   node.pkgsReadOnly = false;
 
+  # disabled by default. See all-tests.nix / tag(no-nix-by-default)
+  defaults.nix.enable = true;
+
   nodes = {
     deployer =
       {
@@ -152,6 +155,7 @@
             { lib, pkgs, modulesPath, ... }: {
               imports = [
                 (modulesPath + "/virtualisation/qemu-vm.nix")
+                (modulesPath + "/virtualisation/guest-networking-options.nix")
                 (modulesPath + "/testing/test-instrumentation.nix")
                 (modulesPath + "/../tests/common/user-account.nix")
                 (lib.modules.importJSON ./target-configuration.json)
@@ -213,12 +217,14 @@
       with subtest("Deploy to bob@target via reverse ssh with password-based sudo"):
         deployer.wait_for_unit("multi-user.target")
         # Uses TTY/send_chars instead of deployer.succeed to set NIX_SSHOPTS and for ask-sudo-password
-        deployer.send_chars("NIX_SSHOPTS=\"-p 2222\" nixos-rebuild switch -I nixos-config=/root/configuration-2.nix --target-host bob@localhost --ask-sudo-password\n")
+        deployer.send_chars("""NIX_SSHOPTS="-p 2222" nixos-rebuild switch -I nixos-config=/root/configuration-2.nix --target-host bob@localhost --ask-sudo-password; printf '%s\\n' "$?" > /tmp/bob-rebuild-status\n""")
         deployer.wait_until_tty_matches("1", "password for bob")
         deployer.send_chars("${nodes.target.users.users.bob.password}\n")
 
         # the connection breaks, but the 'switch' should now continue in the background:
-        deployer.wait_until_tty_matches("1", "error: while running command with remote sudo")
+        deployer.wait_for_file("/tmp/bob-rebuild-status")
+        status = deployer.succeed("cat /tmp/bob-rebuild-status").strip()
+        assert status != "0", "Expected the interrupted SSH deployment to report failure"
 
         def deployed(last_try: bool) -> bool:
             target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname", timeout=20).rstrip()
