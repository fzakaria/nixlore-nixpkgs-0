From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lightdm: add option to enable numlock at boot
Date: Sat, 28 Feb 2026 04:41:26 +0000
Message-ID: <495090.patch.8a64c06f8f98@nixpkgs.nixlore.dev>
In-Reply-To: <495090@nixpkgs.nixlore.dev>
References: <495090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495090/commits/8a64c06f8f9849e962dc70f1999f0a407a6c97a6
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/x11/display-managers/lightdm.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 1ace9c1b8c1f..c6439b0c8c41 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -67,6 +67,9 @@ let
         ${xcfg.displayManager.setupCommands}
       ''}
     ''}
+    ${optionalString cfg.autoNumlock ''
+      greeter-setup-script=${pkgs.numlockx}/bin/numlockx on
+    ''}
     ${cfg.extraSeatDefaults}
   '';
 
@@ -182,6 +185,14 @@ in
         '';
       };
 
+      autoNumlock = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable numlock at login.
+        '';
+      };
+
     };
   };
 
