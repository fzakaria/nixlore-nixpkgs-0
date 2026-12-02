From: "Aleksandr Krotov" <aldkrotov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: enable OpenXR
Date: Wed, 02 Dec 2026 04:35:40 +0000
Message-ID: <596422.patch.ef4b68609c16@nixpkgs.nixlore.dev>
In-Reply-To: <596422@nixpkgs.nixlore.dev>
References: <596422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596422/commits/ef4b68609c16ec3c6c9bbda5c70e77eab013dc24
X-GitHub-Login: AzazKamaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64-linux and x86_64-linux with SteamVR
---
 pkgs/applications/networking/browsers/chromium/common.nix       | 2 ++
 .../networking/browsers/chromium/files/gclient_args.gni         | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index e03bcdbc1cea..9cdc83589947 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -89,6 +89,7 @@
   libffi,
   libepoxy,
   libevdev,
+  vulkan-headers,
   # postPatch:
   glibc, # gconv + locale
   # postFixup:
@@ -574,6 +575,7 @@ let
       re2
       ffmpeg
     ]
+    ++ lib.optional (!isElectron) vulkan-headers
     ++ lib.optionals withSystemXslt [
       libxslt
       libxml2
diff --git a/pkgs/applications/networking/browsers/chromium/files/gclient_args.gni b/pkgs/applications/networking/browsers/chromium/files/gclient_args.gni
index 7440c81587f1..dc4e4c3f32ff 100644
--- a/pkgs/applications/networking/browsers/chromium/files/gclient_args.gni
+++ b/pkgs/applications/networking/browsers/chromium/files/gclient_args.gni
@@ -5,7 +5,7 @@ checkout_clang_coverage_tools = false
 checkout_copybara = false
 checkout_ios_webkit = false
 checkout_nacl = false
-checkout_openxr = false
+checkout_openxr = true
 checkout_src_internal = false
 cros_boards = ""
 cros_boards_with_qemu_images = ""
