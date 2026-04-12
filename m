From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rofi: remove workaround for missing root user
Date: Sun, 12 Apr 2026 21:48:45 +0000
Message-ID: <509391.patch.fcf234898e4d@nixpkgs.nixlore.dev>
In-Reply-To: <509391@nixpkgs.nixlore.dev>
References: <509391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509391/commits/fcf234898e4d5761d3e37b0c14e01b9ebf3bd3ff
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

root is now available in the build sandbox and the check phase is working.
---
 pkgs/by-name/ro/rofi-unwrapped/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-unwrapped/package.nix b/pkgs/by-name/ro/rofi-unwrapped/package.nix
index c47e3a2bef96..2f7b2405609d 100644
--- a/pkgs/by-name/ro/rofi-unwrapped/package.nix
+++ b/pkgs/by-name/ro/rofi-unwrapped/package.nix
@@ -47,10 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure = ''
     patchShebangs "script"
-
-    # root not present in build /etc/passwd
-    substituteInPlace test/helper-expand.c \
-      --replace-fail "~root" "~nobody"
   '';
 
   depsBuildBuild = [
@@ -100,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "xcb" x11Support)
   ];
 
-  doCheck = false;
+  doCheck = true;
 
   nativeInstallCheckInputs = [
     versionCheckHook
