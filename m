From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feishu: 7.66.11 -> 7.72.23
Date: Fri, 27 Nov 2026 09:26:59 +0000
Message-ID: <594038.patch.c00c700aba15@nixpkgs.nixlore.dev>
In-Reply-To: <594038@nixpkgs.nixlore.dev>
References: <594038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594038/commits/c00c700aba15705e7d457f183ee8ae02f9573c32
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.72.23 no longer ships the bundled Vulcan browser, so only wrap the main
executable. Also use --replace-fail instead of the deprecated --replace.

Download page: https://www.feishu.cn/download

Assisted-by: codex-cli/0.171.0 (model auto/deepseek-v4.1-flash)
---
 pkgs/by-name/fe/feishu/package.nix | 32 +++++++++++++-----------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 0c04b3f4c445..461ada17cb6f 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -65,12 +65,12 @@
 let
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://sf3-cn.feishucdn.com/obj/ee-appcenter/6e3610b5/Feishu-linux_x64-7.66.11.deb";
-      sha256 = "sha256-3E8NLC2zzIO7l1jPcePhMfCafgjuyWOzeNZgxTTM/TE=";
+      url = "https://sf3-cn.feishucdn.com/obj/ee-appcenter/fc38d53a/Feishu-linux_x64-7.72.23.deb";
+      sha256 = "sha256-fHRM4QHin1DY0PwJl4i2TLOJ3eMXgXin/On/zb8pbhM=";
     };
     aarch64-linux = fetchurl {
-      url = "https://sf3-cn.feishucdn.com/obj/ee-appcenter/36c6e858/Feishu-linux_arm64-7.66.11.deb";
-      sha256 = "sha256-2nMHCuJy2dYiokwR3dFAkITeBgH8K9poJ9gkJNp42aQ=";
+      url = "https://sf3-cn.feishucdn.com/obj/ee-appcenter/8d668c7a/Feishu-linux_arm64-7.72.23.deb";
+      sha256 = "sha256-gFLSIYlUZDjiSzaR1khxgFlh7Op6RYBMdaKWDtK4cQ4=";
     };
   };
 
@@ -133,7 +133,7 @@ let
   ];
 in
 stdenv.mkDerivation {
-  version = "7.66.11";
+  version = "7.72.23";
   pname = "feishu";
 
   src =
@@ -173,19 +173,15 @@ stdenv.mkDerivation {
     mv opt/ $out/
 
     substituteInPlace $out/share/applications/bytedance-feishu.desktop \
-      --replace /usr/bin/bytedance-feishu-stable $out/opt/bytedance/feishu/bytedance-feishu
-
-    # Wrap feishu and vulcan
-    # Feishu is the main executable, vulcan is the builtin browser
-    for executable in $out/opt/bytedance/feishu/{feishu,vulcan/vulcan}; do
-      # FIXME: Add back NIXOS_OZONE_WL support once upstream fixes the crash on native Wayland (see #318035)
-      wrapProgram $executable \
-        --prefix XDG_DATA_DIRS    :  "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
-        --prefix LD_LIBRARY_PATH  :  ${rpath}:$out/opt/bytedance/feishu:${addDriverRunpath.driverLink}/share \
-        ${lib.optionalString (
-          commandLineArgs != ""
-        ) "--add-flags ${lib.escapeShellArg commandLineArgs}"}
-    done
+      --replace-fail /usr/bin/bytedance-feishu-stable $out/opt/bytedance/feishu/bytedance-feishu
+
+    # 7.72.23 no longer ships the bundled Vulcan browser, so only the main
+    # executable needs to be wrapped.
+    # FIXME: Add back NIXOS_OZONE_WL support once upstream fixes the crash on native Wayland (see #318035)
+    wrapProgram $out/opt/bytedance/feishu/feishu \
+      --prefix XDG_DATA_DIRS    :  "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
+      --prefix LD_LIBRARY_PATH  :  ${rpath}:$out/opt/bytedance/feishu:${addDriverRunpath.driverLink}/share \
+      ${lib.optionalString (commandLineArgs != "") "--add-flags ${lib.escapeShellArg commandLineArgs}"}
 
     mkdir -p $out/share/icons/hicolor
     base="$out/opt/bytedance/feishu"
