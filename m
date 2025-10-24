From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos-rebuild-ng: implement withReexec using makeWrapperArgs rather than a patch
Date: Fri, 24 Oct 2025 22:23:53 +0000
Message-ID: <455383.patch.079cf93d789e@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383/commits/079cf93d789ec61a74574ae536d6c64814c809bb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/0001-replacements.patch   | 18 ++++++++----------
 pkgs/by-name/ni/nixos-rebuild-ng/python.nix    |  7 +++----
 .../src/nixos_rebuild/__init__.py              | 16 +++++++---------
 .../src/nixos_rebuild/constants.py             |  7 +++----
 4 files changed, 21 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
index 445d7da51a9d..3c59e4aac9ca 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
@@ -3,26 +3,24 @@ From: Philip Taron <philip.taron@gmail.com>
 Date: Wed, 22 Oct 2025 17:02:15 -0700
 Subject: [PATCH] nixos-rebuild-ng: patch out actual replacements
 
-Produced with `git format-patch -1 --zero-commit --stdout --relative=pkgs/by-name/ni/nixos-rebuild-ng/src`
+Produced with `git format-patch -1 --zero-commit --stdout --relative=pkgs/by-name/ni/nixos-rebuild-ng/src HEAD^1`
 ---
- nixos_rebuild/constants.py | 18 +++++++++---------
+ nixos_rebuild/constants.py | 16 ++++++++--------
  pyproject.toml             |  6 +++---
- 2 files changed, 12 insertions(+), 12 deletions(-)
+ 2 files changed, 11 insertions(+), 11 deletions(-)
 
 diff --git a/nixos_rebuild/constants.py b/nixos_rebuild/constants.py
-index 9b2c04d88354..6c472320900d 100644
+index ae38b3ef297b..a33be661a17e 100644
 --- a/nixos_rebuild/constants.py
 +++ b/nixos_rebuild/constants.py
-@@ -2,14 +2,14 @@ from typing import Final
+@@ -2,13 +2,13 @@ from typing import Final
  
- # These are replaced in a patch for the actual derivation; what's below supports running the tool
- # out of the Nixpkgs repository directly.
+ # The name of this executable, for purposes of replacing `nixos-rebuild`.
+ # The derivation replaces this using a patch file.
 -EXECUTABLE: Final[str] = "nixos-rebuild-ng"
--WITH_REEXEC: Final[bool] = True
 +EXECUTABLE: Final[str] = "@executable@"
-+WITH_REEXEC: Final[bool] = @withReexec@
  
- # These names are replaced with absolute paths to Nix in the store.
+ # These names are replaced with absolute paths to Nix in the store in the derivation.
 -NIX: Final[str] = "nix"
 -NIX_BUILD: Final[str] = "nix-build"
 -NIX_CHANNEL: Final[str] = "nix-channel"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
index 70d37e4fd407..c97299ec56a6 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
@@ -48,7 +48,6 @@ buildPythonApplication {
   patches = [
     (replaceVars ./0001-replacements.patch {
       inherit executable version;
-      withReexec = if withReexec then "True" else "False";
 
       # Make sure that we use the Nix package we depend on, not the ambient Nix in the PATH.
       #
@@ -80,9 +79,9 @@ buildPythonApplication {
 
   pytestFlags = [ "-vv" ];
 
-  makeWrapperArgs = lib.optionals (withTmpdir != null) [
-    "--set TMPDIR ${withTmpdir}"
-  ];
+  makeWrapperArgs =
+    lib.optional (!withReexec) "--set NIXOS_REBUILD_REEXEC_ENV 1"
+    ++ lib.optional (withTmpdir != null) "--set TMPDIR ${withTmpdir}";
 
   passthru =
     let
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 33596b0b740f..b5fa1cb2170a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -5,7 +5,6 @@ from subprocess import CalledProcessError
 from typing import Final, assert_never
 
 from . import nix, services
-from .constants import WITH_REEXEC
 from .help import print_help
 from .models import Action, BuildAttr, Flake, Profile
 from .process import Remote
@@ -276,16 +275,15 @@ def execute(argv: list[str]) -> None:
         nix.upgrade_channels(args.upgrade_all, args.sudo)
 
     action = Action(args.action)
-    # Only run shell scripts from the Nixpkgs tree if the action is
-    # "switch", "boot", or "test". With other actions (such as "build"),
-    # the user may reasonably expect that no code from the Nixpkgs tree is
-    # executed, so it's safe to run nixos-rebuild against a potentially
-    # untrusted tree.
+
+    # Only run shell scripts from the Nixpkgs tree if the action is "switch", "boot", or "test".
+    # With other actions (such as "build"), the user may reasonably expect that no code from the
+    # Nixpkgs tree is executed, so it's safe to run nixos-rebuild against a potentially untrusted
+    # tree.
     can_run = action in (Action.SWITCH, Action.BOOT, Action.TEST)
 
-    # Re-exec to a newer version of the script before building to ensure we get
-    # the latest fixes
-    if WITH_REEXEC and can_run and not args.no_reexec:
+    # Re-exec to a newer version of the script before building to ensure we get the latest fixes.
+    if can_run and not args.no_reexec:
         services.reexec(argv, args, build_flags, flake_build_flags)
 
     profile = Profile.from_arg(args.profile_name)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
index 9b2c04d88354..ae38b3ef297b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
@@ -1,11 +1,10 @@
 from typing import Final
 
-# These are replaced in a patch for the actual derivation; what's below supports running the tool
-# out of the Nixpkgs repository directly.
+# The name of this executable, for purposes of replacing `nixos-rebuild`.
+# The derivation replaces this using a patch file.
 EXECUTABLE: Final[str] = "nixos-rebuild-ng"
-WITH_REEXEC: Final[bool] = True
 
-# These names are replaced with absolute paths to Nix in the store.
+# These names are replaced with absolute paths to Nix in the store in the derivation.
 NIX: Final[str] = "nix"
 NIX_BUILD: Final[str] = "nix-build"
 NIX_CHANNEL: Final[str] = "nix-channel"
