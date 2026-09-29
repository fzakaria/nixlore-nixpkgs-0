From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] pulseaudio: switch to finalAttrs
Date: Tue, 29 Sep 2026 02:58:09 +0000
Message-ID: <568091.patch.4edc5d745d97@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/4edc5d745d9722a7fb5ad3a46c0fc3832987a699
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit db9f6cece1e1778f70b1cbd928474e2c13cca503)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 6aeb32f26f49..8525548c415a 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -75,12 +75,12 @@
 
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "${lib.optionalString libOnly "lib"}pulseaudio";
   version = "17.0";
 
   src = fetchurl {
-    url = "https://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
+    url = "https://freedesktop.org/software/pulseaudio/releases/pulseaudio-${finalAttrs.version}.tar.xz";
     hash = "sha256-BTeU1mcaPjl9hJ5HioC4KmPLnYyilr01tzMXu1zrh7U=";
   };
 
@@ -261,7 +261,7 @@ stdenv.mkDerivation rec {
   preFixup =
     lib.optionalString gsettingsSupport ''
       wrapProgram $out/libexec/pulse/gsettings-helper \
-       --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${pname}-${version}" \
+       --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}" \
        --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
     ''
     # add .so symlinks for modules to be found under macOS
@@ -310,4 +310,4 @@ stdenv.mkDerivation rec {
       one are easily achieved using a sound server.
     '';
   };
-}
+})
