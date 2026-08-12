From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bottles-unwrapped: 65.4 -> 67.4
Date: Wed, 12 Aug 2026 16:04:45 +0000
Message-ID: <551930.patch.855259b311dc@nixpkgs.nixlore.dev>
In-Reply-To: <551930@nixpkgs.nixlore.dev>
References: <551930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551930/commits/855259b311dc724f634ef2c125d51bd4a1d225fb
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix |  9 +++++--
 .../remove-flatpak-check.patch                | 24 +++++++++----------
 2 files changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 4e4609ff6b5f..0f9efcdae32f 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -30,6 +30,8 @@
   libportal,
   libportal-gtk4,
   obs-studio-plugins,
+  libxml2,
+  umu-launcher,
   nix-update-script,
   removeWarningPopup ? false,
   withObsVkCapture ? false,
@@ -37,13 +39,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bottles-unwrapped";
-  version = "65.4";
+  version = "67.4";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = finalAttrs.version;
-    hash = "sha256-59Duh4E1kMShhk/iH/SBhpmFfUjYzRClNuWqoDSbTeM=";
+    hash = "sha256-Ohzsg/CTmk6ix+hATCncusmN5DqWHcw8jDP0dg67r4o=";
   };
 
   patches = [
@@ -70,6 +72,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gtk4 # gtk4-update-icon-cache
     appstream-glib
     desktop-file-utils
+    libxml2
   ];
 
   buildInputs = [
@@ -101,6 +104,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       certifi
       pefile
       yara-python
+      pysocks
     ]
     ++ [
       cabextract
@@ -115,6 +119,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mangohud
       vmtouch
       fvs2
+      umu-launcher
 
       # Undocumented (subprocess.Popen())
       lsb-release
diff --git a/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch b/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
index b33d6d670255..fb61f0e2d20a 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
+++ b/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
@@ -52,43 +52,43 @@ index f897953c..393572ed 100644
              show_chooser()
  
 diff --git a/bottles/frontend/views/bottle_preferences.py b/bottles/frontend/views/bottle_preferences.py
-index 2bc2235e..34db4dbd 100644
+index 0254eb92..96c73283 100644
 --- a/bottles/frontend/views/bottle_preferences.py
 +++ b/bottles/frontend/views/bottle_preferences.py
-@@ -173,9 +173,6 @@ class PreferencesView(Adw.PreferencesPage):
+@@ -185,9 +185,6 @@ class PreferencesView(Adw.PreferencesPage):
                  )
              )
  
--        if not Xdp.Portal.running_under_sandbox():
+-        if not is_cpak() and not Xdp.Portal.running_under_sandbox():
 -            return
 -
          _not_available = _("This feature is unavailable on your system.")
          _flatpak_not_available = _("{} To add this feature, please run").format(
              _not_available
- 
-         _not_available = _("This feature is unavailable on your system.")
 diff --git a/bottles/frontend/views/list.py b/bottles/frontend/views/list.py
-index 6bd8fc81..0f96ab70 100644
+index 689d023f..7e7d9b89 100644
 --- a/bottles/frontend/views/list.py
 +++ b/bottles/frontend/views/list.py
-@@ -82,8 +82,6 @@ class BottlesBottleRow(Adw.ActionRow):
+@@ -130,8 +130,6 @@ class BottlesBottleRow(Adw.ActionRow):
  
      def run_executable(self, *_args):
          """Display file dialog for executable"""
--        if not Xdp.Portal.running_under_sandbox():
+-        if not is_cpak() and not Xdp.Portal.running_under_sandbox():
 -            return
  
          def set_path(_dialog, response):
              if response != Gtk.ResponseType.ACCEPT:
 diff --git a/bottles/frontend/views/new_bottle_dialog.py b/bottles/frontend/views/new_bottle_dialog.py
-index 9c386862..3ed98f7c 100644
+index 02adeb2f..d755d50d 100644
 --- a/bottles/frontend/views/new_bottle_dialog.py
 +++ b/bottles/frontend/views/new_bottle_dialog.py
-@@ -86,7 +86,7 @@ class BottlesNewBottleDialog(Adw.Dialog):
-         super().__init__(**kwargs)
+@@ -93,9 +93,7 @@ class BottlesNewBottleDialog(Adw.Dialog):
+         )
          # common variables and references
          self.window = GtkUtils.get_parent_window()
--        if not self.window or not Xdp.Portal.running_under_sandbox():
+-        if not self.window or (
+-            not is_cpak() and not Xdp.Portal.running_under_sandbox()
+-        ):
 +        if not self.window:
              return
  
