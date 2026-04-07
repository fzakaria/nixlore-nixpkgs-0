From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/48] nixos/locale: optionalAttrs for services.geoclue2 config set
Date: Tue, 07 Apr 2026 21:43:44 +0000
Message-ID: <507740.patch.7cfc7390e911@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/7cfc7390e911e80fa8fb5e40b7793ec3e2084afc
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
