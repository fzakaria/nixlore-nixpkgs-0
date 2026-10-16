From: "Kirill Samoylenkov" <geekiot+github@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ergohaven-entropy: install upstream v2 udev rule
Date: Fri, 16 Oct 2026 08:01:46 +0000
Message-ID: <574748.patch.b071bcc323fe@nixpkgs.nixlore.dev>
In-Reply-To: <574748@nixpkgs.nixlore.dev>
References: <574748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574748/commits/b071bcc323fe8f2b542a2aa11083b5a2d6cfc7da
X-GitHub-Login: geekiot-hub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Entropy >= 0.3.5 validates the contents of 59-vial.rules at runtime
(v2 marker, USB serial, BLE KERNELS=="0005:E126:*", SUBSYSTEM) and shows
an upgrade banner when the shipped rule is outdated. Generate the
canonical rule from upstream linux/udev/install-vial-rules.sh instead
of the legacy USB-only one.
---
 pkgs/by-name/er/ergohaven-entropy/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
index 274cf3d0546b..0e81c5ef7b52 100644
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
