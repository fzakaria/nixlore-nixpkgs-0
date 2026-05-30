From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiftags: fix build
Date: Sat, 30 May 2026 01:21:29 +0000
Message-ID: <525797.patch.03590db012a5@nixpkgs.nixlore.dev>
In-Reply-To: <525797@nixpkgs.nixlore.dev>
References: <525797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525797/commits/03590db012a5020adb1574d5321c7615f2da5d6a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82a80bcbf511afbe1b1d07093ab00bd6424190c5)
---
 pkgs/by-name/ex/exiftags/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ex/exiftags/package.nix b/pkgs/by-name/ex/exiftags/package.nix
index 6479cfd3356f..4e454eec54bf 100644
--- a/pkgs/by-name/ex/exiftags/package.nix
+++ b/pkgs/by-name/ex/exiftags/package.nix
@@ -15,6 +15,12 @@ stdenv.mkDerivation rec {
 
   patchPhase = ''
     sed -i -e s@/usr/local@$out@ Makefile
+
+    substituteInPlace makers.h \
+      --replace-fail "void (*propfun)();" "void (*propfun)(struct exifprop *, struct exiftags *);" \
+      --replace-fail "struct ifd *(*ifdfun)();" "struct ifd *(*ifdfun)(u_int32_t, struct tiffmeta *);"
+    substituteInPlace canon.c \
+      --replace-fail "int (*valfun)()" "int (*valfun)(struct exifprop *, struct exifprop *, unsigned char *, struct exiftags *)"
   '';
 
   preInstall = ''
