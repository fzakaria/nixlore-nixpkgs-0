From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nyxt: init
Date: Wed, 23 Jul 2025 23:53:46 +0000
Message-ID: <427912.patch.1522cd7cacac@nixpkgs.nixlore.dev>
In-Reply-To: <427912@nixpkgs.nixlore.dev>
References: <427912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427912/commits/1522cd7cacac0fcc00aadea07a82a7ab57fb9222
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nyxt.nix                          | 35 +++++++++++++++++++
 .../networking/browsers/nyxt/default.nix      |  2 ++
 3 files changed, 38 insertions(+)
 create mode 100644 nixos/tests/nyxt.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9bf8c982c8a7..c2fc33f19301 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1077,6 +1077,7 @@ in
   ntpd-rs = runTest ./ntpd-rs.nix;
   nvidia-container-toolkit = runTest ./nvidia-container-toolkit.nix;
   nvmetcfg = runTest ./nvmetcfg.nix;
+  nyxt = runTest ./nyxt.nix;
   nzbget = runTest ./nzbget.nix;
   nzbhydra2 = runTest ./nzbhydra2.nix;
   ocis = runTest ./ocis.nix;
diff --git a/nixos/tests/nyxt.nix b/nixos/tests/nyxt.nix
new file mode 100644
index 000000000000..b0e89a491774
--- /dev/null
+++ b/nixos/tests/nyxt.nix
@@ -0,0 +1,35 @@
+{
+  pkgs,
+  lib,
+  ...
+}:
+{
+  name = "nyxt";
+
+  meta.maintainers = with lib.maintainers; [ ethancedwards8 ];
+
+  nodes.machine = {
+    imports = [
+      # sets up x11 with autologin
+      ./common/x11.nix
+    ];
+
+    environment.systemPackages = with pkgs; [ nyxt ];
+
+    # not enough memory for the allocation
+    virtualisation.memorySize = 2048;
+  };
+
+  enableOCR = true;
+
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
+      machine.wait_for_x()
+
+      with subtest("Wait until Nyxt has finished loading the Valgrind docs page"):
+        machine.execute("xterm -e 'nyxt file://${pkgs.valgrind.doc}/share/doc/valgrind/html/index.html' >&2 &");
+        machine.wait_for_window("nyxt")
+    '';
+}
diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
index d8817dccddbf..82e6f0ff6469 100644
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ b/pkgs/applications/networking/browsers/nyxt/default.nix
@@ -28,6 +28,7 @@
   xclip,
   wl-clipboard,
   nix-update-script,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -104,6 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
     updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) nyxt; };
   };
 
   meta = with lib; {
