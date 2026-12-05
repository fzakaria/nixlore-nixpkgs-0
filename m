From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-input-joystick: limit platforms to linux and BSDs
Date: Sat, 05 Dec 2026 08:35:25 +0000
Message-ID: <597846.patch.a08ee58b7bf5@nixpkgs.nixlore.dev>
In-Reply-To: <597846@nixpkgs.nixlore.dev>
References: <597846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597846/commits/a08ee58b7bf5a4bf641457516cc6bbf7bd52b107
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xf/xf86-input-joystick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xf86-input-joystick/package.nix b/pkgs/by-name/xf/xf86-input-joystick/package.nix
index 3af25a5bec91..5a22dd503f5a 100644
--- a/pkgs/by-name/xf/xf86-input-joystick/package.nix
+++ b/pkgs/by-name/xf/xf86-input-joystick/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.hpndSellVariant;
     maintainers = [ ];
     pkgConfigModules = [ "xorg-joystick" ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin; # no darwin driver
+    # upstream has Linux joystick, Linux evdev and BSD usbhid backends only
+    platforms = with lib.platforms; linux ++ freebsd ++ netbsd ++ openbsd;
   };
 })
