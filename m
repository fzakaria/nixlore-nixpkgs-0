From: "Ericky Dos Santos" <ericky_k_y@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable LEDS_BRIGHTNESS_HW_CHANGED
Date: Thu, 03 Dec 2026 15:55:30 +0000
Message-ID: <597095.patch.2083978a17ef@nixpkgs.nixlore.dev>
In-Reply-To: <597095@nixpkgs.nixlore.dev>
References: <597095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597095/commits/2083978a17ef2de7ddcff7c9593d5a0df44d1b7f
X-GitHub-Login: Ericky14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 28234dc605b5..78e819501280 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1299,6 +1299,9 @@ let
 
         KEYBOARD_APPLESPI = lib.mkIf stdenv.hostPlatform.isx86 module;
 
+        # Expose brightness_hw_changed for LEDs changed by firmware, e.g. keyboard backlight hotkeys
+        LEDS_BRIGHTNESS_HW_CHANGED = yes;
+
         KEXEC_FILE = option yes;
         KEXEC_JUMP = option yes;
         KEXEC_HANDOVER = whenAtLeast "6.16" (option yes);
