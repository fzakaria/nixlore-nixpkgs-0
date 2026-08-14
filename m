From: "uzz" <uzz@rzn.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ergohaven-entropy: install the v2 Vial udev rule
Date: Fri, 14 Aug 2026 13:01:33 +0000
Message-ID: <552644.patch.172846e4035b@nixpkgs.nixlore.dev>
In-Reply-To: <552644@nixpkgs.nixlore.dev>
References: <552644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552644/commits/172846e4035b9aea87cb2425333d44b9346d7ac5
X-GitHub-Login: AlexBSoD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 0.3.4 the app validates the contents of 59-vial.rules, not just its
presence: vial_udev_rule_is_current (src/ui/app_settings.rs) requires the
"# Entropy Vial hidraw access v2" marker together with the USB serial match,
the Ergohaven Bluetooth match KERNELS=="0005:E126:*" and SUBSYSTEM=="hidraw".

The rule shipped here carried only the USB line and no marker, so the app kept
showing the "install udev rules" banner on a system where the module had
already installed them, and Ergohaven keyboards connected over Bluetooth were
never granted access at all. Match the rule the upstream installer writes
(linux/udev/install-vial-rules.sh).
---
 pkgs/by-name/er/ergohaven-entropy/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
index 108f94778a25..259e8c29e05e 100644
--- a/pkgs/by-name/er/ergohaven-entropy/package.nix
+++ b/pkgs/by-name/er/ergohaven-entropy/package.nix
@@ -89,7 +89,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     mkdir -p $out/lib/udev/rules.d
     cat > $out/lib/udev/rules.d/59-vial.rules << RULES
-    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{serial}=="*vial:f64c2b3c*", MODE="0660", GROUP="plugdev", TAG+="uaccess"
+    # Entropy Vial hidraw access v2
+    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{serial}=="*vial:f64c2b3c*", MODE="0660", GROUP="plugdev", TAG+="uaccess", TAG+="udev-acl"
+    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", KERNELS=="0005:E126:*", MODE="0660", GROUP="plugdev", TAG+="uaccess", TAG+="udev-acl"
     RULES
 
     icoFileToHiColorTheme $src/assets/entropy.ico entropy $out
