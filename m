From: "Jiankun Su" <136697326+misaka10987@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change WeChat Linux download URLs to GitHub releases
Date: Wed, 16 Sep 2026 01:40:20 +0000
Message-ID: <563743.patch.85812ed6ed3c@nixpkgs.nixlore.dev>
In-Reply-To: <563743@nixpkgs.nixlore.dev>
References: <563743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563743/commits/85812ed6ed3c6c293c79271c9034d208ddae8c4a
X-GitHub-Login: misaka10987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated download URLs for WeChat Linux versions to use GitHub releases instead of archive.org.
---
 pkgs/by-name/we/wechat/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index 1251c2597f43..58cb123557dc 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -41,20 +41,21 @@ let
           hash = "sha256-45zrtADGKikIfN+BQRMR74Pnmr4VHfXShamWEnOTdOk=";
         };
       };
-    # use https://web.archive.org/save to archive the Linux versions
-    # add `if_` at the end of timestamps to avoid toolbar insertion
-    # for a more complicated guide, see https://en.wikipedia.org/wiki/Help:Using_the_Wayback_Machine
+
+    # the wechat official website does not provide downloads for previous versions
+    # https://github.com/Rodert/wechat-linux-versions this project automatically fetches wechat downloads
+    # and archive them with github releases
     aarch64-linux = {
       version = "4.1.1.8";
       src = fetchurl {
-        url = "https://web.archive.org/web/20260818044444if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage";
+        url = "https://github.com/Rodert/wechat-linux-versions/releases/download/v4.1.1.8/WeChatLinux_arm64.AppImage";
         hash = "sha256-RLHhac3wSS1C9rx3GsA07Tp1EzxSf2LLBMyPtrECnUY=";
       };
     };
     x86_64-linux = {
       version = "4.1.1.8";
       src = fetchurl {
-        url = "https://web.archive.org/web/20260818044436if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage";
+        url = "https://github.com/Rodert/wechat-linux-versions/releases/download/v4.1.1.8/WeChatLinux_x86_64.AppImage";
         hash = "sha256-RX26ArkbAxzdRBLu4HT7v/udnQax5Q/Bgi00hw4RSZA=";
       };
     };
