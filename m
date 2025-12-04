From: "F.P." <feryllt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unl0kr: add libinput quirks to initrd
Date: Thu, 04 Dec 2025 06:05:00 +0000
Message-ID: <467738.patch.a948575bf70f@nixpkgs.nixlore.dev>
In-Reply-To: <467738@nixpkgs.nixlore.dev>
References: <467738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467738/commits/a948575bf70f3f87b68173efc0b135dbce5c139c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes libinput quirks not found in initrd as seen in log:

  unl0kr-agent: libinput error: Failed to load the device quirks

(cherry picked from commit de2c0dc04c0c54bd6a75d45b720a8d5d0d0981e6)
---
 nixos/modules/system/boot/unl0kr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
index 7b7197cb0c10..c51b40325cfd 100644
--- a/nixos/modules/system/boot/unl0kr.nix
+++ b/nixos/modules/system/boot/unl0kr.nix
@@ -87,6 +87,7 @@ in
       contents."/etc/unl0kr.conf".source = settingsFormat.generate "unl0kr.conf" cfg.settings;
       storePaths = with pkgs; [
         libinput
+        libinput.out
         xkeyboard_config
         (lib.getExe' cfg.package "unl0kr")
         "${cfg.package}/libexec/unl0kr-agent"
