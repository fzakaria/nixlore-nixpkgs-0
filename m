From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-shell-extensions: fix build for gnome 50
Date: Mon, 18 May 2026 08:27:14 +0000
Message-ID: <521494.patch.dfe855daed87@nixpkgs.nixlore.dev>
In-Reply-To: <521494@nixpkgs.nixlore.dev>
References: <521494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521494/commits/dfe855daed873e0ae4ce3beaa664c26dcaaac5b0
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-shell-extensions/fix_gmenu.patch       | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch b/pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch
index 189c05b09904..ff474a11c839 100644
--- a/pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch
+++ b/pkgs/by-name/gn/gnome-shell-extensions/fix_gmenu.patch
@@ -1,22 +1,23 @@
 diff --git a/extensions/apps-menu/extension.js b/extensions/apps-menu/extension.js
-index 6eb58f1..28e1195 100644
+index da41451..8466b4b 100644
 --- a/extensions/apps-menu/extension.js
 +++ b/extensions/apps-menu/extension.js
-@@ -10,7 +10,7 @@ import Atk from 'gi://Atk';
+@@ -9,7 +9,7 @@ import Atk from 'gi://Atk';
  import Clutter from 'gi://Clutter';
  import Gio from 'gi://Gio';
  import GLib from 'gi://GLib';
 -import GMenu from 'gi://GMenu';
 +import GIRepository from 'gi://GIRepository';
  import GObject from 'gi://GObject';
- import Gtk from 'gi://Gtk';
  import Meta from 'gi://Meta';
-@@ -25,6 +25,8 @@ import * as Main from 'resource:///org/gnome/shell/ui/main.js';
+ import Shell from 'gi://Shell';
+@@ -23,6 +23,9 @@ import * as Main from 'resource:///org/gnome/shell/ui/main.js';
  import * as PanelMenu from 'resource:///org/gnome/shell/ui/panelMenu.js';
  import * as PopupMenu from 'resource:///org/gnome/shell/ui/popupMenu.js';
  
 +GIRepository.Repository.dup_default().prepend_search_path('@gmenu_path@');
 +const {default: GMenu} = await import('gi://GMenu');
- const appSys = Shell.AppSystem.get_default();
- 
++
  const APPLICATION_ICON_SIZE = 32;
+ const HORIZ_FACTOR = 5;
+ const MENU_HEIGHT_OFFSET = 132;
