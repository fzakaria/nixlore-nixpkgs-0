From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xorg-server: enable strictflexarrays1 on darwin
Date: Sat, 22 Aug 2026 00:05:39 +0000
Message-ID: <555241.patch.72dfa69a68a2@nixpkgs.nixlore.dev>
In-Reply-To: <555241@nixpkgs.nixlore.dev>
References: <555241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555241/commits/72dfa69a68a240757b1301e858eedd42b695b384
X-GitHub-Login: booxter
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
