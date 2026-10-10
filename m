From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel/common-config: CONFIG_USB_ONBOARD_DEV must match CONFIG_USB
Date: Sat, 10 Oct 2026 22:40:21 +0000
Message-ID: <572630.patch.4ab53e34d168@nixpkgs.nixlore.dev>
In-Reply-To: <572630@nixpkgs.nixlore.dev>
References: <572630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572630/commits/4ab53e34d168d6dfbca12d5270585d8553237412
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index f0fbaa099d35..7bba565618d5 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -686,6 +686,11 @@ let
       # The default (=y) forces us to have the XHCI firmware available in initrd,
       # which our initrd builder can't currently do easily.
       USB_XHCI_TEGRA = lib.mkIf stdenv.hostPlatform.isAarch64 module;
+
+      # Must match CONFIG_USB to work!
+      # Introduced 6.0, renamed 6.10
+      USB_ONBOARD_DEV = whenAtLeast "6.10" yes;
+      USB_ONBOARD_HUB = whenBetween "6.0" "6.10" yes;
     };
 
     usb-serial = {
