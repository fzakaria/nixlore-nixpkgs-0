From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] php8*Extensions.imagick: 3.7.0 -> 3.8.0
Date: Thu, 04 Sep 2025 07:52:52 +0000
Message-ID: <440080.patch.9ee2ccadd792@nixpkgs.nixlore.dev>
In-Reply-To: <440080@nixpkgs.nixlore.dev>
References: <440080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440080/commits/9ee2ccadd79242e959d2994bebad2bf1d14f1135
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://pecl.php.net/package-changelog.php?package=imagick&release=3.8.0
---
 pkgs/development/php-packages/imagick/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/php-packages/imagick/default.nix b/pkgs/development/php-packages/imagick/default.nix
index 698620e1b93c..9cee585f0b73 100644
--- a/pkgs/development/php-packages/imagick/default.nix
+++ b/pkgs/development/php-packages/imagick/default.nix
@@ -11,23 +11,13 @@
 buildPecl {
   pname = "imagick";
 
-  version = "3.7.0";
-  sha256 = "sha256-WjZDVBCQKdIkvLsuguFbJIvptkEif0XmNCXAZTF5LT4=";
+  version = "3.8.0";
+  sha256 = "sha256-vaZ0YchU8g1hBXgrdpxST8NziLddRIHZUWRNIWf/7sY=";
 
   configureFlags = [ "--with-imagick=${imagemagick.dev}" ];
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ pcre2 ];
 
-  patches = lib.optionals (lib.versionAtLeast php.version "8.4") [
-    # PHP 8.4 compatibility patch based on https://github.com/Imagick/imagick/pull/690
-    # These is also an alternative https://github.com/Imagick/imagick/pull/704
-    # Which includes more changes but doesn't apply cleanly.
-    (fetchpatch {
-      url = "https://github.com/Imagick/imagick/commit/65e27f2bc02e7e8f1bf64e26e359e42a1331fca1.patch";
-      hash = "sha256-I0FwdqtQ/Y/QVkCl+nWPBIxsdQY6qcjdwiA/BaLNl7g=";
-    })
-  ];
-
   meta = with lib; {
     description = "Imagick is a native php extension to create and modify images using the ImageMagick API";
     license = licenses.php301;
