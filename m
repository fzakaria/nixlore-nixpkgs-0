From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.uradvd: init
Date: Tue, 16 Sep 2025 10:34:17 +0000
Message-ID: <443391.patch.53d9020b84be@nixpkgs.nixlore.dev>
In-Reply-To: <443391@nixpkgs.nixlore.dev>
References: <443391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443391/commits/53d9020b84bee28185ed907684d0d98a277045e0
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

introduce a help text test and two launch tests, one successful, one not.
---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/uradvd.nix             | 33 ++++++++++++++++++++++++++++++
 pkgs/by-name/ur/uradvd/package.nix |  8 ++++++++
 3 files changed, 42 insertions(+)
 create mode 100644 nixos/tests/uradvd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 93243f29082a..43ba29077eed 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1545,6 +1545,7 @@ in
   upnp.nftables = handleTest ./upnp.nix { useNftables = true; };
   uptermd = runTest ./uptermd.nix;
   uptime-kuma = runTest ./uptime-kuma.nix;
+  uradvd = runTest ./uradvd.nix;
   urn-timer = runTest ./urn-timer.nix;
   usbguard = runTest ./usbguard.nix;
   user-activation-scripts = runTest ./user-activation-scripts.nix;
diff --git a/nixos/tests/uradvd.nix b/nixos/tests/uradvd.nix
new file mode 100644
index 000000000000..73513a0c7961
--- /dev/null
+++ b/nixos/tests/uradvd.nix
@@ -0,0 +1,33 @@
+{ pkgs, ... }:
+{
+  name = "uradvd";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ aiyion ];
+  };
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.uradvd ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("default.target")
+
+    with subtest("help text does not report unexpected features"):
+        expected_help_text = ("Usage: uradvd [-h] -i <interface> -a/-p <prefix> [ -a/-p <prefix> ... ]\n"
+                              "[ --default-lifetime <seconds> ] [ --rdnss <ip> ... ]\n"
+                              "[ --valid-lifetime <seconds> ] [ --preferred-lifetime <seconds> ]\n"
+                              "[ --max-router-adv-interval <seconds> ] [ --min-router-adv-interval <seconds> ]\n"
+                             )
+        print(expected_help_text)
+        actual_help_text = machine.succeed("uradvd -h 2>&1")
+        assert actual_help_text == expected_help_text
+
+    with subtest("uradvd fails without mandatory arguments"):
+        machine.fail("uradvd")
+
+    with subtest("uradvd launches"):
+        machine.succeed("uradvd -i eth1 -p 2001:db8:1::/64 >&2 &")
+  '';
+}
diff --git a/pkgs/by-name/ur/uradvd/package.nix b/pkgs/by-name/ur/uradvd/package.nix
index a1f22521d654..d4da0ba0901d 100644
--- a/pkgs/by-name/ur/uradvd/package.nix
+++ b/pkgs/by-name/ur/uradvd/package.nix
@@ -2,6 +2,8 @@
   stdenv,
   lib,
   fetchFromGitHub,
+
+  nixosTests,
 }:
 
 stdenv.mkDerivation {
@@ -31,4 +33,10 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ aiyion ];
     mainProgram = "uradvd";
   };
+
+  passthru = {
+    tests = {
+      nixosTest = nixosTests.uradvd;
+    };
+  };
 }
