From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/adguardhome: write non-null config when port/host is changed
Date: Mon, 28 Sep 2026 13:25:45 +0000
Message-ID: <567875.patch.2bb9206b61a7@nixpkgs.nixlore.dev>
In-Reply-To: <567875@nixpkgs.nixlore.dev>
References: <567875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567875/commits/2bb9206b61a7ba7634861e6ac387ffeed091320a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the test in the previous commit.
---
 .../services/networking/adguardhome.nix       | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index 902a4f735b70..f7e12778e107 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -8,6 +8,9 @@ let
   cfg = config.services.adguardhome;
   settingsFormat = pkgs.formats.yaml { };
 
+  defaultHost = "0.0.0.0";
+  defaultPort = 3000;
+
   args = lib.concatStringsSep " " (
     [
       "--no-check-update"
@@ -33,6 +36,18 @@ let
             };
           }
       )
+    else if cfg.host != defaultHost || cfg.port != defaultPort then
+      if cfg.package.schema_version < 23 then
+        {
+          schema_version = cfg.package.schema_version;
+          bind_host = cfg.host;
+          bind_port = cfg.port;
+        }
+      else
+        {
+          schema_version = cfg.package.schema_version;
+          http.address = "${cfg.host}:${toString cfg.port}";
+        }
     else
       null;
 
@@ -86,7 +101,7 @@ in
     };
 
     host = lib.mkOption {
-      default = "0.0.0.0";
+      default = defaultHost;
       type = str;
       description = ''
         Host address to bind HTTP server to.
@@ -94,7 +109,7 @@ in
     };
 
     port = lib.mkOption {
-      default = 3000;
+      default = defaultPort;
       type = port;
       description = ''
         Port to serve HTTP pages on.
