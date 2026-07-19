From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] gnomeExtensions.system-monitor-next: update patch
Date: Sun, 19 Jul 2026 17:39:07 +0000
Message-ID: <543561.patch.3365007706b9@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561/commits/3365007706b9ef0e58bb23f863c451302bfbc46a
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/extensions/extensionOverrides.nix   |  2 +-
 ...tor-next_at_paradoxxx.zero.gmail.com.patch | 39 +++++++------------
 2 files changed, 16 insertions(+), 25 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index a1f55d90c75c..1a453fe9a1fc 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -222,7 +222,7 @@ lib.trivial.pipe super [
   (patchExtension "system-monitor-next@paradoxxx.zero.gmail.com" (old: {
     patches = [
       (replaceVars ./extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch {
-        gtop_path = "${libgtop}/lib/girepository-1.0";
+        typelibPath = lib.makeSearchPath "/lib/girepository-1.0" [ libgtop ];
       })
     ];
     meta.maintainers = with lib.maintainers; [ andersk ];
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch
index 18812eddd852..2fc1abed9996 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/system-monitor-next_at_paradoxxx.zero.gmail.com.patch
@@ -1,30 +1,21 @@
+diff --git a/__nix-prepend-search-paths.js b/__nix-prepend-search-paths.js
+new file mode 100644
+index 0000000..bd477f1
+--- /dev/null
++++ b/__nix-prepend-search-paths.js
+@@ -0,0 +1,2 @@
++import GIRepository from "gi://GIRepository";
++"@typelibPath@".split(':').forEach(path => GIRepository.Repository.dup_default().prepend_search_path(path));
 diff --git a/extension.js b/extension.js
-index ee8c3a9..ca72885 100644
+index dfa8118..f2950b4 100644
 --- a/extension.js
 +++ b/extension.js
-@@ -21,6 +21,7 @@
- import { Extension, gettext as _ } from "resource:///org/gnome/shell/extensions/extension.js";
- 
- import Clutter from "gi://Clutter";
-+import GIRepository from "gi://GIRepository";
- import GLib from "gi://GLib";
- import GObject from "gi://GObject";
+@@ -18,6 +18,8 @@
  
-@@ -28,7 +29,6 @@ import Gio from "gi://Gio";
- import Shell from "gi://Shell";
- import St from "gi://St";
- import UPowerGlib from "gi://UPowerGlib";
--import GTop from "gi://GTop";
- import NM from "gi://NM";
+ // Author: Florian Mounier aka paradoxxxzero
  
- import * as ModalDialog from "resource:///org/gnome/shell/ui/modalDialog.js";
-@@ -41,6 +41,9 @@ import * as PopupMenu from "resource:///org/gnome/shell/ui/popupMenu.js";
- 
- import * as Util from "resource:///org/gnome/shell/misc/util.js";
- 
-+GIRepository.Repository.dup_default().prepend_search_path('@gtop_path@');
-+const GTop = (await import("gi://GTop")).default;
++import './__nix-prepend-search-paths.js';
 +
- const NetworkManager = NM;
- const UPower = UPowerGlib;
- // Copied as of https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/5fa08fe53376f5dca755360bd005a4a51ca78917/js/ui/panel.js#L45
+ import { Extension, gettext as _ } from "resource:///org/gnome/shell/extensions/extension.js";
+ 
+ import GLib from "gi://GLib";
