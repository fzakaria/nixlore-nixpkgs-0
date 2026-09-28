From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] ttf2pt1: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:24 +0000
Message-ID: <568021.patch.7fdf545ae516@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/7fdf545ae5167dd83ea04b2d0b43f9bb8f8a99b3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf2pt1/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/ttf2pt1/package.nix b/pkgs/by-name/tt/ttf2pt1/package.nix
index c04bd07949c1..efaf1d040f6e 100644
--- a/pkgs/by-name/tt/ttf2pt1/package.nix
+++ b/pkgs/by-name/tt/ttf2pt1/package.nix
@@ -49,10 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://ttf2pt1.sourceforge.net/index.html";
     license = with lib.licenses; [
       gpl2Plus
-      {
+      (lib.licenses.mkLicense {
+        shortName = "ttf2pt1";
         fullName = "ttf2pt1 License";
         url = "https://git.altlinux.org/gears/t/ttf2pt1.git?p=ttf2pt1.git;a=blob;f=ttf2pt1/COPYRIGHT;h=75e8f38e5a7638ee7d23892c86442ddcc35f4761;hb=f3cdb9f16159edf8115dc81520be9af791e846b2";
-      }
+      })
     ];
     platforms = lib.platforms.linux;
   };
