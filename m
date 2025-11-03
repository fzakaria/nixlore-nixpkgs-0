From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsgi, nixos/librespeed: Replace lib.elem with lib.any for predicate matching
Date: Mon, 03 Nov 2025 15:30:44 +0000
Message-ID: <458135.patch.aff9432b887c@nixpkgs.nixlore.dev>
In-Reply-To: <458135@nixpkgs.nixlore.dev>
References: <458135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458135/commits/aff9432b887c3e954d6368b56351e6c497ffad56
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.elem` can only be used for searching for an exact element in a
list. In these two cases, we're matching on the `name` property however,
so we have to use `lib.any` instead. See
https://github.com/NixOS/nixpkgs/commit/4160763d74f6ec3618dccd101ea299161290650d.

Fixes https://hydra.nixos.org/build/311475077
---
 nixos/modules/services/web-apps/librespeed.nix | 4 ++--
 pkgs/by-name/uw/uwsgi/package.nix              | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
index 2f7658339751..1ffc382a3d8e 100644
--- a/nixos/modules/services/web-apps/librespeed.nix
+++ b/nixos/modules/services/web-apps/librespeed.nix
@@ -338,10 +338,10 @@ in
                 proxy_buffering off;
                 proxy_request_buffering off;
               ''
-              + lib.optionalString (lib.elem "brotli" config.services.nginx.additionalModules) ''
+              + lib.optionalString (lib.any (m: m.name == "brotli") config.services.nginx.additionalModules) ''
                 brotli off;
               ''
-              + lib.optionalString (lib.elem "zstd" config.services.nginx.additionalModules) ''
+              + lib.optionalString (lib.any (m: m.name == "zstd") config.services.nginx.additionalModules) ''
                 zstd off;
               '';
             };
diff --git a/pkgs/by-name/uw/uwsgi/package.nix b/pkgs/by-name/uw/uwsgi/package.nix
index 593835879c79..84f42a4915df 100644
--- a/pkgs/by-name/uw/uwsgi/package.nix
+++ b/pkgs/by-name/uw/uwsgi/package.nix
@@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # this is a hack to make the php plugin link with session.so (which on nixos is a separate package)
   # the hack works in coordination with ./additional-php-ldflags.patch
-  UWSGICONFIG_PHP_LDFLAGS = lib.optionalString (lib.elem "php" needed) (
+  UWSGICONFIG_PHP_LDFLAGS = lib.optionalString (lib.any (x: x.name == "php") needed) (
     lib.concatStringsSep "," [
       "-Wl"
       "-rpath=${php-embed.extensions.session}/lib/php/extensions/"
@@ -176,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postFixup = lib.optionalString (lib.elem "php" needed) ''
+  postFixup = lib.optionalString (lib.any (x: x.name == "php") needed) ''
     wrapProgram $out/bin/uwsgi --set PHP_INI_SCAN_DIR ${php-embed}/lib
   '';
 
