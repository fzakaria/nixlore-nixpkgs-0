From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinegar: update kombucha to 20261129140919
Date: Mon, 30 Nov 2026 20:13:56 +0000
Message-ID: <595773.patch.b920ea53f7d7@nixpkgs.nixlore.dev>
In-Reply-To: <595773@nixpkgs.nixlore.dev>
References: <595773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595773/commits/b920ea53f7d7f7fd53375df09bc312e0a06daa14
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vi/vinegar/kombucha-configure-flags.nix   |  2 +-
 pkgs/by-name/vi/vinegar/package.nix           | 51 +++++++++++--------
 2 files changed, 31 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/vi/vinegar/kombucha-configure-flags.nix b/pkgs/by-name/vi/vinegar/kombucha-configure-flags.nix
index 94f6f4ead8c4..136e224e5cc2 100644
--- a/pkgs/by-name/vi/vinegar/kombucha-configure-flags.nix
+++ b/pkgs/by-name/vi/vinegar/kombucha-configure-flags.nix
@@ -1,4 +1,4 @@
-# From: https://github.com/vinegarhq/kombucha/blob/20261112181801/.github/workflows/build.yml
+# From: https://github.com/vinegarhq/kombucha/blob/20261129140919/.github/workflows/build.yml
 [
   "--enable-archs=x86_64"
   "--without-alsa"
diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 4d3cf7aa3f61..1a892a2ec30e 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -24,18 +24,21 @@
   symlinkJoin,
   nix-update-script,
   gettext,
+  fetchurl,
 }:
 let
-  # Based on wine 11.21
+  # Based on wine 11.22
   kombuchaPatches = fetchFromGitHub {
     name = "kombucha";
     owner = "vinegarhq";
     repo = "kombucha";
-    tag = "20261112181801";
-    hash = "sha256-9EOE+mTvoeykfN2v/A4jlcxXTU9irI2TDEbyE6r8HP4=";
+    tag = "20261129140919";
+    hash = "sha256-WviCKN1Ky5ycBXUS4lKGC2O3y2vVH0vifbDIqJwoORY=";
     meta.license = lib.licenses.lgpl21Only;
   };
 
+  wineVersion = "11.22";
+
   wine =
     (wine64Packages.unstable.override {
       dbusSupport = true;
@@ -46,30 +49,36 @@ let
       alsaSupport = false;
     }).overrideAttrs
       (oldAttrs: {
-        # https://github.com/vinegarhq/kombucha/blob/20261112181801/.github/workflows/build.yml
+        # Match upstream wine release for this kombucha release.
+        # Upstream devs downgraded wine 11.23 to 11.22 due to "a regression that would need further investigation"
+        # https://github.com/vinegarhq/kombucha/commit/7e443243989571011fe1937458a843b33429f978
+        version = wineVersion;
+        src = fetchurl {
+          url = "https://dl.winehq.org/wine/source/11.x/wine-${wineVersion}.tar.xz";
+          hash = "sha256-8XLpwb5z6GIFferh8OA86VkZmGxd+KGOHAgpw0hjye4=";
+        };
+
+        # https://github.com/vinegarhq/kombucha/blob/20261129140919/.github/workflows/build.yml
         configureFlags =
           lib.remove "--enable-win64" (oldAttrs.configureFlags or [ ])
           ++ import ./kombucha-configure-flags.nix;
         patches =
           oldAttrs.patches or [ ]
           ++ map (name: "${kombuchaPatches}/patches/${name}") [
-            "0001-win32u-Apply-work-area-changes-to-virtual-desktop-mo.patch"
-            "0002-explorer-Account-for-the-actual-size-of-the-taskbar-.patch"
-            "0003-explorer-Update-system-work-area-rect-to-exclude-tas.patch"
-            "0004-winex11.drv-Move-Xfixes-extension-query-to-process_a.patch"
-            "0005-winex11-Use-XFixes-to-hide-cursor-before-warping-it.patch"
-            "0006-explorer-Enable-virtual-desktop-shell-by-default.patch"
-            "0007-ntdll-Add-kombucha_hacks.patch"
-            "0008-ntdll-HACK-Search-for-ucrtbase-using-common-rules.patch"
-            "0009-ntdll-Keep-more-LFH-block-groups-alive.patch"
-            "0010-ntdll-Use-default-loadorder-for-DXVK-DLLs.patch"
-            "0011-server-wineboot-Remove-syswow64-support-and-unnecess.patch"
-            "0012-win32u-Don-t-load-bitmap-only-TTF-fonts-without-bitm.patch"
-            "0013-wine.inf-Add-KombuchaOverrides.patch"
-            "0014-wineboot-Add-WINEBOOT_HIDE_DIALOG-environment-variab.patch"
-            "0015-winex11-Raise-hidden-windows-above-siblings-in-virtu.patch"
-            "0016-winex11.drv-Use-the-Win32-move-loop-under-Xwayland.patch"
-            "0017-winex11.drv-Don-t-let-the-WM-override-a-withdrawn-de.patch"
+            "0001-winex11.drv-Move-Xfixes-extension-query-to-process_a.patch"
+            "0002-winex11-Use-XFixes-to-hide-cursor-before-warping-it.patch"
+            "0003-explorer-Enable-virtual-desktop-shell-by-default.patch"
+            "0004-ntdll-Add-kombucha_hacks.patch"
+            "0005-ntdll-HACK-Search-for-ucrtbase-using-common-rules.patch"
+            "0006-ntdll-Keep-more-LFH-block-groups-alive.patch"
+            "0007-ntdll-Use-default-loadorder-for-DXVK-DLLs.patch"
+            "0008-server-wineboot-Remove-syswow64-support-and-unnecess.patch"
+            "0009-win32u-Don-t-load-bitmap-only-TTF-fonts-without-bitm.patch"
+            "0010-wine.inf-Add-KombuchaOverrides.patch"
+            "0011-wineboot-Add-WINEBOOT_HIDE_DIALOG-environment-variab.patch"
+            "0012-winex11-Raise-hidden-windows-above-siblings-in-virtu.patch"
+            "0013-winex11.drv-Use-the-Win32-move-loop-under-Xwayland.patch"
+            "0014-winex11.drv-Don-t-let-the-WM-override-a-withdrawn-de.patch"
           ];
       });
 in
