From: "Tobias Widmann" <23156685+widmannt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plymouth: don't create emergency.service when emergency mode is disabled
Date: Thu, 03 Dec 2026 23:08:14 +0000
Message-ID: <597250.patch.387f39722c9f@nixpkgs.nixlore.dev>
In-Reply-To: <597250@nixpkgs.nixlore.dev>
References: <597250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597250/commits/387f39722c9f9eab096d2a8762459c2256d19dad
X-GitHub-Login: widmannt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With systemd.enableEmergencyMode = false, the upstream emergency.service
is not installed. The ExecStartPre= override from the Plymouth module
then turns into a standalone unit without ExecStart=, which systemd
refuses to load on every boot.
---
 nixos/modules/system/boot/plymouth.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 6a7772b64404..3ff8a5252ee2 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -224,7 +224,7 @@ in
     systemd.services.plymouth-start.restartIfChanged = false;
 
     systemd.services.rescue = preStartQuitFixup;
-    systemd.services.emergency = preStartQuitFixup;
+    systemd.services.emergency = mkIf config.systemd.enableEmergencyMode preStartQuitFixup;
 
     boot.initrd.systemd = {
       extraBin.plymouth = getExe' cfg.package "plymouth"; # for the recovery shell
