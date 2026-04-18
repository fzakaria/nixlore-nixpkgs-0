From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-user-dirs: 0.19 -> 0.20
Date: Sat, 18 Apr 2026 19:43:04 +0000
Message-ID: <511218.patch.55e87a1daae1@nixpkgs.nixlore.dev>
In-Reply-To: <511218@nixpkgs.nixlore.dev>
References: <511218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511218/commits/55e87a1daae1589b1770b76df5fd5578948ab454
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream got rid of the autoconf-based build system, and also
the xdg-user-dirs.service substitution is no longer needed since they
substitute it with the value of @bindir@ now.
---
 pkgs/by-name/xd/xdg-user-dirs/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
index e31ff0f1be71..28b17fca422a 100644
--- a/pkgs/by-name/xd/xdg-user-dirs/package.nix
+++ b/pkgs/by-name/xd/xdg-user-dirs/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-user-dirs";
-  version = "0.19";
+  version = "0.20";
 
   src = fetchurl {
     url = "https://user-dirs.freedesktop.org/releases/xdg-user-dirs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-6S3rkpwQ1LKTKTl6+KJYUQEkf35hd6xvHSjoITDtjBk=";
+    hash = "sha256-uONChiePT+8+G/6WhcOVzMDrUMFNOi+0lT3QD7/Trzk=";
   };
 
   outputs = [
@@ -52,9 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram "$out/bin/xdg-user-dirs-update" \
       --suffix XDG_CONFIG_DIRS : "$out/etc/xdg"
 
-    substituteInPlace "$out/lib/systemd/user/xdg-user-dirs.service" \
-      --replace-fail "/usr/bin/xdg-user-dirs-update" "$out/bin/xdg-user-dirs-update"
-
     # Autostart, because the installed service is never explicitly enabled in NixOS
     substituteInPlace "$out/etc/xdg/autostart/xdg-user-dirs.desktop" \
       --replace-fail "X-systemd-skip=true" "X-systemd-skip=false"
