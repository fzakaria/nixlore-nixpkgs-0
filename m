From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vdrPlugins.softhddevice: 2.5.0 -> 2.6.0
Date: Sun, 08 Nov 2026 21:47:23 +0000
Message-ID: <585136.patch.95bb2e873ce6@nixpkgs.nixlore.dev>
In-Reply-To: <585136@nixpkgs.nixlore.dev>
References: <585136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585136/commits/95bb2e873ce6ef19de852a9314cc312c1365a482
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdr/softhddevice/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vd/vdr/softhddevice/default.nix b/pkgs/by-name/vd/vdr/softhddevice/default.nix
index 47332670d014..60d57fc2d826 100644
--- a/pkgs/by-name/vd/vdr/softhddevice/default.nix
+++ b/pkgs/by-name/vd/vdr/softhddevice/default.nix
@@ -13,18 +13,21 @@
   libxcb,
   libGL,
   libGLU,
+  pkg-config,
 }:
 stdenv.mkDerivation rec {
   pname = "vdr-softhddevice";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "ua0lnj";
     repo = "vdr-plugin-softhddevice";
-    sha256 = "sha256-vicHneEZZHTraffUek77QDZdv/xZGzN102nbr1Bkfzo=";
+    hash = "sha256-MltcTiQ2tnH+wPdPwgOH1qb+aTOdo4zJizZQ3bI1JIU=";
     rev = "v${version}";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     vdr
     libxcb-wm
@@ -38,7 +41,10 @@ stdenv.mkDerivation rec {
     libGLU
   ];
 
-  makeFlags = [ "DESTDIR=$(out)" ];
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "INCDIR=${vdr.dev}/include"
+  ];
 
   postPatch = ''
     substituteInPlace softhddev.c \
