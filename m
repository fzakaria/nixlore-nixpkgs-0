From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: use static Noto CJK fonts on linux
Date: Sat, 26 Sep 2026 05:06:05 +0000
Message-ID: <567062.patch.751885f83960@nixpkgs.nixlore.dev>
In-Reply-To: <567062@nixpkgs.nixlore.dev>
References: <567062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567062/commits/751885f839601ba99cb9ba5f95321b07bb9a6cce
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WeChat on Linux bundles its own statically linked Qt 5.15 and FreeType.
With the variable Noto CJK fonts (NotoSansCJK-VF.otf.ttc, as shipped by
noto-fonts-cjk-sans), text in the message input box is rendered at the
fonts' default Thin weight, while chat messages render at the expected
weight.

Point WeChat at a fontconfig config that includes the system one, hides
the variable Noto CJK fonts and adds noto-fonts-cjk-sans-static instead.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/we/wechat/linux.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
index 6c0773050cce..44bae8b106f7 100644
--- a/pkgs/by-name/we/wechat/linux.nix
+++ b/pkgs/by-name/we/wechat/linux.nix
@@ -4,6 +4,8 @@
   src,
   meta,
   appimageTools,
+  noto-fonts-cjk-sans-static,
+  writeText,
 }:
 
 let
@@ -13,12 +15,35 @@ let
       patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/wechat/wechat
     '';
   };
+
+  # WeChat (which statically links Qt and FreeType) renders the variable Noto
+  # CJK fonts at their default Thin weight in places such as the message input
+  # box. Hide them from WeChat and provide the static fonts instead.
+  fontsConf = writeText "wechat-fonts.conf" ''
+    <?xml version="1.0"?>
+    <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+    <fontconfig>
+      <include ignore_missing="yes">/etc/fonts/fonts.conf</include>
+      <dir>${noto-fonts-cjk-sans-static}/share/fonts</dir>
+      <selectfont>
+        <rejectfont>
+          <glob>*/NotoSansCJK-VF.otf.ttc</glob>
+          <glob>*/NotoSansMonoCJK-VF.otf.ttc</glob>
+          <glob>*/NotoSerifCJK-VF.otf.ttc</glob>
+        </rejectfont>
+      </selectfont>
+    </fontconfig>
+  '';
 in
 appimageTools.wrapAppImage {
   inherit pname version meta;
 
   src = appimageContents;
 
+  profile = ''
+    export FONTCONFIG_FILE=${fontsConf}
+  '';
+
   extraInstallCommands = ''
     mkdir -p $out/share/applications
     cp ${appimageContents}/wechat.desktop $out/share/applications/
