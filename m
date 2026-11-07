From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xppen_{3,4}: generate link from version
Date: Sat, 07 Nov 2026 10:11:07 +0000
Message-ID: <584365.patch.56e40584cf88@nixpkgs.nixlore.dev>
In-Reply-To: <584365@nixpkgs.nixlore.dev>
References: <584365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584365/commits/56e40584cf888b998c70cdda571f358c3b705162
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The download link has changed that removed the ID parameter, we have all
the info from the version to generate it.
Hashes are unchanged.
---
 pkgs/applications/misc/xppen/default.nix | 2 --
 pkgs/applications/misc/xppen/generic.nix | 9 ++++++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/xppen/default.nix b/pkgs/applications/misc/xppen/default.nix
index fb4c45d897e0..3367e2b50306 100644
--- a/pkgs/applications/misc/xppen/default.nix
+++ b/pkgs/applications/misc/xppen/default.nix
@@ -7,13 +7,11 @@
   xppen_3 = callPackage ./generic.nix {
     pname = "xppen_3";
     version = "3.4.9-240607";
-    url = "https://www.xp-pen.com/download/file.html?id=2901&pid=819&ext=gz";
     hash = "sha256-ZXeTlDjhryXamb7x2LxDdOtf8R9rgKPyUsdx96XchWM=";
   };
   xppen_4 = callPackage ./generic.nix {
     pname = "xppen_4";
     version = "4.0.15-260422";
-    url = "https://download01.xp-pen.com/file/2026/04/XPPenLinux4.0.15-260422.tar.gz";
     hash = "sha256-vM1Lf2Nh/KqnENIZuhG8HehByv+XIukLtmpPlsIU9x0=";
   };
 }
diff --git a/pkgs/applications/misc/xppen/generic.nix b/pkgs/applications/misc/xppen/generic.nix
index 84ad87d0e46d..a330f9d4b315 100644
--- a/pkgs/applications/misc/xppen/generic.nix
+++ b/pkgs/applications/misc/xppen/generic.nix
@@ -9,16 +9,19 @@
   libxtst,
   pname,
   version,
-  url,
   hash,
 }:
 
+let
+  date = lib.last (lib.splitString "-" version);
+  year20xx = lib.substring 0 2 date;
+  month = lib.substring 2 2 date;
+  url = "https://download01.xp-pen.com/file/20${year20xx}/${month}/XPPenLinux${version}.tar.gz";
+in
 stdenv.mkDerivation {
   inherit pname version;
 
   src = fetchzip {
-    name = "XPPenLinux${version}.tar.gz";
-    extension = "tar.gz";
     inherit url hash;
   };
 
