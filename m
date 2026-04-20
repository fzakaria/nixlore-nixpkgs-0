From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] wargus: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:32 +0000
Message-ID: <511832.patch.ea9f373e851b@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/ea9f373e851b766f7260a54de5270aae3b90f359
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wargus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wargus/package.nix b/pkgs/by-name/wa/wargus/package.nix
index 3119d1b833d2..aec9b366d3a7 100644
--- a/pkgs/by-name/wa/wargus/package.nix
+++ b/pkgs/by-name/wa/wargus/package.nix
@@ -8,7 +8,7 @@
   runCommand,
   unzip,
   bchunk,
-  p7zip,
+  _7zz,
   cmake,
   pkg-config,
   makeWrapper,
@@ -35,7 +35,7 @@ let
         buildInputs = [
           unzip
           bchunk
-          p7zip
+          _7zz
         ];
         meta.license = lib.licenses.unfree;
       }
@@ -43,7 +43,7 @@ let
         unzip ${dataDownload} "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue}
         bchunk "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue} WC2BTDP
         rm -r Warcraft.II.Tides.of.Darkness
-        7z x WC2BTDP01.iso
+        7zz x WC2BTDP01.iso
         rm WC2BTDP*.{iso,cdr}
         cp -r DATA $out
       '';
