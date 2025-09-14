From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixosTests.switchTest: assert automount units are handled appropriately
Date: Sun, 14 Sep 2025 21:07:58 +0000
Message-ID: <443001.patch.fe6a73c0f7f2@nixpkgs.nixlore.dev>
In-Reply-To: <443001@nixpkgs.nixlore.dev>
References: <443001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443001/commits/fe6a73c0f7f29e3f6ae0bf791111e0674a4f82d1
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 97ccc131224c..c01dbc90ec7a 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -91,6 +91,14 @@ in
             virtualisation.fileSystems."/".device = lib.mkForce "auto";
           };
 
+          automount.configuration = {
+            virtualisation.fileSystems."/testauto" = {
+              device = "tmpfs";
+              fsType = "tmpfs";
+              options = [ "x-systemd.automount" ];
+            };
+          };
+
           swap.configuration.swapDevices = lib.mkVMOverride [
             {
               device = "/swapfile";
@@ -837,9 +845,21 @@ in
           assert_lacks(out, "\nrestarting the following units:")
           assert_lacks(out, "\nstarting the following units:")
           assert_lacks(out, "the following new units were started:")
+          # add an automount
+          out = switch_to_specialisation("${machine}", "automount")
+          assert_lacks(out, "stopping the following units:")
+          assert_lacks(out, "\nrestarting the following units:")
+          assert_lacks(out, "\nstarting the following units:")
+          assert_contains(out, "the following new units were started: testauto.automount\n")
+          # remove the automount
+          out = switch_to_specialisation("${machine}", "")
+          assert_contains(out, "stopping the following units: testauto.automount\n")
+          assert_lacks(out, "reloading the following units:")
+          assert_lacks(out, "\nrestarting the following units:")
+          assert_lacks(out, "\nstarting the following units:")
+          assert_lacks(out, "the following new units were started:")
 
       with subtest("swaps"):
-          switch_to_specialisation("${machine}", "")
           # add a swap
           out = switch_to_specialisation("${machine}", "swap")
           assert_lacks(out, "stopping the following units:")
