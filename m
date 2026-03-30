From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/onlyoffice: add package parameter
Date: Mon, 30 Mar 2026 09:04:37 +0000
Message-ID: <504934.patch.3917d1fc48b7@nixpkgs.nixlore.dev>
In-Reply-To: <504934@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934/commits/3917d1fc48b7d22181f4586b2617ad6b27265e74
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/onlyoffice.nix | 4 ++--
 nixos/tests/all-tests.nix                      | 4 +++-
 nixos/tests/onlyoffice.nix                     | 8 ++++++--
 3 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 52dba06ec9fd..a1e1e28e917f 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -277,7 +277,7 @@ in
         serviceConfig = {
           # needs to be ran wrapped in FHS for now
           # because the default config refers to many FHS paths
-          ExecStart = "${cfg.package.fhs}/bin/onlyoffice-wrapper ${cfg.package.fileconverter}/bin/fileconverter";
+          ExecStart = "${lib.getExe cfg.package.fhs} ${cfg.package.fileconverter}/bin/fileconverter";
           Group = "onlyoffice";
           Restart = "always";
           RuntimeDirectory = "onlyoffice";
@@ -371,7 +371,7 @@ in
             NODE_ENV = "production-linux";
           };
           serviceConfig = {
-            ExecStart = "${cfg.package.fhs}/bin/onlyoffice-wrapper ${cfg.package.docservice}/bin/docservice";
+            ExecStart = "${lib.getExe cfg.package.fhs} ${cfg.package.docservice}/bin/docservice";
             ExecStartPre = [ onlyoffice-prestart ];
             Group = "onlyoffice";
             Restart = "always";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 59d1f629a296..e4295ee965cb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1370,7 +1370,9 @@ in
   ombi = runTest ./ombi.nix;
   omnom = runTest ./omnom;
   oncall = runTest ./web-apps/oncall.nix;
-  onlyoffice = runTest ./onlyoffice.nix;
+  onlyoffice = runTest (import ./onlyoffice.nix { }) // {
+    passthru.override = args: runTest (import ./onlyoffice.nix args);
+  };
   open-web-calendar = runTest ./web-apps/open-web-calendar.nix;
   open-webui = runTest ./open-webui.nix;
   openafs = runTest ./openafs.nix;
diff --git a/nixos/tests/onlyoffice.nix b/nixos/tests/onlyoffice.nix
index 67e4f8505709..34186c723f4c 100644
--- a/nixos/tests/onlyoffice.nix
+++ b/nixos/tests/onlyoffice.nix
@@ -1,3 +1,6 @@
+{
+  package ? null,
+}:
 let
   port = 8000;
 in
@@ -5,7 +8,7 @@ in
   name = "onlyoffice";
 
   nodes.machine =
-    { pkgs, ... }:
+    { pkgs, lib, ... }:
     {
       services.onlyoffice = {
         enable = true;
@@ -14,7 +17,8 @@ in
         securityNonceFile = "${pkgs.writeText "nixos-test-onlyoffice-nonce.conf" ''
           set $secure_link_secret "nixostest";
         ''}";
-      };
+      }
+      // lib.optionalAttrs (package != null) { inherit package; };
 
       networking.hosts = {
         "::1" = [ "office.example.com" ];
