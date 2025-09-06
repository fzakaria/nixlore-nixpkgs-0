From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/uptimed: add nixos test
Date: Sat, 06 Sep 2025 11:34:33 +0000
Message-ID: <440650.patch.452652c15734@nixpkgs.nixlore.dev>
In-Reply-To: <440650@nixpkgs.nixlore.dev>
References: <440650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440650/commits/452652c15734774afc67a776ae78a5916046cfb8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/uptimed.nix             | 17 +++++++++++++++++
 pkgs/by-name/up/uptimed/package.nix |  3 +++
 3 files changed, 21 insertions(+)
 create mode 100644 nixos/tests/uptimed.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 93243f29082a..2a9a173903d3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1545,6 +1545,7 @@ in
   upnp.nftables = handleTest ./upnp.nix { useNftables = true; };
   uptermd = runTest ./uptermd.nix;
   uptime-kuma = runTest ./uptime-kuma.nix;
+  uptimed = runTest ./uptimed.nix;
   urn-timer = runTest ./urn-timer.nix;
   usbguard = runTest ./usbguard.nix;
   user-activation-scripts = runTest ./user-activation-scripts.nix;
diff --git a/nixos/tests/uptimed.nix b/nixos/tests/uptimed.nix
new file mode 100644
index 000000000000..2ba2d666d2e7
--- /dev/null
+++ b/nixos/tests/uptimed.nix
@@ -0,0 +1,17 @@
+{ pkgs, lib, ... }:
+{
+  name = "uptimed";
+  meta.maintainers = with lib.maintainers; [ h7x4 ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.uptimed.enable = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("uptimed.service")
+    machine.wait_for_file("/var/lib/uptimed/records")
+    machine.succeed("uprecords")
+  '';
+}
diff --git a/pkgs/by-name/up/uptimed/package.nix b/pkgs/by-name/up/uptimed/package.nix
index c492161ddf4a..cfcf75c7e7f7 100644
--- a/pkgs/by-name/up/uptimed/package.nix
+++ b/pkgs/by-name/up/uptimed/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  nixosTests,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,6 +31,8 @@ stdenv.mkDerivation rec {
       --replace-fail '$(sysconfdir)/uptimed.conf' '/etc/uptimed/uptimed.conf'
   '';
 
+  passthru.tests.nixos = nixosTests.uptimed;
+
   meta = with lib; {
     description = "Uptime record daemon";
     longDescription = ''
