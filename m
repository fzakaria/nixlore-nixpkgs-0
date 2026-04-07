From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] nixos/locale: optionalAttrs for services.geoclue2 config set
Date: Tue, 07 Apr 2026 19:24:12 +0000
Message-ID: <507695.patch.c2c766226574@nixpkgs.nixlore.dev>
In-Reply-To: <507695@nixpkgs.nixlore.dev>
References: <507695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507695/commits/c2c7662265748712407b5d57fb43fd99b21e8b72
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

locale.nix sets services.geoclue2.enable which is defined in
services/desktops/geoclue2.nix.
---
 nixos/modules/config/locale.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
index a3a8dfab7b25..6906c9d3b9bf 100644
--- a/nixos/modules/config/locale.nix
+++ b/nixos/modules/config/locale.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
@@ -81,8 +82,6 @@ in
 
     environment.sessionVariables.TZDIR = "/etc/zoneinfo";
 
-    services.geoclue2.enable = lib.mkIf (lcfg.provider == "geoclue2") true;
-
     # This way services are restarted when tzdata changes.
     systemd.globalEnvironment.TZDIR = tzdir;
 
@@ -102,6 +101,9 @@ in
         LOCAL
       '';
     };
+  }
+  // lib.optionalAttrs (options ? services.geoclue2) {
+    services.geoclue2.enable = lib.mkIf (lcfg.provider == "geoclue2") true;
   };
 
 }
