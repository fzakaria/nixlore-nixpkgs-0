From: =?utf-8?q?Jo=C3=ABl_Miramon?= <joel@miramon.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.copyous: use override to fix dependencies
Date: Thu, 11 Dec 2025 15:55:28 +0000
Message-ID: <469919.patch.1180a5a66a9c@nixpkgs.nixlore.dev>
In-Reply-To: <469919@nixpkgs.nixlore.dev>
References: <469919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469919/commits/1180a5a66a9c9de168ae8671414236d1f599a2d8
X-GitHub-Login: jmir1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/extensionOverrides.nix       | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 494262b34a28..bb7af3958545 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -11,7 +11,9 @@
   gtk3,
   nautilus,
   gobject-introspection,
+  gsound,
   hddtemp,
+  libgda6,
   libgtop,
   libhandy,
   liquidctl,
@@ -65,6 +67,19 @@ lib.trivial.pipe super [
     meta.maintainers = with lib.maintainers; [ eperuffo ];
   }))
 
+  (patchExtension "copyous@boerdereinar.dev" (old: {
+    buildInputs = [
+      libgda6
+      gsound
+    ];
+    preInstall = ''
+        sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda6}/lib/girepository-1.0');\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/preferences/dependencies/dependencies.js
+      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda6}/lib/girepository-1.0');\n" lib/misc/db.js
+      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/common/sound.js
+      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/preferences/general/feedbackSettings.js
+    '';
+  }))
+
   (patchExtension "dash-to-dock@micxgx.gmail.com" (old: {
     meta.maintainers = with lib.maintainers; [ rhoriguchi ];
   }))
