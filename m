From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] budgie-control-center: Support JXL
Date: Sat, 19 Sep 2026 10:53:58 +0000
Message-ID: <564889.patch.e49e25592d29@nixpkgs.nixlore.dev>
In-Reply-To: <564889@nixpkgs.nixlore.dev>
References: <564889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564889/commits/e49e25592d29407cea7655fa2fda767199baec14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for budgie-backgrounds 4.x, which uses jxl by default.
---
 pkgs/by-name/bu/budgie-control-center/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index 271bee669ad4..3ff07ac6650b 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -29,6 +29,7 @@
   libgtop,
   libgudev,
   libhandy,
+  libjxl,
   libkrb5,
   libnma,
   libpulseaudio,
@@ -148,6 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     export GDK_PIXBUF_MODULE_FILE="${
       gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
         extraLoaders = [
+          libjxl
           librsvg
           webp-pixbuf-loader
         ];
