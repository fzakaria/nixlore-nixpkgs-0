From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_074/100]_orca:_49.5_=E2=86=92_50.0.9?=
Date: Thu, 19 Mar 2026 11:26:58 +0000
Message-ID: <501286.patch.9f465cbcb5e9@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/9f465cbcb5e909724f81a7a299f90fec69282180
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/orca/-/compare/49.5...50.0.9
---
 pkgs/by-name/or/orca/fix-paths.patch | 60 ++++++++++++++--------------
 pkgs/by-name/or/orca/package.nix     |  4 +-
 2 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/or/orca/fix-paths.patch b/pkgs/by-name/or/orca/fix-paths.patch
index 8cb8d9406307..1268f032d576 100644
--- a/pkgs/by-name/or/orca/fix-paths.patch
+++ b/pkgs/by-name/or/orca/fix-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/src/orca/ax_utilities_application.py b/src/orca/ax_utilities_application.py
-index dbaca2e48..80f2640d4 100644
+index 218c7bf22..4474f26cd 100644
 --- a/src/orca/ax_utilities_application.py
 +++ b/src/orca/ax_utilities_application.py
-@@ -188,7 +188,7 @@ class AXUtilitiesApplication:
+@@ -180,7 +180,7 @@ class AXUtilitiesApplication:
  
          pid = AXUtilitiesApplication.get_process_id(app)
          try:
@@ -12,10 +12,10 @@ index dbaca2e48..80f2640d4 100644
          except (GLib.GError, IndexError) as error:
              tokens = [f"AXUtilitiesApplication: Exception checking state of pid {pid}: {error}"]
 diff --git a/src/orca/debugging_tools_manager.py b/src/orca/debugging_tools_manager.py
-index b4abce719..cff5a78a6 100644
+index 5c607f3cd..18ddcd920 100644
 --- a/src/orca/debugging_tools_manager.py
 +++ b/src/orca/debugging_tools_manager.py
-@@ -243,7 +243,7 @@ class DebuggingToolsManager:
+@@ -169,7 +169,7 @@ class DebuggingToolsManager:
              else:
                  name = AXObject.get_name(app) or "[DEAD]"
              try:
@@ -25,10 +25,10 @@ index b4abce719..cff5a78a6 100644
                  cmdline = f"EXCEPTION: {error}"
              else:
 diff --git a/src/orca/orca_bin.py.in b/src/orca/orca_bin.py.in
-index 3fc845dc3..a82947911 100755
+index 86a1413ca..f272c431d 100755
 --- a/src/orca/orca_bin.py.in
 +++ b/src/orca/orca_bin.py.in
-@@ -238,7 +238,7 @@ def in_graphical_desktop() -> bool:
+@@ -211,7 +211,7 @@ def in_graphical_desktop() -> bool:
  def other_orcas() -> list[int]:
      """Returns the pid of any other instances of Orca owned by this user."""
  
@@ -38,33 +38,33 @@ index 3fc845dc3..a82947911 100755
                            stdout=subprocess.PIPE) as proc:
          pids = proc.stdout.read() if proc.stdout else b""
 diff --git a/src/orca/orca_modifier_manager.py b/src/orca/orca_modifier_manager.py
-index 098b0a033..e7b040d82 100644
+index d1d95f5b9..e57993521 100644
 --- a/src/orca/orca_modifier_manager.py
 +++ b/src/orca/orca_modifier_manager.py
-@@ -236,7 +236,7 @@ class OrcaModifierManager:
-             return
+@@ -289,7 +289,7 @@ class OrcaModifierManager:
  
-         self.unset_orca_modifiers(reason)
--        with subprocess.Popen(["xkbcomp", display, "-"],
-+        with subprocess.Popen(["@xkbcomp@", display, "-"],
-                               stdout=subprocess.PIPE, stderr=subprocess.DEVNULL) as p:
-             self._original_xmodmap, _ = p.communicate()
-         self._create_orca_xmodmap()
-@@ -274,7 +274,7 @@ class OrcaModifierManager:
-             return
+         self._restore_original_xkbcomp()
+         with subprocess.Popen(
+-            ["xkbcomp", display, "-"],
++            ["@xkbcomp@", display, "-"],
+             stdout=subprocess.PIPE,
+             stderr=subprocess.DEVNULL,
+         ) as p:
+@@ -338,7 +338,7 @@ class OrcaModifierManager:
  
          self._caps_lock_cleared = False
--        with subprocess.Popen(["xkbcomp", "-w0", "-", display],
-+        with subprocess.Popen(["@xkbcomp@", "-w0", "-", display],
-                               stdin=subprocess.PIPE, stdout=None, stderr=None) as p:
-             p.communicate(self._original_xmodmap)
+         with subprocess.Popen(
+-            ["xkbcomp", "-w0", "-", display],
++            ["@xkbcomp@", "-w0", "-", display],
+             stdin=subprocess.PIPE,
+             stdout=None,
+             stderr=None,
+@@ -449,7 +449,7 @@ class OrcaModifierManager:
+         debug.print_message(debug.LEVEL_INFO, msg, True)
  
-@@ -349,7 +349,7 @@ class OrcaModifierManager:
-             debug.print_message(debug.LEVEL_INFO, msg, True)
- 
- 
--            with subprocess.Popen(["xkbcomp", "-w0", "-", display],
-+            with subprocess.Popen(["@xkbcomp@", "-w0", "-", display],
-                               stdin=subprocess.PIPE, stdout=None, stderr=None) as p:
-                 p.communicate(bytes('\n'.join(lines), 'UTF-8'))
-         else:
+         with subprocess.Popen(
+-            ["xkbcomp", "-w0", "-", display],
++            ["@xkbcomp@", "-w0", "-", display],
+             stdin=subprocess.PIPE,
+             stdout=None,
+             stderr=None,
diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 4ea7b108e4b7..18678af68599 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -31,13 +31,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "orca";
-  version = "49.5";
+  version = "50.0.9";
 
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://gnome/sources/orca/${lib.versions.major finalAttrs.version}/orca-${finalAttrs.version}.tar.xz";
-    hash = "sha256-U99BVYMZ6XwehK1gSYmVegK10P9TFBkZDwWH6mslYDQ=";
+    hash = "sha256-DF3Q65ceRpTjvWCsnedttYfMMRuoAv2nOA6vHc5qCcs=";
   };
 
   patches = [
