From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixosTests.switchTest: assert switch-to-configuration ignores generated units
Date: Sun, 14 Sep 2025 21:07:55 +0000
Message-ID: <443001.patch.477b8796f9ea@nixpkgs.nixlore.dev>
In-Reply-To: <443001@nixpkgs.nixlore.dev>
References: <443001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443001/commits/477b8796f9eabe769f4a07a63731345f679416d2
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 545cbe25f167..97ccc131224c 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -627,6 +627,17 @@ in
                 (pkgs.writeText "dbus-reload-dummy" "dbus reload dummy")
               ];
             };
+
+          generators.configuration =
+            { lib, pkgs, ... }:
+            {
+              systemd.generators.simple-generator = pkgs.writeShellScript "simple-generator" ''
+                ${lib.getExe' pkgs.coreutils "cat"} >$1/simple-generated.service <<EOF
+                [Service]
+                ExecStart=${lib.getExe' pkgs.coreutils "sleep"} infinity
+                EOF
+              '';
+            };
         };
       };
 
@@ -1520,5 +1531,13 @@ in
           assert_lacks(out, "\nrestarting the following units:")
           assert_lacks(out, "\nstarting the following units:")
           assert_lacks(out, "the following new units were started:")
+
+      with subtest("generators"):
+          out = switch_to_specialisation("${machine}", "generators")
+          # The service is not started by anything, so we start it manually
+          machine.succeed("systemctl start simple-generated.service && systemctl is-active simple-generated.service")
+          out = switch_to_specialisation("${machine}", "")
+          # Assert switching to a different generation doesn't touch units created by generators
+          machine.succeed("systemctl is-active simple-generated.service")
     '';
 }
