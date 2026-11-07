From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xppen_4: 4.0.7-250117 -> 4.0.15-260422
Date: Sat, 07 Nov 2026 10:11:06 +0000
Message-ID: <584365.patch.1e7724c2b558@nixpkgs.nixlore.dev>
In-Reply-To: <584365@nixpkgs.nixlore.dev>
References: <584365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584365/commits/1e7724c2b558f60cb95e7d2cfc036db490cfe372
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xppen/default.nix | 6 +++---
 pkgs/applications/misc/xppen/generic.nix | 6 ++++++
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xppen/default.nix b/pkgs/applications/misc/xppen/default.nix
index 27bc92f168b3..fb4c45d897e0 100644
--- a/pkgs/applications/misc/xppen/default.nix
+++ b/pkgs/applications/misc/xppen/default.nix
@@ -12,8 +12,8 @@
   };
   xppen_4 = callPackage ./generic.nix {
     pname = "xppen_4";
-    version = "4.0.7-250117";
-    url = "https://www.xp-pen.com/download/file.html?id=3652&pid=1211&ext=gz";
-    hash = "sha256-sH05Qquo2u0npSlv8Par/mn1w/ESO9g42CCGwBauHhU=";
+    version = "4.0.15-260422";
+    url = "https://download01.xp-pen.com/file/2026/04/XPPenLinux4.0.15-260422.tar.gz";
+    hash = "sha256-vM1Lf2Nh/KqnENIZuhG8HehByv+XIukLtmpPlsIU9x0=";
   };
 }
diff --git a/pkgs/applications/misc/xppen/generic.nix b/pkgs/applications/misc/xppen/generic.nix
index 8dd7b39b14fe..84ad87d0e46d 100644
--- a/pkgs/applications/misc/xppen/generic.nix
+++ b/pkgs/applications/misc/xppen/generic.nix
@@ -5,6 +5,8 @@
   autoPatchelfHook,
   qt5,
   libusb1,
+  libxrandr,
+  libxtst,
   pname,
   version,
   url,
@@ -28,6 +30,10 @@ stdenv.mkDerivation {
   buildInputs = [
     qt5.qtbase
     libusb1
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "4") [
+    libxrandr
+    libxtst
   ];
 
   dontConfigure = true;
