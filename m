From: "Gaulent" <jose.saucod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] libretro.cap32: init at 4.5.4
Date: Sat, 14 Nov 2026 01:43:41 +0000
Message-ID: <587931.patch.7dd5dbf37b83@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/7dd5dbf37b83622712800f4b5e5432eab981b172
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libretroPackages/cores/cap32.nix       | 24 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/cap32.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/cap32.nix b/pkgs/by-name/li/libretroPackages/cores/cap32.nix
new file mode 100644
index 000000000000..442cc03fdfbe
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/cap32.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "cap32";
+  version = "4.5.4";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-cap32";
+    rev = "8e13eb69b46ad231f181391e5f7a775a635b3a63";
+    hash = "sha256-GTHnjLktb7ks9ZiuIQ0X89P5bpach/lfDsPUXgDejSA=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Caprice32 libretro port (Amstrad CPC emulator)";
+    homepage = "https://github.com/libretro/libretro-cap32";
+    license = lib.licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 9ed768142245..e43ee1a11f71 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -48,6 +48,8 @@ lib.makeScope newScope (self: {
 
   bsnes-mercury-performance = self.bsnes-mercury.override { withProfile = "performance"; };
 
+  cap32 = self.callPackage ./cores/cap32.nix { };
+
   citra = self.callPackage ./cores/citra.nix { };
 
   desmume = self.callPackage ./cores/desmume.nix { };
