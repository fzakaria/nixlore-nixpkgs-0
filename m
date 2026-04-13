From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.rss2email: fixup for new dovecot module
Date: Mon, 13 Apr 2026 17:27:51 +0000
Message-ID: <509638.patch.db2a583e7d11@nixpkgs.nixlore.dev>
In-Reply-To: <509638@nixpkgs.nixlore.dev>
References: <509638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509638/commits/db2a583e7d11082389c937adebbbbcb056c55c5c
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rss2email.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/rss2email.nix b/nixos/tests/rss2email.nix
index 490d08943734..0b3c84b315f0 100644
--- a/nixos/tests/rss2email.nix
+++ b/nixos/tests/rss2email.nix
@@ -3,7 +3,7 @@ import ./make-test-python.nix {
 
   nodes = {
     server =
-      { pkgs, ... }:
+      { config, pkgs, ... }:
       {
         imports = [ common/user-account.nix ];
         services.nginx = {
@@ -33,9 +33,14 @@ import ./make-test-python.nix {
         };
         services.dovecot2 = {
           enable = true;
-          enableImap = true;
-          mailLocation = "maildir:~/mail";
-          protocols = [ "imap" ];
+          enablePAM = true;
+          settings = {
+            dovecot_config_version = "2.4.3";
+            dovecot_storage_version = config.services.dovecot2.package.version;
+            mail_driver = "maildir";
+            mail_path = "~/mail";
+            protocols.imap = true;
+          };
         };
         environment.systemPackages =
           let
@@ -67,7 +72,7 @@ import ./make-test-python.nix {
     server.systemctl("start network-online.target")
     server.wait_for_unit("network-online.target")
     server.wait_for_unit("opensmtpd")
-    server.wait_for_unit("dovecot2")
+    server.wait_for_unit("dovecot")
     server.wait_for_unit("nginx")
     server.wait_for_unit("rss2email")
 
