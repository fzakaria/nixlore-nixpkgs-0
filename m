From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gwyddion: remove libunique support
Date: Wed, 12 Aug 2026 02:13:30 +0000
Message-ID: <551715.patch.a36bbee9d277@nixpkgs.nixlore.dev>
In-Reply-To: <551715@nixpkgs.nixlore.dev>
References: <551715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551715/commits/a36bbee9d2773a988117bbb1d37b5559c67e385b
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prerequisite for dropping libunique, listed as optional and even though
we had it by default, I don't think we lose much by removing this.
---
 pkgs/by-name/gw/gwyddion/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 429a93c0ce87..0d94a37c47d2 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -14,7 +14,6 @@
   libxml2,
   libwebpSupport ? true,
   libwebp,
-  # libxmu is not used if libunique is.
   libXmuSupport ? false,
   libxmu,
   libxsltSupport ? true,
@@ -23,8 +22,6 @@
   cfitsio,
   zlibSupport ? true,
   zlib,
-  libuniqueSupport ? true,
-  libunique,
   libpngSupport ? true,
   libpng,
   openglSupport ? !stdenv.hostPlatform.isDarwin,
@@ -61,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional libxml2Support libxml2
   ++ lib.optional libwebpSupport libwebp
   ++ lib.optional zlibSupport zlib
-  ++ lib.optional libuniqueSupport libunique
   ++ lib.optional libzipSupport libzip;
 
   # This patch corrects problems with python support, but should apply cleanly
