From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ventoy: 1.1.12 -> 1.1.17
Date: Wed, 12 Aug 2026 22:56:50 +0000
Message-ID: <552054.patch.e54aedcc4685@nixpkgs.nixlore.dev>
In-Reply-To: <552054@nixpkgs.nixlore.dev>
References: <552054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552054/commits/e54aedcc4685a6b0a3e99f9a7071df47781be2a1
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ventoy/Ventoy/releases/tag/v1.1.17

Regenerate the nixos-sanitization patch's Ventoy2Disk.sh hunk: upstream
dropped the trailing $OLDDIR cd-back block in this release, so the
1.1.12-based hunk no longer applied. The other five patched files are
byte-identical between 1.1.12 and 1.1.17.
---
 .../ve/ventoy/000-nixos-sanitization.patch        | 15 ++++-----------
 pkgs/by-name/ve/ventoy/package.nix                |  4 ++--
 2 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ve/ventoy/000-nixos-sanitization.patch b/pkgs/by-name/ve/ventoy/000-nixos-sanitization.patch
index a7a9f99fa871..e547e36f1d4d 100644
--- a/pkgs/by-name/ve/ventoy/000-nixos-sanitization.patch
+++ b/pkgs/by-name/ve/ventoy/000-nixos-sanitization.patch
@@ -161,10 +161,10 @@ diff --color -Naur ventoy-1.1.12-old/tool/VentoyWorker.sh ventoy-1.1.12-new/tool
  
      check_umount_disk "$DISK"
      
-diff --color -Naur ventoy-1.1.12-old/Ventoy2Disk.sh ventoy-1.1.12-new/Ventoy2Disk.sh
---- ventoy-1.1.12-old/Ventoy2Disk.sh	2026-04-24 18:49:51.366082120 +0100
-+++ ventoy-1.1.12-new/Ventoy2Disk.sh	2026-04-24 20:19:55.219025537 +0100
-@@ -32,66 +32,4 @@
+diff --color -Naur ventoy-1.1.17-old/Ventoy2Disk.sh ventoy-1.1.17-new/Ventoy2Disk.sh
+--- ventoy-1.1.17-old/Ventoy2Disk.sh	2026-08-13 01:33:02.176591073 +0300
++++ ventoy-1.1.17-new/Ventoy2Disk.sh	2026-08-13 01:33:02.179127365 +0300
+@@ -30,59 +30,4 @@
  echo '**********************************************'
  echo ''
  
@@ -224,13 +224,6 @@ diff --color -Naur ventoy-1.1.12-old/Ventoy2Disk.sh ventoy-1.1.12-new/Ventoy2Dis
 -else
 -    ash ./tool/VentoyWorker.sh $*
 -fi
--
--if [ -n "$OLDDIR" ]; then 
--    CURDIR=$(pwd)
--    if [ "$CURDIR" != "$OLDDIR" ]; then
--        cd "$OLDDIR"
--    fi
--fi
 +./tool/VentoyWorker.sh $*
 diff --color -Naur ventoy-1.1.12-old/VentoyPlugson.sh ventoy-1.1.12-new/VentoyPlugson.sh
 --- ventoy-1.1.12-old/VentoyPlugson.sh	2026-04-24 18:49:51.367031295 +0100
diff --git a/pkgs/by-name/ve/ventoy/package.nix b/pkgs/by-name/ve/ventoy/package.nix
index 902530ecadc5..1858b232bf70 100644
--- a/pkgs/by-name/ve/ventoy/package.nix
+++ b/pkgs/by-name/ve/ventoy/package.nix
@@ -59,11 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
     "ventoy"
     + optionalString (defaultGuiType == "gtk3") "-gtk3"
     + optionalString (defaultGuiType == "qt5") "-qt5";
-  version = "1.1.12";
+  version = "1.1.17";
 
   src = fetchurl {
     url = "https://github.com/ventoy/Ventoy/releases/download/v${finalAttrs.version}/ventoy-${finalAttrs.version}-linux.tar.gz";
-    hash = "sha256-BGILVGvMXu61lxdnWVs3E+495xWAqCRJBTxTp8sy/Nk=";
+    hash = "sha256-f7TtCM72prTTndGSYNjIApGnjf35r31GFXHiPLvEOAU=";
   };
 
   patches = [
