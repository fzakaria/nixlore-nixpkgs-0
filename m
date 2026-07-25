From: "krecony" <55319736+krecony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.copyous: use libgda5
Date: Sat, 25 Jul 2026 21:22:49 +0000
Message-ID: <545762.patch.d6bdc534bacf@nixpkgs.nixlore.dev>
In-Reply-To: <545762@nixpkgs.nixlore.dev>
References: <545762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545762/commits/d6bdc534bacfaaf87928b43eb8b86b6f6381fcbb
X-GitHub-Login: krecony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some users experience a GNOME Shell crash when Copyous starts using Gda
6. Copyous officially supports both Gda 5 and Gda 6, and using Gda 5
avoids the crash.

Assisted-by: ChatGPT (OpenAI GPT-5)
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 696cff422607..7d2816dd4668 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -13,7 +13,7 @@
   gobject-introspection,
   gsound,
   hddtemp,
-  libgda6,
+  libgda5,
   libgtop,
   libhandy,
   liquidctl,
@@ -71,12 +71,12 @@ lib.trivial.pipe super [
 
   (patchExtension "copyous@boerdereinar.dev" (old: {
     buildInputs = [
-      libgda6
+      libgda5
       gsound
     ];
     preInstall = ''
-      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda6}/lib/girepository-1.0');\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/preferences/dependencies/dependencies.js
-      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda6}/lib/girepository-1.0');\n" lib/database/entryTracker.js
+      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda5}/lib/girepository-1.0');\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/preferences/dependencies/dependencies.js
+      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda5}/lib/girepository-1.0');\n" lib/database/entryTracker.js
       sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/common/sound.js
       sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/preferences/general/feedbackSettings.js
     '';
