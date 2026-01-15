From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ytdl-sub: add readWritePaths option
Date: Thu, 15 Jan 2026 13:05:38 +0000
Message-ID: <480366.patch.64f359fbb504@nixpkgs.nixlore.dev>
In-Reply-To: <480366@nixpkgs.nixlore.dev>
References: <480366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480366/commits/64f359fbb5046f32cdaca205a430da4c3aeff1b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88ba5eddf7deed6bc531caa22f29e8cb56b7abdf)
---
 nixos/modules/services/misc/ytdl-sub.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/ytdl-sub.nix b/nixos/modules/services/misc/ytdl-sub.nix
index ef1165b8019d..213cd7549969 100644
--- a/nixos/modules/services/misc/ytdl-sub.nix
+++ b/nixos/modules/services/misc/ytdl-sub.nix
@@ -11,6 +11,7 @@ let
 
   settingsFormat = pkgs.formats.yaml { };
 in
+
 {
   meta.maintainers = with lib.maintainers; [ defelo ];
 
@@ -46,6 +47,14 @@ in
                 example = "0/6:0";
               };
 
+              readWritePaths = lib.mkOption {
+                type = lib.types.listOf lib.types.path;
+                description = ''
+                  List of paths that ytdl-sub can write to.
+                '';
+                default = [ ];
+              };
+
               config = lib.mkOption {
                 type = settingsFormat.type;
                 description = "Configuration for ytdl-sub. See <https://ytdl-sub.readthedocs.io/en/latest/config_reference/config_yaml.html> for more information.";
@@ -127,6 +136,7 @@ in
               ProtectKernelTunables = true;
               ProtectProc = "invisible";
               ProtectSystem = "strict";
+              ReadWritePaths = instance.readWritePaths;
               RestrictAddressFamilies = [
                 "AF_INET"
                 "AF_INET6"
@@ -148,8 +158,6 @@ in
       };
     };
 
-    users.groups = lib.mkIf (cfg.group == "ytdl-sub") {
-      ytdl-sub = { };
-    };
+    users.groups = lib.mkIf (cfg.group == "ytdl-sub") { ytdl-sub = { }; };
   };
 }
