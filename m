From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swaynotificationcenter: Set up automatic updates
Date: Wed, 16 Jul 2025 20:04:02 +0000
Message-ID: <425896.patch.d639b2928f57@nixpkgs.nixlore.dev>
In-Reply-To: <425896@nixpkgs.nixlore.dev>
References: <425896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425896/commits/d639b2928f57449ea14252e1bf6966a81f6dd6ce
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaynotificationcenter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sw/swaynotificationcenter/package.nix b/pkgs/by-name/sw/swaynotificationcenter/package.nix
index 8249d4868787..91a6438efb69 100644
--- a/pkgs/by-name/sw/swaynotificationcenter/package.nix
+++ b/pkgs/by-name/sw/swaynotificationcenter/package.nix
@@ -31,6 +31,7 @@
   xvfb-run,
   sassc,
   pantheon,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -93,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     package = finalAttrs.finalPackage;
     command = "${xvfb-run}/bin/xvfb-run swaync --version";
   };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Simple notification daemon with a GUI built for Sway";
