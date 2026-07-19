From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] gnomeExtensions.desktop-icons-ng-ding: update patch
Date: Sun, 19 Jul 2026 17:39:08 +0000
Message-ID: <543561.patch.766cbd52381d@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561/commits/766cbd52381de782bd9bf65f802c1a52852557e7
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/extensionOverrides.nix   |  1 -
 .../ding_at_rastersoft.com.patch              | 28 ++++---------------
 2 files changed, 6 insertions(+), 23 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 1a453fe9a1fc..7664c6488a07 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -109,7 +109,6 @@ lib.trivial.pipe super [
         xdg_utils = xdg-utils;
         gtk3_gsettings_path = glib.getSchemaPath gtk3;
         nautilus_gsettings_path = glib.getSchemaPath nautilus;
-        typelib_path = "${gtk3}/lib/girepository-1.0";
       })
     ];
   }))
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/ding_at_rastersoft.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/ding_at_rastersoft.com.patch
index b8510ea788ec..b15750687b47 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/ding_at_rastersoft.com.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/ding_at_rastersoft.com.patch
@@ -9,23 +9,15 @@ index 56875b5..3216e79 100755
  /* DING: Desktop Icons New Generation for GNOME Shell
   *
 diff --git a/app/ding.js b/app/ding.js
-index 9a1550a..7bd25fc 100755
+index 6bf7309..923e0b6 100755
 --- a/app/ding.js
 +++ b/app/ding.js
 @@ -1,4 +1,4 @@
 -#!/usr/bin/env gjs
 +#!@gjs@/bin/gjs
- 
+
  /* DING: Desktop Icons New Generation for GNOME Shell
   *
-@@ -18,6 +18,7 @@
-  * along with this program.  If not, see <http://www.gnu.org/licenses/>.
-  */
- 'use strict';
-+imports.gi.GIRepository.Repository.dup_default().prepend_search_path('@typelib_path@');
- imports.gi.versions.Gtk = '3.0';
- const Gtk = imports.gi.Gtk;
- const Gio = imports.gi.Gio;
 diff --git a/app/fileItemMenu.js b/app/fileItemMenu.js
 index 4fae9ef..5127eff 100644
 --- a/app/fileItemMenu.js
@@ -67,26 +59,18 @@ index 94ec3c7..823dd5c 100644
          nautilusCompression = null;
      } else {
 diff --git a/extension.js b/extension.js
-index 0f8a317..c768649 100644
+index d6cb19c..ea9a93a 100644
 --- a/extension.js
 +++ b/extension.js
-@@ -17,6 +17,7 @@
-  */
- 'use strict';
- import Clutter from 'gi://Clutter'
-+import GIRepository from 'gi://GIRepository';
- import GLib from 'gi://GLib'
- import Gio from 'gi://Gio'
- import Meta from 'gi://Meta'
-@@ -396,9 +397,9 @@ export default class DING extends Extension {
+@@ -297,9 +297,9 @@ export default class DING extends Extension {
                      contents += String.fromCharCode(readData[i]);
                  }
              }
 -            let path = `gjs ${GLib.build_filenamev([this.path, 'app', 'ding.js'])}`;
 +            let path = `@gjs@/bin/gjs ${GLib.build_filenamev([this.path, 'app', 'ding.js'])}`;
              if (contents.startsWith(path)) {
--                let proc = new Gio.Subprocess({argv: ['/bin/kill', filename]});
-+                let proc = new Gio.Subprocess({argv: ['@util_linux@/bin/kill', filename]});
+-                let proc = new Gio.Subprocess({ argv: ['/bin/kill', filename] });
++                let proc = new Gio.Subprocess({ argv: ['@util_linux@/bin/kill', filename] });
                  proc.init(null);
                  proc.wait(null);
              }
