From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/57] xorg-server: enable strictflexarrays1 on darwin
Date: Mon, 17 Aug 2026 11:24:30 +0000
Message-ID: <553626.patch.10fb16bd8607@nixpkgs.nixlore.dev>
In-Reply-To: <553626@nixpkgs.nixlore.dev>
References: <553626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553626/commits/10fb16bd8607faf0f0ec9d29204b15e69abf9a5d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xtrans is now patched to avoid the darwin xquartz crash that required
this hardening rule disabled on darwin.
---
 pkgs/by-name/xo/xorg-server/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 63d1bd16f1bd..3cfd2b124c1a 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -176,9 +176,6 @@ stdenv.mkDerivation (finalAttrs: {
       --subst-var-by XQUARTZ_APP "$out/Applications/XQuartz.app"
   '';
 
-  # avoid linux rebuilds
-  ${if stdenv.hostPlatform.isDarwin then "hardeningDisable" else null} = [ "strictflexarrays1" ];
-
   # default X install symlinks this to Xorg, we want XQuartz
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     ln -sf $out/bin/Xquartz $out/bin/X
