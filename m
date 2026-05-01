From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] thunderbird-appointment: formatting
Date: Fri, 01 May 2026 22:23:36 +0000
Message-ID: <515641.patch.c6f8e2133917@nixpkgs.nixlore.dev>
In-Reply-To: <515641@nixpkgs.nixlore.dev>
References: <515641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515641/commits/c6f8e2133917edc59fa523374b28854b55a1b204
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 nixos/modules/module-list.nix                 |  2 +-
 nixos/tests/all-tests.nix                     |  2 +-
 .../web-apps/thunderbird-appointment.nix      | 49 +++++++++----------
 .../th/thunderbird-appointment/package.nix    |  2 +-
 4 files changed, 26 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e8aaef2c0b77..c08feb59db3c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1776,7 +1776,6 @@
   ./services/web-apps/lasuite-docs.nix
   ./services/web-apps/lasuite-drive.nix
   ./services/web-apps/lasuite-meet.nix
-  ./services/web-apps/thunderbird-appointment.nix
   ./services/web-apps/lauti.nix
   ./services/web-apps/lemmy.nix
   ./services/web-apps/librechat.nix
@@ -1874,6 +1873,7 @@
   ./services/web-apps/suwayomi-server.nix
   ./services/web-apps/szurubooru.nix
   ./services/web-apps/tabbyapi.nix
+  ./services/web-apps/thunderbird-appointment.nix
   ./services/web-apps/tranquil-pds.nix
   ./services/web-apps/trilium.nix
   ./services/web-apps/tt-rss.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a507a871bda2..9b62333bd3bb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1549,7 +1549,6 @@ in
   prefect = runTest ./prefect.nix;
   pretalx = runTest ./web-apps/pretalx.nix;
   pretix = runTest ./web-apps/pretix.nix;
-  thunderbird-appointment = runTest ./web-apps/thunderbird-appointment.nix;
   printing-service = runTest {
     imports = [ ./printing.nix ];
     _module.args.testName = "printing-service";
@@ -1928,6 +1927,7 @@ in
   test-containers-bittorrent = runTest ./test-containers-bittorrent.nix;
   thanos = runTest ./thanos.nix;
   thelounge = runTest ./thelounge.nix;
+  thunderbird-appointment = runTest ./web-apps/thunderbird-appointment.nix;
   tiddlywiki = runTest ./tiddlywiki.nix;
   tigervnc = handleTest ./tigervnc.nix { };
   tika = runTest ./tika.nix;
diff --git a/nixos/tests/web-apps/thunderbird-appointment.nix b/nixos/tests/web-apps/thunderbird-appointment.nix
index 56fea1f1d72f..b15a25e43e09 100644
--- a/nixos/tests/web-apps/thunderbird-appointment.nix
+++ b/nixos/tests/web-apps/thunderbird-appointment.nix
@@ -1,26 +1,20 @@
-import ./make-test-python.nix (
-  { lib, ... }:
-  {
-    name = "thunderbird-appointment";
-    meta.maintainers = with lib.maintainers; [ ];
-
-    nodes.machine =
-      { config, pkgs, ... }:
-      {
-        services.thunderbird-appointment = {
-          enable = true;
-          nginx.enable = false; # test without nginx for simplicity
-          settings = {
-            allowFirstTimeRegister = true;
-            secretKey = "test-secret-for-nixos-test-do-not-use-in-prod";
-            dbUrl = "sqlite:////var/lib/thunderbird-appointment/test.db"; # use sqlite for faster test
-          };
-          database.createLocally = false;
-          redis.createLocally = true;
-        };
-
-        # Allow first-time setup
-        environment.variables.APP_ALLOW_FIRST_TIME_REGISTER = "True";
+{ lib, ... }:
+
+{
+  name = "thunderbird-appointment";
+  meta.maintainers = with lib.maintainers; [ philocalyst ];
+
+  nodes.machine = {
+    virtualisation.memorySize = 2048;
+
+    services.thunderbird-appointment = {
+      enable = true;
+      dataDir = "/srv/thunderbird-appointment-state";
+      # A domain is always required, but we skip the nginx
+      # vhost here as the test needs no ACME/DNS!
+      nginx = {
+        enable = false;
+        domain = "appointment.example.com";
       };
       database.createLocally = true;
       redis.createLocally = true;
@@ -37,10 +31,13 @@ import ./make-test-python.nix (
     machine.wait_for_unit("thunderbird-appointment-worker.service")
 
     with subtest("secrets are generated with strict permissions"):
-        machine.succeed("test -f /var/lib/thunderbird-appointment/secrets.env")
-        machine.succeed("test $(stat -c %a /var/lib/thunderbird-appointment/secrets.env) = 600")
+        machine.succeed("test -d /srv/thunderbird-appointment-state")
+        machine.succeed("test $(stat -c %a /srv/thunderbird-appointment-state) = 750")
+        machine.succeed("test $(stat -c %U:%G /srv/thunderbird-appointment-state) = thunderbird-appointment:thunderbird-appointment")
+        machine.succeed("test -f /srv/thunderbird-appointment-state/secrets.env")
+        machine.succeed("test $(stat -c %a /srv/thunderbird-appointment-state/secrets.env) = 600")
         for key in ["SESSION_SECRET", "JWT_SECRET", "CSRF_SECRET", "SIGNED_SECRET", "DB_SECRET"]:
-            machine.succeed(f"grep -q '^{key}=.' /var/lib/thunderbird-appointment/secrets.env")
+            machine.succeed(f"grep -q '^{key}=.' /srv/thunderbird-appointment-state/secrets.env")
 
     with subtest("migrations ran against PostgreSQL"):
         # `run-command main update-db` stamps the alembic head on a fresh DB.
diff --git a/pkgs/by-name/th/thunderbird-appointment/package.nix b/pkgs/by-name/th/thunderbird-appointment/package.nix
index f453a3398887..5a91f9000891 100644
--- a/pkgs/by-name/th/thunderbird-appointment/package.nix
+++ b/pkgs/by-name/th/thunderbird-appointment/package.nix
@@ -127,7 +127,7 @@ python3.pkgs.buildPythonApplication {
     description = "Thunderbird Appointment - Invite others to grab times on your calendar";
     homepage = "https://github.com/thunderbird/appointment";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ ];
+    maintainers = [ ];
     platforms = platforms.unix;
     mainProgram = "run-command";
   };
