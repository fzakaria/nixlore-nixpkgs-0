From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openrgb: add option to set the host ip
Date: Wed, 02 Dec 2026 22:32:29 +0000
Message-ID: <596836.patch.11bd6fe08aa7@nixpkgs.nixlore.dev>
In-Reply-To: <596836@nixpkgs.nixlore.dev>
References: <596836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596836/commits/11bd6fe08aa7b54406789ace3d702f6e940882eb
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/openrgb.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/hardware/openrgb.nix b/nixos/modules/services/hardware/openrgb.nix
index 09b9d06201e6..7a11407bb3e8 100644
--- a/nixos/modules/services/hardware/openrgb.nix
+++ b/nixos/modules/services/hardware/openrgb.nix
@@ -35,10 +35,17 @@ in
       description = "CPU family of motherboard. Allows for addition motherboard i2c support.";
     };
 
-    server.port = lib.mkOption {
-      type = lib.types.port;
-      default = 6742;
-      description = "Set server port of openrgb.";
+    server = {
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 6742;
+        description = "Set server port of openrgb.";
+      };
+      host = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = "The ip the openrgb server should listen on.";
+      };
     };
 
     startupProfile = lib.mkOption {
@@ -75,6 +82,8 @@ in
             "--server"
             "--server-port"
             cfg.server.port
+            "--server-host"
+            cfg.server.host
           ]
           ++ lib.optionals (lib.isString cfg.startupProfile) [
             "--profile"
