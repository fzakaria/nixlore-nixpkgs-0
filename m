From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/pam: remove explicit hardcoded yescrypt
Date: Mon, 13 Jul 2026 17:57:20 +0000
Message-ID: <541548.patch.3d32e0705a3e@nixpkgs.nixlore.dev>
In-Reply-To: <541548@nixpkgs.nixlore.dev>
References: <541548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541548/commits/3d32e0705a3e04ef756b6852364ac273ff67b23f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `pam_unix.so` and `pam_unix_ng.so` look at `ENCRYPT_METHOD` in
`/etc/login.defs` to determine the algorithm to use for password
encryption: https://github.com/thkukuk/account-utils/blob/66fbd0382be49d99cb70410a4696c796684ffbf8/src/pam_unix_ng-common.c#L27-L62
If this is not set, both already default to `YESCRYPT`.
The shadow module makes this configurable via
`security.loginDefs.settings.ENCRYPT_METHOD`, which also defaults to `YESCRYPT`.
Seeing as what was previously hardcoded is default anyways, with a global
configuration option to change it, there is no point to keep this.
---
 nixos/modules/security/pam.nix                          | 1 -
 nixos/modules/services/display-managers/gdm.nix         | 1 -
 nixos/modules/services/x11/display-managers/lightdm.nix | 1 -
 3 files changed, 3 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 96fce08754c9..356aa3b8cbd2 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1422,7 +1422,6 @@ let
                 modulePath = config.security.pam.pam_unixModulePath;
                 settings = {
                   nullok = true;
-                  yescrypt = lib.mkIf config.security.pam.enableLegacySettings true;
                 };
               }
               {
diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index c6d5c9337e10..1b3705a2787a 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -577,7 +577,6 @@ in
               control = "requisite";
               modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
               settings.nullok = true;
-              settings.yescrypt = true;
             }
           ];
 
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 699a9a9a07f3..e1384e560e30 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -456,7 +456,6 @@ in
             control = "requisite";
             modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
             settings.nullok = true;
-            settings.yescrypt = true;
           }
         ];
 
