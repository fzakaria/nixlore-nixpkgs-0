From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixosTests.dovecot_2_3: add
Date: Mon, 09 Feb 2026 09:59:57 +0000
Message-ID: <488676.patch.42df09eb090f@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676/commits/42df09eb090fc890123ed249b0f68cc7b88fc3b0
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  9 ++++++++-
 nixos/tests/dovecot.nix   | 13 +++++++++----
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cd7d3b61325c..1a2c66fe308b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -493,7 +493,14 @@ in
   dokuwiki = runTest ./dokuwiki.nix;
   dolibarr = runTest ./dolibarr.nix;
   domination = runTest ./domination.nix;
-  dovecot = runTest ./dovecot.nix;
+  dovecot = runTest {
+    imports = [ ./dovecot.nix ];
+    _module.args.dovecot = pkgs: pkgs.dovecot;
+  };
+  dovecot_2_3 = runTest {
+    imports = [ ./dovecot.nix ];
+    _module.args.dovecot = pkgs: pkgs.dovecot_2_3;
+  };
   draupnir = runTest ./matrix/draupnir.nix;
   drawterm = discoverTests (import ./drawterm.nix);
   drbd = runTest ./drbd.nix;
diff --git a/nixos/tests/dovecot.nix b/nixos/tests/dovecot.nix
index a600ad15f7c0..0ab54211b035 100644
--- a/nixos/tests/dovecot.nix
+++ b/nixos/tests/dovecot.nix
@@ -1,16 +1,21 @@
+{
+  dovecot,
+  ...
+}:
 {
   name = "dovecot";
 
   nodes.machine =
-    { config, pkgs, ... }:
+    { pkgs, ... }:
     let
-      dovecot = config.services.dovecot2.package;
+      dovecot' = dovecot pkgs;
     in
     {
       imports = [ common/user-account.nix ];
       services.postfix.enable = true;
       services.dovecot2 = {
         enable = true;
+        package = dovecot';
         protocols = [
           "imap"
           "pop3"
@@ -34,7 +39,7 @@
           sendTestMailViaDeliveryAgent = pkgs.writeScriptBin "send-lda" ''
             #!${pkgs.runtimeShell}
 
-            exec ${dovecot}/libexec/dovecot/deliver -d bob <<MAIL
+            exec ${dovecot'}/libexec/dovecot/deliver -d bob <<MAIL
             From: root@localhost
             To: bob@localhost
             Subject: Something else...
@@ -77,7 +82,7 @@
 
         in
         [
-          dovecot.passthru.dovecot_pigeonhole
+          dovecot'.passthru.dovecot_pigeonhole
           sendTestMail
           sendTestMailViaDeliveryAgent
           testImap
