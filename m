From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plymouth: don't create empty emergency.service unit
Date: Tue, 08 Dec 2026 12:43:40 +0000
Message-ID: <599225.patch.e133ef9dd6e1@nixpkgs.nixlore.dev>
In-Reply-To: <599225@nixpkgs.nixlore.dev>
References: <599225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599225/commits/e133ef9dd6e12b828c3b2632118616cf6738f87d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

emergency.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.

Failed to verify systemd configuration.
You can disable this check using `systemd.verifyDefaultTarget`.

(cherry picked from commit f1289778297ce2b2333e05857f3fe130c79792ea)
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
