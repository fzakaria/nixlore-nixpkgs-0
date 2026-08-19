From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm: 1.33.0 -> 1.33.1
Date: Wed, 19 Aug 2026 16:02:34 +0000
Message-ID: <554351.patch.c245dbe943bc@nixpkgs.nixlore.dev>
In-Reply-To: <554351@nixpkgs.nixlore.dev>
References: <554351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554351/commits/c245dbe943bce9a470dba9fd78b0c9778dea7609
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ubuntu/lightdm/compare/1.33.0...1.33.1
---
 pkgs/by-name/li/lightdm/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/lightdm/package.nix b/pkgs/by-name/li/lightdm/package.nix
index 5012dcd2c4d3..8008653160cf 100644
--- a/pkgs/by-name/li/lightdm/package.nix
+++ b/pkgs/by-name/li/lightdm/package.nix
@@ -39,7 +39,7 @@ assert !(withQt5 && withQt6);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lightdm";
-  version = "1.33.0";
+  version = "1.33.1";
 
   outputs = [
     "out"
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ubuntu";
     repo = "lightdm";
     tag = finalAttrs.version;
-    hash = "sha256-/OgG3jtqxCl3tAXHs+LaAkEAAun+bsUm5pZBffv1AWg=";
+    hash = "sha256-/p5/V2KNRkm1cP9/Ld3crfAxAdHYc2mFyNl1rV6QXr0=";
   };
 
   nativeBuildInputs = [
@@ -127,12 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace src/shared-data-manager.c \
       --replace-fail /bin/rm ${busybox}/bin/rm
-
-    # Fix switching users
-    # https://github.com/ubuntu/lightdm/pull/454
-    substituteInPlace src/lightdm.c --replace-fail \
-      "gboolean can_multi_session = login1_seat_get_can_multi_session (login1_seat);" \
-      "gboolean can_multi_session = TRUE;"
   '';
 
   postInstall = ''
