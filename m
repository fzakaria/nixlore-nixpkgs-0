From: "Xinyang Li" <lixinyang411@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eudic: fix incompatible Qt plugins version
Date: Fri, 21 Nov 2025 19:38:38 +0000
Message-ID: <463838.patch.aafea3367155@nixpkgs.nixlore.dev>
In-Reply-To: <463838@nixpkgs.nixlore.dev>
References: <463838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463838/commits/aafea336715565ef8f2f8bdf0d5fae71194605bd
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eudic/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
index e943552d3129..a2c486582b6f 100644
--- a/pkgs/by-name/eu/eudic/package.nix
+++ b/pkgs/by-name/eu/eudic/package.nix
@@ -74,7 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r usr/share $out/share
     makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
       --inherit-argv0 \
-      --set GST_PLUGIN_PATH $out/share/eusoft-eudic/gstreamer-1.0
+      --set GST_PLUGIN_PATH $out/share/eusoft-eudic/gstreamer-1.0 \
+      --set QT_PLUGIN_PATH $out/share/eusoft-eudic/plugins
 
     runHook postInstall
   '';
