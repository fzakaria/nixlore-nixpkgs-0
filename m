From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/autofs: init
Date: Mon, 14 Sep 2026 07:18:12 +0000
Message-ID: <563118.patch.930a1eae22c3@nixpkgs.nixlore.dev>
In-Reply-To: <563118@nixpkgs.nixlore.dev>
References: <563118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563118/commits/930a1eae22c3c67d181fc1dbfce99d9138633b15
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/autofs.nix              | 40 +++++++++++++++++++++++++++++
 pkgs/by-name/au/autofs5/package.nix |  3 +++
 3 files changed, 44 insertions(+)
 create mode 100644 nixos/tests/autofs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f62042715f11..64c660c514bd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -305,6 +305,7 @@ in
   authelia = runTest ./authelia.nix;
   auto-cpufreq = runTest ./auto-cpufreq.nix;
   autobrr = runTest ./autobrr.nix;
+  autofs = runTest ./autofs.nix;
   autopush-rs = runTest ./autopush-rs.nix;
   autosuspend = runTest ./autosuspend.nix;
   avahi = runTest {
diff --git a/nixos/tests/autofs.nix b/nixos/tests/autofs.nix
new file mode 100644
index 000000000000..2c6af12a15d0
--- /dev/null
+++ b/nixos/tests/autofs.nix
@@ -0,0 +1,40 @@
+{ lib, pkgs, ... }:
+let
+  sourceDir = "/srv/autofs-source";
+  mountBase = "/auto";
+  mountName = "share";
+  fileName = "hello.txt";
+  fileContent = "Hello from autofs test!";
+in
+{
+  name = "autofs";
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
+  nodes.machine = {
+    systemd.tmpfiles.settings."10-autofs-test" = {
+      ${sourceDir}.d.mode = "0755";
+      "${sourceDir}/${fileName}".f = {
+        mode = "0644";
+        argument = fileContent;
+      };
+    };
+
+    services.autofs = {
+      enable = true;
+      debug = true;
+      autoMaster = ''
+        ${mountBase} file:${pkgs.writeText "auto.share" ''
+          ${mountName} -fstype=bind :${sourceDir}
+        ''}
+      '';
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("autofs.service")
+    assert "${fileContent}" in machine.succeed("cat ${mountBase}/${mountName}/${fileName}")
+    machine.wait_until_succeeds(
+        "journalctl --grep 'mounted ${sourceDir} type bind on ${mountBase}/${mountName}'"
+    )
+  '';
+}
diff --git a/pkgs/by-name/au/autofs5/package.nix b/pkgs/by-name/au/autofs5/package.nix
index c5d115d83185..265f38a68b17 100644
--- a/pkgs/by-name/au/autofs5/package.nix
+++ b/pkgs/by-name/au/autofs5/package.nix
@@ -21,6 +21,7 @@
   pkgconf,
   fetchpatch,
   libnsl,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -92,6 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
     libnsl.dev
   ];
 
+  passthru.tests.nixos = nixosTests.autofs;
+
   meta = {
     description = "Kernel-based automounter";
     mainProgram = "automount";
