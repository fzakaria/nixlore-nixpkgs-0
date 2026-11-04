From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plymouth: don't create empty emergency.service unit
Date: Wed, 04 Nov 2026 23:58:11 +0000
Message-ID: <583386.patch.f1289778297c@nixpkgs.nixlore.dev>
In-Reply-To: <583386@nixpkgs.nixlore.dev>
References: <583386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583386/commits/f1289778297ce2b2333e05857f3fe130c79792ea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emergency.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.

Failed to verify systemd configuration.
You can disable this check using `systemd.verifyDefaultTarget`.
---
 nixos/modules/system/boot/plymouth.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 6a7772b64404..79ae53c49c9a 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -81,7 +81,7 @@ let
     fi
   '';
 
-  # 'emergency.serivce' and 'rescue.service' have
+  # 'emergency.service' and 'rescue.service' have
   # 'ExecStartPre=-plymouth quit --wait', but 'plymouth' is not on
   # their 'ExecSearchPath'. We could set 'ExecSearchPath', but it
   # overrides 'DefaultEnvironment=PATH=...', which is trouble for the
@@ -224,7 +224,7 @@ in
     systemd.services.plymouth-start.restartIfChanged = false;
 
     systemd.services.rescue = preStartQuitFixup;
-    systemd.services.emergency = preStartQuitFixup;
+    systemd.services.emergency = lib.mkIf config.systemd.enableEmergencyMode preStartQuitFixup;
 
     boot.initrd.systemd = {
       extraBin.plymouth = getExe' cfg.package "plymouth"; # for the recovery shell
