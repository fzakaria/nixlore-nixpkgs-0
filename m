From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gnomeExtensions.copyous: remove libgda dependency
Date: Sun, 25 Oct 2026 16:14:15 +0000
Message-ID: <578874.patch.39919623417d@nixpkgs.nixlore.dev>
In-Reply-To: <578874@nixpkgs.nixlore.dev>
References: <578874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578874/commits/39919623417de2c7cf7a57ea865a4e65b16ac32f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GDA backend depends on libgda, which has been
effectively unmaintained upstream since December 2023 [1], which I find
problematic for a database client library.

As an alternative, users can use the JSON backend instead [2].

[1] https://gitlab.gnome.org/GNOME/libgda/-/commits/master
[2] https://github.com/boerdereinar/copyous/pull/97
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 7f9d5f46553c..da0c2d70ffce 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -13,7 +13,6 @@
   gobject-introspection,
   gsound,
   hddtemp,
-  libgda6,
   libgtop,
   libhandy,
   liquidctl,
@@ -79,12 +78,9 @@ lib.trivial.pipe super [
 
   (patchExtension "copyous@boerdereinar.dev" (old: {
     buildInputs = [
-      libgda6
       gsound
     ];
     preInstall = ''
-      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda6}/lib/girepository-1.0');\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/preferences/dependencies/dependencies.js
-      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda6}/lib/girepository-1.0');\n" lib/database/entryTracker.js
       sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/common/sound.js
       sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/preferences/general/feedbackSettings.js
     '';
