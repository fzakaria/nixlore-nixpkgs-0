From: "Jinhua Xu" <jinhua.xu@zju.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: fix rendering issue with non-C numeric locales
Date: Wed, 08 Jul 2026 03:39:11 +0000
Message-ID: <539455.patch.5dd1e0fdecc2@nixpkgs.nixlore.dev>
In-Reply-To: <539455@nixpkgs.nixlore.dev>
References: <539455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539455/commits/5dd1e0fdecc297611cdc0b21da769b1900e4baad
X-GitHub-Login: Xu-jinhua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes rendering issues in Linux WeChat when running under decimal-comma locales such as `it_IT.UTF-8`.

Without this, some UI elements such as chat bubbles, icons, and window controls may disappear.

Reference: https://github.com/web1n/wechat-universal-flatpak/issues/75
---
 pkgs/by-name/we/wechat/linux.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/wechat/linux.nix b/pkgs/by-name/we/wechat/linux.nix
index 6c0773050cce..be00beb2d4e2 100644
--- a/pkgs/by-name/we/wechat/linux.nix
+++ b/pkgs/by-name/we/wechat/linux.nix
@@ -19,6 +19,8 @@ appimageTools.wrapAppImage {
 
   src = appimageContents;
 
+  runScript = "env LC_NUMERIC=C appimage-exec.sh -w ${appimageContents} --";
+
   extraInstallCommands = ''
     mkdir -p $out/share/applications
     cp ${appimageContents}/wechat.desktop $out/share/applications/
