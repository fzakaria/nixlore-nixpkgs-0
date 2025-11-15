From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.arcmenu: 65 -> 67.2
Date: Sat, 15 Nov 2025 12:57:49 +0000
Message-ID: <461911.patch.815e25bb0eed@nixpkgs.nixlore.dev>
In-Reply-To: <461911@nixpkgs.nixlore.dev>
References: <461911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461911/commits/815e25bb0eedd7a770dfccd3ffe08bbedb5a0ba2
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/arcmenu/ArcMenu/-/blob/v67.2/RELEASENOTES.md
---
 pkgs/desktops/gnome/extensions/arcmenu/default.nix   |  4 ++--
 .../gnome/extensions/arcmenu/fix_gmenu.patch         | 12 ++++++------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/arcmenu/default.nix b/pkgs/desktops/gnome/extensions/arcmenu/default.nix
index 29555ca3f8c6..1cf7c522414d 100644
--- a/pkgs/desktops/gnome/extensions/arcmenu/default.nix
+++ b/pkgs/desktops/gnome/extensions/arcmenu/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-arcmenu";
-  version = "65";
+  version = "67.2";
 
   src = fetchFromGitLab {
     owner = "arcmenu";
     repo = "ArcMenu";
     rev = "v${version}";
-    hash = "sha256-EEK600DwIQAPWR07IMPNZFiWWkiG0blp/D0VKAcc7ns=";
+    hash = "sha256-MqzxHETxfifsIhoWv0xgUM1DvmrYn3ICoggZhjhqaRo=";
   };
 
   patches = [
diff --git a/pkgs/desktops/gnome/extensions/arcmenu/fix_gmenu.patch b/pkgs/desktops/gnome/extensions/arcmenu/fix_gmenu.patch
index a61eda35636c..59c6d4e3fff0 100644
--- a/pkgs/desktops/gnome/extensions/arcmenu/fix_gmenu.patch
+++ b/pkgs/desktops/gnome/extensions/arcmenu/fix_gmenu.patch
@@ -1,5 +1,5 @@
---- a/menuWidgets.js
-+++ b/menuWidgets.js
+--- a/src/menuWidgets.js
++++ b/src/menuWidgets.js
 @@ -3,7 +3,11 @@ 
  import Atk from 'gi://Atk';
  import Clutter from 'gi://Clutter';
@@ -8,14 +8,14 @@
 -import GMenu from 'gi://GMenu';
 +
 +import GIRepository from 'gi://GIRepository';
-+GIRepository.Repository.prepend_search_path('@gmenu_path@');
++GIRepository.Repository.dup_default().prepend_search_path('@gmenu_path@');
 +const {default: GMenu} = await import('gi://GMenu');
 +
  import GObject from 'gi://GObject';
  import Graphene from 'gi://Graphene';
  import Pango from 'gi://Pango';
---- a/menulayouts/baseMenuLayout.js
-+++ b/menulayouts/baseMenuLayout.js
+--- a/src/menulayouts/baseMenuLayout.js
++++ b/src/menulayouts/baseMenuLayout.js
 @@ -1,7 +1,11 @@
  import Clutter from 'gi://Clutter';
  import Gio from 'gi://Gio';
@@ -23,7 +23,7 @@
 -import GMenu from 'gi://GMenu';
 +
 +import GIRepository from 'gi://GIRepository';
-+GIRepository.Repository.prepend_search_path('@gmenu_path@');
++GIRepository.Repository.dup_default().prepend_search_path('@gmenu_path@');
 +const {default: GMenu} = await import('gi://GMenu');
 +
  import GObject from 'gi://GObject';
