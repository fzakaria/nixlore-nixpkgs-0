From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: replace systemd dependency with systemdMinimal
Date: Wed, 19 Aug 2026 20:27:50 +0000
Message-ID: <554453.patch.66b6f41fd331@nixpkgs.nixlore.dev>
In-Reply-To: <554453@nixpkgs.nixlore.dev>
References: <554453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554453/commits/66b6f41fd3312c80f7b767a7b3ab33284bf97f88
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index 3dfd4067399f..d4c31638aa8e 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -36,9 +36,9 @@
   polkit,
   readline,
   slang,
-  systemd,
+  systemdMinimal,
   udev,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
 
   # external deps
   bluez5,
@@ -211,7 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
     ppp
     readline
     slang
-    (if withSystemd then systemd else udev)
+    (if withSystemd then systemdMinimal else udev)
   ]
   ++ lib.optionals withNbft [
     libnvme
@@ -236,7 +236,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString withSystemd ''
     substituteInPlace data/NetworkManager.service.in \
-      --replace-fail /usr/bin/busctl ${lib.getExe' systemd "busctl"}
+      --replace-fail /usr/bin/busctl ${lib.getExe' systemdMinimal "busctl"}
   '';
 
   preBuild = ''
