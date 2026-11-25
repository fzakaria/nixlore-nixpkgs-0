From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qr-backup: use graphicsmagick-imagemagick-compat
Date: Wed, 25 Nov 2026 15:39:53 +0000
Message-ID: <593136.patch.e5a41e391edc@nixpkgs.nixlore.dev>
In-Reply-To: <593136@nixpkgs.nixlore.dev>
References: <593136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593136/commits/e5a41e391edc578cc89ee05b37dcba2e2c763856
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imagemagick 7.1.2-36 incorrectly converts multipage PDF files (https://github.com/ImageMagick/ImageMagick/issues/9124),
which breaks qr-backup.  The issue in this package can be avoided by temporarily switching to
graphicsmagick-imagemagick-compat.
---
 pkgs/by-name/qr/qr-backup/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qr/qr-backup/package.nix b/pkgs/by-name/qr/qr-backup/package.nix
index 85536fd4b497..6bd6488f8769 100644
--- a/pkgs/by-name/qr/qr-backup/package.nix
+++ b/pkgs/by-name/qr/qr-backup/package.nix
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.reedsolo
     which
     zbar
-    imagemagickBig
+    graphicsmagick-imagemagick-compat
     gnupg
   ];
 
