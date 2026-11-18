From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] bluez-alsa: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:18:51 +0000
Message-ID: <590018.patch.c70b0cd27549@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/c70b0cd275495c96f83e911fb3fbdec733de9574
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags carry a prefix (v4.3.1) but gitUpdater defaults to no prefix, so it keeps no tag (it only keeps tags that start with a digit) and the update script exits 1. Pass rev-prefix = "v". No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/bl/bluez-alsa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluez-alsa/package.nix b/pkgs/by-name/bl/bluez-alsa/package.nix
index f396a7720525..97602042416a 100644
--- a/pkgs/by-name/bl/bluez-alsa/package.nix
+++ b/pkgs/by-name/bl/bluez-alsa/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeatureAs systemdSupport "bluealsaaplayuser" "bluealsa")
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     homepage = "https://github.com/Arkq/bluez-alsa";
