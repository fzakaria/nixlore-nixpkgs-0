From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mba6x_bl: mark broken for kernel >= 6.11
Date: Sun, 08 Mar 2026 20:31:09 +0000
Message-ID: <498015.patch.f8e1b03b8088@nixpkgs.nixlore.dev>
In-Reply-To: <498015@nixpkgs.nixlore.dev>
References: <498015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498015/commits/f8e1b03b8088960e0aa3405aec71d94e1c09748f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is dead (last commit 2017). Two breaking kernel API changes
cause build failures on 6.11+:

- acpi_video_set_dmi_backlight_type() was removed
- platform_driver.remove callback changed from int to void
---
 pkgs/os-specific/linux/mba6x_bl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/mba6x_bl/default.nix b/pkgs/os-specific/linux/mba6x_bl/default.nix
index 550c99a7e3ef..730820da0832 100644
--- a/pkgs/os-specific/linux/mba6x_bl/default.nix
+++ b/pkgs/os-specific/linux/mba6x_bl/default.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation {
     description = "MacBook Air 6,1 and 6,2 (mid 2013) backlight driver";
     homepage = "https://github.com/patjak/mba6x_bl";
     license = lib.licenses.gpl2Only;
+    broken = lib.versionAtLeast kernel.version "6.11";
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.simonvandel ];
   };
