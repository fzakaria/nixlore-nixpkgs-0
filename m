From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles-unwrapped: 60.1 -> 61.1
Date: Sun, 25 Jan 2026 17:55:56 +0000
Message-ID: <483707.patch.ab45d84b081d@nixpkgs.nixlore.dev>
In-Reply-To: <483707@nixpkgs.nixlore.dev>
References: <483707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483707/commits/ab45d84b081d108e513cdb262414a6b1c538de04
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix |  5 ++--
 .../remove-flatpak-check.patch                | 22 ++++++++---------
 .../bo/bottles-unwrapped/terminal.patch       | 24 +++++++++++++++----
 3 files changed, 33 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 701bf8943681..ce3f8f2b2429 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -32,13 +32,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "bottles-unwrapped";
-  version = "60.1";
+  version = "61.1";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = version;
-    hash = "sha256-d9nRT6AvFxnhI/theJtPg79EdmA+9UFS4OWDlkV03sA=";
+    hash = "sha256-LW+os+5DtdUBZWONu2YX4FYMtAYg4BDlKbnVF64T2xI=";
   };
 
   patches = [
@@ -96,6 +96,7 @@ python3Packages.buildPythonApplication rec {
       urllib3
       certifi
       pefile
+      yara-python
     ]
     ++ [
       cabextract
diff --git a/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch b/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
index d3388b11d31b..402336305afa 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
+++ b/pkgs/by-name/bo/bottles-unwrapped/remove-flatpak-check.patch
@@ -16,10 +16,10 @@ index 6ff7c011..c26ea0b9 100644
    '__init__.py',
    'main.py',
 diff --git a/bottles/frontend/views/bottle_details.py b/bottles/frontend/views/bottle_details.py
-index 65667ea9..7ae1eb19 100644
+index f897953c..393572ed 100644
 --- a/bottles/frontend/views/bottle_details.py
 +++ b/bottles/frontend/views/bottle_details.py
-@@ -436,20 +436,19 @@ class BottleView(Adw.PreferencesPage):
+@@ -824,20 +824,17 @@ class BottleView(Adw.PreferencesPage):
              dialog.connect("response", execute)
              dialog.show()
  
@@ -33,7 +33,7 @@ index 65667ea9..7ae1eb19 100644
 -                    ),
 -                )
 -                dialog.add_response("dismiss", _("_Dismiss"))
--                dialog.connect("response", show_chooser)
+-                dialog.connect("response", lambda *args: show_chooser())
 -                dialog.present()
 -            else:
 -                show_chooser()
@@ -48,16 +48,14 @@ index 65667ea9..7ae1eb19 100644
 +            dialog.add_response("dismiss", _("_Dismiss"))
 +            dialog.connect("response", show_chooser)
 +            dialog.present()
-+        else:
-+            show_chooser()
+         else:
+             show_chooser()
  
-     def __backup(self, widget, backup_type):
-         """
 diff --git a/bottles/frontend/views/bottle_preferences.py b/bottles/frontend/views/bottle_preferences.py
-index 288e693b..b8b57618 100644
+index 1e0090f8..983097f2 100644
 --- a/bottles/frontend/views/bottle_preferences.py
 +++ b/bottles/frontend/views/bottle_preferences.py
-@@ -139,7 +139,7 @@ class PreferencesView(Adw.PreferencesPage):
+@@ -148,7 +148,7 @@ class PreferencesView(Adw.PreferencesPage):
          self.queue = details.queue
          self.details = details
  
@@ -67,7 +65,7 @@ index 288e693b..b8b57618 100644
  
          _not_available = _("This feature is unavailable on your system.")
 diff --git a/bottles/frontend/views/list.py b/bottles/frontend/views/list.py
-index 43ab9c22..a283b178 100644
+index 6bd8fc81..0f96ab70 100644
 --- a/bottles/frontend/views/list.py
 +++ b/bottles/frontend/views/list.py
 @@ -82,8 +82,6 @@ class BottlesBottleRow(Adw.ActionRow):
@@ -80,10 +78,10 @@ index 43ab9c22..a283b178 100644
          def set_path(_dialog, response):
              if response != Gtk.ResponseType.ACCEPT:
 diff --git a/bottles/frontend/views/new_bottle_dialog.py b/bottles/frontend/views/new_bottle_dialog.py
-index a8b007d4..c6f0a156 100644
+index 9c386862..3ed98f7c 100644
 --- a/bottles/frontend/views/new_bottle_dialog.py
 +++ b/bottles/frontend/views/new_bottle_dialog.py
-@@ -80,7 +80,7 @@ class BottlesNewBottleDialog(Adw.Dialog):
+@@ -86,7 +86,7 @@ class BottlesNewBottleDialog(Adw.Dialog):
          super().__init__(**kwargs)
          # common variables and references
          self.window = GtkUtils.get_parent_window()
diff --git a/pkgs/by-name/bo/bottles-unwrapped/terminal.patch b/pkgs/by-name/bo/bottles-unwrapped/terminal.patch
index 42d58518f839..6b77b7b49850 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/terminal.patch
+++ b/pkgs/by-name/bo/bottles-unwrapped/terminal.patch
@@ -1,12 +1,28 @@
 diff --git a/bottles/backend/utils/terminal.py b/bottles/backend/utils/terminal.py
-index 1f28e093..cca8018a 100644
+index 943cface..1f67822e 100644
 --- a/bottles/backend/utils/terminal.py
 +++ b/bottles/backend/utils/terminal.py
-@@ -138,7 +138,7 @@ class TerminalUtils:
+@@ -132,21 +132,21 @@ class TerminalUtils:
+                 full_cmd = f"{template} {palette} {cmd_for_shell}"
+ 
+         elif term_bin == "xfce4-terminal":
+-            cmd_for_shell = shlex.quote(f"sh -c {command}")
++            cmd_for_shell = f"sh -c {command}"
+             try:
+                 full_cmd = template % cmd_for_shell
+             except Exception:
                  full_cmd = f"{template} {cmd_for_shell}"
-
-         elif term_bin in ["kitty", "foot", "konsole", "gnome-terminal"]:
+ 
+         elif term_bin in ["kitty", "foot", "konsole", "gnome-terminal", "wezterm"]:
 -            cmd_for_shell = shlex.quote(f"sh -c {command}")
++            cmd_for_shell = f"sh -c {command}"
+             try:
+                 full_cmd = template % cmd_for_shell
+             except Exception:
+                 full_cmd = f"{template} {cmd_for_shell}"
+ 
+         else:
+-            cmd_for_shell = shlex.quote(f"bash -c {command}")
 +            cmd_for_shell = f"sh -c {command}"
              try:
                  full_cmd = template % cmd_for_shell
