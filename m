From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gnomeExtensions.applications-menu: fix GIRepository `prepend_search_path` call
Date: Sat, 15 Nov 2025 01:31:43 +0000
Message-ID: <461784.patch.0136004fbb8b@nixpkgs.nixlore.dev>
In-Reply-To: <461784@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784/commits/0136004fbb8b8e09db3c57fa38f8a9c4c6d8eefd
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...apps-menu_at_gnome-shell-extensions.gcampax.github.com.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/apps-menu_at_gnome-shell-extensions.gcampax.github.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/apps-menu_at_gnome-shell-extensions.gcampax.github.com.patch
index 58f539d1525f..66f5ba3d7eba 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/apps-menu_at_gnome-shell-extensions.gcampax.github.com.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/apps-menu_at_gnome-shell-extensions.gcampax.github.com.patch
@@ -9,7 +9,7 @@ index c608441..2b25335 100644
 -import GMenu from 'gi://GMenu';
 +
 +import GIRepository from 'gi://GIRepository';
-+GIRepository.Repository.prepend_search_path('@gmenu_path@');
++GIRepository.Repository.dup_default().prepend_search_path('@gmenu_path@');
 +const {default: GMenu} = await import('gi://GMenu');
 +
  import GObject from 'gi://GObject';
