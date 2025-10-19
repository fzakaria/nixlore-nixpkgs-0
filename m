From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: Fix HID on 6.18
Date: Sun, 19 Oct 2025 13:21:51 +0000
Message-ID: <453533.patch.64aa3647db2a@nixpkgs.nixlore.dev>
In-Reply-To: <453533@nixpkgs.nixlore.dev>
References: <453533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453533/commits/64aa3647db2a41997afccca9d0868a42caaab1cc
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index fdb300836d80..22c068a9dcee 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1090,7 +1090,11 @@ let
         HID_BATTERY_STRENGTH = yes;
         # enabled by default in x86_64 but not arm64, so we do that here
         HIDRAW = yes;
-        # 6.18-rc1 fails to link otherwise, at least on aarch64
+
+        # https://lore.kernel.org/all/20251013-hid-haptic-kconfig-fix-v1-1-b1ad90732625@google.com/
+        # Hopefully this is fixed properly before 6.18 is released
+        # For now, we have to use HID_HAPTIC=y, which requires HID=y
+        HID = whenAtLeast "6.18" yes;
         HID_HAPTIC = whenAtLeast "6.18" yes;
 
         # Enable loading HID fixups as eBPF from userspace
