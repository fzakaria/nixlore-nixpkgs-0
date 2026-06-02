From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mba6x_bl: mark broken for kernel >= 6.1
Date: Tue, 02 Jun 2026 19:02:44 +0000
Message-ID: <527256.patch.6f3275cd9c5e@nixpkgs.nixlore.dev>
In-Reply-To: <527256@nixpkgs.nixlore.dev>
References: <527256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527256/commits/6f3275cd9c5e85d35587ac021c28c135697b03e6
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.8
---
 pkgs/os-specific/linux/mba6x_bl/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/mba6x_bl/default.nix b/pkgs/os-specific/linux/mba6x_bl/default.nix
index 730820da0832..977bc6d16bf4 100644
--- a/pkgs/os-specific/linux/mba6x_bl/default.nix
+++ b/pkgs/os-specific/linux/mba6x_bl/default.nix
@@ -31,7 +31,11 @@ stdenv.mkDerivation {
     description = "MacBook Air 6,1 and 6,2 (mid 2013) backlight driver";
     homepage = "https://github.com/patjak/mba6x_bl";
     license = lib.licenses.gpl2Only;
-    broken = lib.versionAtLeast kernel.version "6.11";
+    # This out-of-tree module calls acpi_video_set_dmi_backlight_type(), which
+    # was removed from the kernel in 6.1, so it fails to build (the kernel uses
+    # -Werror=implicit-function-declaration). Upstream is unmaintained since 2017.
+    # API removal: https://github.com/torvalds/linux/commit/77ab9d4d44cd235322d2f30b1c4026302c3ce8c6
+    broken = kernel.kernelAtLeast "6.1";
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.simonvandel ];
   };
