From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/xpra: 7.0 fixes
Date: Fri, 27 Nov 2026 23:27:37 +0000
Message-ID: <594383.patch.171663362c26@nixpkgs.nixlore.dev>
In-Reply-To: <594383@nixpkgs.nixlore.dev>
References: <594383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594383/commits/171663362c26802b1ad4a836a2cbb90837e15af1
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/xp/xpra/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 8a98b89dc600..917b5f9f491c 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -279,6 +279,12 @@ effectiveBuildPythonApplication (finalAttrs: {
     cat ${xorgModulePaths} >> $out/etc/xpra/xorg.conf
     cat ${xorgModulePaths} >> $out/etc/xpra/xorg-uinput.conf
 
+    # fix for writing the xvfb command while installing into the wheel's
+    # staging directory and Xorg missing on PATH at build time
+    substituteInPlace $out/etc/xpra/conf.d/55_server_x11.conf \
+      --replace-fail "/xpra-${finalAttrs.version}.data/data/etc/" "$out/etc/" \
+      --replace-fail "xvfb = Xorg " "xvfb = ${xorg-server}/bin/Xorg "
+
     # make application icon visible to desktop environemnts
     icon_dir="$out/share/icons/hicolor/64x64/apps"
     mkdir -p "$icon_dir"
