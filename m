From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/versitygw: escape object root in tmpfiles
Date: Thu, 26 Nov 2026 21:54:02 +0000
Message-ID: <593874.patch.41262e8920e9@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/41262e8920e9a99405d1273f93a8074d2f465b4d
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-terra)
---
 nixos/modules/services/web-servers/versitygw.nix | 9 +++++----
 nixos/tests/versitygw.nix                        | 2 +-
 pkgs/by-name/ve/versitygw/test-module.nix        | 8 ++++++++
 3 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-servers/versitygw.nix b/nixos/modules/services/web-servers/versitygw.nix
index 5e3a9d49a990..cc0d0d778579 100644
--- a/nixos/modules/services/web-servers/versitygw.nix
+++ b/nixos/modules/services/web-servers/versitygw.nix
@@ -134,10 +134,11 @@ in
     };
     users.groups = lib.mkIf (cfg.group == "versitygw") { versitygw = { }; };
 
-    systemd.tmpfiles.settings."10-versitygw".${cfg.rootDirectory}.d = {
-      inherit (cfg) user group;
-      mode = "0750";
-    };
+    systemd.tmpfiles.rules = [
+      "d ${
+        builtins.toJSON (lib.replaceStrings [ "%" ] [ "%%" ] cfg.rootDirectory)
+      } 0750 ${cfg.user} ${cfg.group} - -"
+    ];
 
     systemd.services.versitygw = {
       description = "Versity S3 Gateway";
diff --git a/nixos/tests/versitygw.nix b/nixos/tests/versitygw.nix
index 5db511698ece..8cc0d6e21e98 100644
--- a/nixos/tests/versitygw.nix
+++ b/nixos/tests/versitygw.nix
@@ -118,7 +118,7 @@ in
     virtualisation.memorySize = 1024;
     services.versitygw = {
       enable = true;
-      rootDirectory = "/srv/versitygw";
+      rootDirectory = "/srv/s3-%m's data";
       environmentFile = "/run/versitygw-test/root.env";
       settings = {
         VGW_PORT = "127.0.0.1:7070";
diff --git a/pkgs/by-name/ve/versitygw/test-module.nix b/pkgs/by-name/ve/versitygw/test-module.nix
index 3a1482f49217..75c3c64d1932 100644
--- a/pkgs/by-name/ve/versitygw/test-module.nix
+++ b/pkgs/by-name/ve/versitygw/test-module.nix
@@ -26,6 +26,11 @@ let
       };
     };
   };
+  unusualPath = evaluate {
+    services.versitygw = service // {
+      rootDirectory = "/srv/s3-%m's data";
+    };
+  };
   failures =
     settings:
     lib.filter (assertion: !assertion.assertion && lib.hasPrefix "services.versitygw" assertion.message)
@@ -41,6 +46,9 @@ assert valid.systemd.services.versitygw.environment.VGW_QUIET == "true";
 assert valid.systemd.services.versitygw.environment.VGW_MAX_CONNECTIONS == "100";
 assert !(valid.systemd.services.versitygw.environment ? VGW_UNUSED);
 assert valid.networking.firewall.allowedTCPPorts == [ ];
+assert lib.any (
+  rule: rule == ''d "/srv/s3-%%m's data" 0750 versitygw versitygw - -''
+) unusualPath.systemd.tmpfiles.rules;
 assert failures { } == [ ];
 assert lib.all
   (
