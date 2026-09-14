From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/cron: init
Date: Mon, 14 Sep 2026 11:48:16 +0000
Message-ID: <563183.patch.93b03b59e116@nixpkgs.nixlore.dev>
In-Reply-To: <563183@nixpkgs.nixlore.dev>
References: <563183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563183/commits/93b03b59e1166bd03ea3efe2af763127e9e6eada
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/cron.nix                 | 27 +++++++++++++++++++++++++++
 pkgs/by-name/is/isc-cron/package.nix |  3 +++
 3 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/cron.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a02c12f93e92..52ccf31d427b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -526,6 +526,7 @@ in
   };
   cri-o = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./cri-o.nix;
   croc = runTest ./croc.nix;
+  cron = runTest ./cron.nix;
   cross-seed = runTest ./cross-seed.nix;
   cryptpad = runTest ./cryptpad.nix;
   cups-pdf = runTest ./cups-pdf.nix;
diff --git a/nixos/tests/cron.nix b/nixos/tests/cron.nix
new file mode 100644
index 000000000000..84ffff6208e3
--- /dev/null
+++ b/nixos/tests/cron.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+{
+  name = "cron";
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
+  nodes.machine = {
+    imports = [ ./common/user-account.nix ];
+
+    services.postfix.enable = true;
+
+    services.cron = {
+      enable = true;
+      mailto = "alice";
+      systemCronJobs = [
+        "* * * * * root touch /tmp/cron-executed; echo cron-mail-marker"
+      ];
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("cron.service")
+    machine.wait_for_unit("postfix.service")
+
+    machine.wait_until_succeeds("test -e /tmp/cron-executed")
+    machine.wait_until_succeeds("grep -qr cron-mail-marker /var/spool/mail/alice/new")
+  '';
+}
diff --git a/pkgs/by-name/is/isc-cron/package.nix b/pkgs/by-name/is/isc-cron/package.nix
index 21409812255b..7daae061fa1a 100644
--- a/pkgs/by-name/is/isc-cron/package.nix
+++ b/pkgs/by-name/is/isc-cron/package.nix
@@ -6,6 +6,7 @@
   replaceVars,
   vim,
   sendmailPath ? "/usr/sbin/sendmail",
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/{{,s}bin,share/man/man{1,5,8}}
   '';
 
+  passthru.tests.nixos = nixosTests.cron;
+
   meta = {
     homepage = "https://ftp.isc.org/isc/cron/";
     description = "Daemon for running commands at specific times";
