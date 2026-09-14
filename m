From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/fcron: init
Date: Mon, 14 Sep 2026 11:48:17 +0000
Message-ID: <563183.patch.5d9a2d61b3ea@nixpkgs.nixlore.dev>
In-Reply-To: <563183@nixpkgs.nixlore.dev>
References: <563183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563183/commits/5d9a2d61b3ead2df45d892eacb0364e1f76695c5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/fcron.nix             | 27 +++++++++++++++++++++++++++
 pkgs/by-name/fc/fcron/package.nix |  3 +++
 3 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/fcron.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 52ccf31d427b..c5f9eb49b5b4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -641,6 +641,7 @@ in
   fanout = runTest ./fanout.nix;
   fastnetmon-advanced = runTest ./fastnetmon-advanced.nix;
   fcitx5 = runTest ./fcitx5;
+  fcron = runTest ./fcron.nix;
   fedimintd = runTest ./fedimintd.nix;
   feishin = handleTest ./feishin { };
   ferm = runTest ./ferm.nix;
diff --git a/nixos/tests/fcron.nix b/nixos/tests/fcron.nix
new file mode 100644
index 000000000000..b40d73a1bad7
--- /dev/null
+++ b/nixos/tests/fcron.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+{
+  name = "fcron";
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
+  nodes.machine = {
+    imports = [ ./common/user-account.nix ];
+
+    services.postfix.enable = true;
+
+    services.fcron = {
+      enable = true;
+      systab = ''
+        MAILTO=alice
+        @ 5s touch /tmp/fcron-executed; echo fcron-mail-marker
+      '';
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("fcron.service")
+    machine.wait_for_unit("postfix.service")
+
+    machine.wait_until_succeeds("test -e /tmp/fcron-executed")
+    machine.wait_until_succeeds("grep -qr fcron-mail-marker /var/spool/mail/alice/new")
+  '';
+}
diff --git a/pkgs/by-name/fc/fcron/package.nix b/pkgs/by-name/fc/fcron/package.nix
index 167785d73916..56cb00b92482 100644
--- a/pkgs/by-name/fc/fcron/package.nix
+++ b/pkgs/by-name/fc/fcron/package.nix
@@ -12,6 +12,7 @@
   sendmailProgram ?
     if lib.meta.availableOn stdenv.hostPlatform busybox then "${busybox}/sbin/sendmail" else null,
   editorProgram ? if lib.meta.availableOn stdenv.hostPlatform vim then "${vim}/bin/vi" else null,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -66,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     find -type f | xargs sed -i -e 's@^\(\s\)*chown@\1:@' -e 's@^\(\s\)*chgrp@\1:@'
   '';
 
+  passthru.tests.nixos = nixosTests.fcron;
+
   meta = {
     description = "Command scheduler with extended capabilities over cron and anacron";
     homepage = "http://fcron.free.fr";
