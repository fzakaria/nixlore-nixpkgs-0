From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "nixos/gdm: fix greeter permissions"
Date: Tue, 19 May 2026 02:28:58 +0000
Message-ID: <521789.patch.bb23a160a1da@nixpkgs.nixlore.dev>
In-Reply-To: <521789@nixpkgs.nixlore.dev>
References: <521789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521789/commits/bb23a160a1da7fc90f5e22b5e59d4cc1d7ad153e
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 13759bea6c03703470e59213004e06c22819e7fc.
---
 nixos/modules/services/display-managers/gdm.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index 79eb5b4537cc..38b9f919bab2 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -44,10 +44,6 @@ let
   defaultSessionName = config.services.displayManager.defaultSession;
 
   setSessionScript = pkgs.callPackage ../x11/display-managers/account-service-util.nix { };
-
-  greeterEnvFile = pkgs.writeText "gdm-greeter-env" ''
-    DCONF_PROFILE=gdm
-  '';
 in
 
 {
@@ -456,12 +452,6 @@ in
               settings.conffile = "/etc/pam/environment";
               settings.readenv = 0;
             }
-            {
-              name = "env-greeter";
-              control = "required";
-              modulePath = "${config.security.pam.package}/lib/security/pam_env.so";
-              settings.envfile = greeterEnvFile;
-            }
             {
               name = "systemd";
               control = "optional";
