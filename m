From: "misaka10987" <misaka10987@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: change download source to github releases
Date: Sun, 20 Sep 2026 10:39:29 +0000
Message-ID: <565201.patch.c305f24db3b8@nixpkgs.nixlore.dev>
In-Reply-To: <565201@nixpkgs.nixlore.dev>
References: <565201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565201/commits/c305f24db3b8b1822e638976356022bbe78576f4
X-GitHub-Login: misaka10987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous solution to the official website of wechat not providing download links for history versions uses the wayback machine by archive.org.
However, it occurs that the download speed is often very slow.
This project https://github.com/Rodert/wechat-linux-versions automatically fetches wechat downloads and archive them with github releases,
which is much faster than the wayback machine.
---
 pkgs/by-name/we/wechat/package.nix | 42 +++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/we/wechat/package.nix b/pkgs/by-name/we/wechat/package.nix
index 1251c2597f43..4a60e6ad831b 100644
--- a/pkgs/by-name/we/wechat/package.nix
+++ b/pkgs/by-name/we/wechat/package.nix
@@ -41,23 +41,35 @@ let
           hash = "sha256-45zrtADGKikIfN+BQRMR74Pnmr4VHfXShamWEnOTdOk=";
         };
       };
-    # use https://web.archive.org/save to archive the Linux versions
-    # add `if_` at the end of timestamps to avoid toolbar insertion
-    # for a more complicated guide, see https://en.wikipedia.org/wiki/Help:Using_the_Wayback_Machine
-    aarch64-linux = {
-      version = "4.1.1.8";
-      src = fetchurl {
-        url = "https://web.archive.org/web/20260818044444if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_arm64.AppImage";
-        hash = "sha256-RLHhac3wSS1C9rx3GsA07Tp1EzxSf2LLBMyPtrECnUY=";
+
+    # The official website of wechat does not provide download links for history versions on Linux,
+    # so we use this project https://github.com/Rodert/wechat-linux-versions to archive history versions,
+    # which automatically fetches wechat versions with github actions and uploads them to github releases.
+    #
+    # Note that the SHA-256 hash verification should prevent potential supply chain attacks,
+    # and maintainers should update the hash from wechat's official website when updating a version.
+    aarch64-linux =
+      let
+        version = "4.1.1.8";
+      in
+      {
+        inherit version;
+        src = fetchurl {
+          url = "https://github.com/Rodert/wechat-linux-versions/releases/download/v${version}/WeChatLinux_arm64.AppImage";
+          hash = "sha256-RLHhac3wSS1C9rx3GsA07Tp1EzxSf2LLBMyPtrECnUY=";
+        };
       };
-    };
-    x86_64-linux = {
-      version = "4.1.1.8";
-      src = fetchurl {
-        url = "https://web.archive.org/web/20260818044436if_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.AppImage";
-        hash = "sha256-RX26ArkbAxzdRBLu4HT7v/udnQax5Q/Bgi00hw4RSZA=";
+    x86_64-linux =
+      let
+        version = "4.1.1.8";
+      in
+      {
+        inherit version;
+        src = fetchurl {
+          url = "https://github.com/Rodert/wechat-linux-versions/releases/download/v${version}/WeChatLinux_x86_64.AppImage";
+          hash = "sha256-RX26ArkbAxzdRBLu4HT7v/udnQax5Q/Bgi00hw4RSZA=";
+        };
       };
-    };
   };
 in
 callPackage (if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
