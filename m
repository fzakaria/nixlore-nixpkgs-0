From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_032/100]_orca:_48.6_=E2=86=92_49.beta?=
Date: Sat, 06 Sep 2025 17:34:56 +0000
Message-ID: <440720.patch.fbd0a3e16056@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/fbd0a3e16056df829f526e2a1f251343f2b74d6a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/orca/-/compare/48.6...49.beta

Co-authored-by: Bobby Rong <rjl931189261@126.com>
Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 nixos/modules/services/accessibility/orca.nix |  1 +
 pkgs/by-name/or/orca/fix-paths.patch          | 26 +++++++++----------
 pkgs/by-name/or/orca/package.nix              |  5 ++--
 3 files changed, 17 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
index 3fe205498bfe..8f6420ab1f92 100644
--- a/nixos/modules/services/accessibility/orca.nix
+++ b/nixos/modules/services/accessibility/orca.nix
@@ -20,6 +20,7 @@ in
 
   config = mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
     systemd.services.display-manager = lib.mkIf config.services.displayManager.enable {
       path = [ cfg.package ];
     };
diff --git a/pkgs/by-name/or/orca/fix-paths.patch b/pkgs/by-name/or/orca/fix-paths.patch
index 49b5cc34ac89..49142eed47d9 100644
--- a/pkgs/by-name/or/orca/fix-paths.patch
+++ b/pkgs/by-name/or/orca/fix-paths.patch
@@ -1,18 +1,18 @@
 diff --git a/src/orca/ax_utilities_application.py b/src/orca/ax_utilities_application.py
-index 60c172f78..e8dadf76d 100644
+index dbaca2e48..80f2640d4 100644
 --- a/src/orca/ax_utilities_application.py
 +++ b/src/orca/ax_utilities_application.py
-@@ -189,7 +189,7 @@ class AXUtilitiesApplication:
+@@ -188,7 +188,7 @@ class AXUtilitiesApplication:
  
          pid = AXUtilitiesApplication.get_process_id(app)
          try:
 -            state = subprocess.getoutput(f"cat /proc/{pid}/status | grep State")
 +            state = subprocess.getoutput(f"@cat@ /proc/{pid}/status | @grep@ State")
              state = state.split()[1]
-         except Exception as error:
+         except (GLib.GError, IndexError) as error:
              tokens = [f"AXUtilitiesApplication: Exception checking state of pid {pid}: {error}"]
 diff --git a/src/orca/debugging_tools_manager.py b/src/orca/debugging_tools_manager.py
-index 740f1a690..85f74d2dc 100644
+index b4abce719..cff5a78a6 100644
 --- a/src/orca/debugging_tools_manager.py
 +++ b/src/orca/debugging_tools_manager.py
 @@ -243,7 +243,7 @@ class DebuggingToolsManager:
@@ -21,22 +21,22 @@ index 740f1a690..85f74d2dc 100644
              try:
 -                cmdline = subprocess.getoutput(f"cat /proc/{pid}/cmdline")
 +                cmdline = subprocess.getoutput(f"@cat@ /proc/{pid}/cmdline")
-             except Exception as error:
+             except subprocess.SubprocessError as error:
                  cmdline = f"EXCEPTION: {error}"
              else:
 diff --git a/src/orca/orca_bin.py.in b/src/orca/orca_bin.py.in
-index 6cb4c7772..903b344f0 100755
+index 3fc845dc3..a82947911 100755
 --- a/src/orca/orca_bin.py.in
 +++ b/src/orca/orca_bin.py.in
-@@ -186,7 +186,7 @@ def inGraphicalDesktop():
- def otherOrcas():
+@@ -238,7 +238,7 @@ def in_graphical_desktop() -> bool:
+ def other_orcas() -> list[int]:
      """Returns the pid of any other instances of Orca owned by this user."""
  
--    openFile = subprocess.Popen('pgrep -u %s -x orca' % os.getuid(),
-+    openFile = subprocess.Popen('@pgrep@ -u %s -x orca' % os.getuid(),
-                                 shell=True,
-                                 stdout=subprocess.PIPE).stdout
-     pids = openFile.read()
+-    with subprocess.Popen(f"pgrep -u {os.getuid()} -x orca",
++    with subprocess.Popen(f"@pgrep@ -u {os.getuid()} -x orca",
+                           shell=True,
+                           stdout=subprocess.PIPE) as proc:
+         pids = proc.stdout.read() if proc.stdout else b""
 diff --git a/src/orca/orca_modifier_manager.py b/src/orca/orca_modifier_manager.py
 index 3407be009..452297a3f 100644
 --- a/src/orca/orca_modifier_manager.py
diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 34a51734082a..850e9e846637 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -29,13 +29,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "orca";
-  version = "48.6";
+  version = "49.beta";
 
   format = "other";
 
   src = fetchurl {
     url = "mirror://gnome/sources/orca/${lib.versions.major version}/orca-${version}.tar.xz";
-    hash = "sha256-7cUDRODf1yR2tcFLOqclyiaHGOpt2JvE7ib0ULM51pY=";
+    hash = "sha256-uS+iewqn7yqZYRo6SWLfIXToV/3MKrH8mHTHX3BSPw8=";
   };
 
   patches = [
@@ -59,6 +59,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   pythonPath = with python3.pkgs; [
+    dasbus
     pygobject3
     dbus-python
     pyxdg
