From: "Daniel Lowry" <development@daniellowry.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-user-dirs: 0.19 -> 0.20
Date: Wed, 13 May 2026 23:45:35 +0000
Message-ID: <519953.patch.d585058f3a1f@nixpkgs.nixlore.dev>
In-Reply-To: <519953@nixpkgs.nixlore.dev>
References: <519953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519953/commits/d585058f3a1f0533026b719adf8ed3313f176571
X-GitHub-Login: dandyrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-user-dirs has been updated to create the "Projects" directory by
default. Support for this has been in the code base since 2007.
---
 pkgs/by-name/xd/xdg-user-dirs/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
index 94b9c4ca7233..855144f5ace2 100644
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
