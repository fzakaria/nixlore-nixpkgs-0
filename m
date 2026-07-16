From: "dalt" <132023594+dalt-builds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput-gestures: 2.79 -> 2.81
Date: Thu, 16 Jul 2026 03:55:17 +0000
Message-ID: <542459.patch.b2ba0050d271@nixpkgs.nixlore.dev>
In-Reply-To: <542459@nixpkgs.nixlore.dev>
References: <542459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542459/commits/b2ba0050d271444168f81414212b7ecaf585bbd3
X-GitHub-Login: dalvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libinput-gestures/0002-paths.patch     | 34 -------------------
 pkgs/by-name/li/libinput-gestures/package.nix | 27 ++++++++-------
 2 files changed, 14 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/li/libinput-gestures/0002-paths.patch b/pkgs/by-name/li/libinput-gestures/0002-paths.patch
index a507625406f2..e69de29bb2d1 100644
--- a/pkgs/by-name/li/libinput-gestures/0002-paths.patch
+++ b/pkgs/by-name/li/libinput-gestures/0002-paths.patch
@@ -1,34 +0,0 @@
-diff --git a/libinput-gestures b/libinput-gestures
-index 78c7c28..1a2c965 100755
---- a/libinput-gestures
-+++ b/libinput-gestures
-@@ -87,11 +87,11 @@ def get_libinput_vers():
-     'Return the libinput installed version number string'
-     # Try to use newer libinput interface then fall back to old
-     # (depreciated) interface.
--    res = run(('libinput', '--version'), check=False)
-+    res = run(('@libinput@', '--version'), check=False)
-     if res:
-         return res.strip(), True
-
--    res = run(('libinput-list-devices', '--version'), check=False)
-+    res = run(('@libinput-list-devices@', '--version'), check=False)
-     return res and res.strip(), False
-
- def get_devices_list(cmd_list_devices, device_list):
-@@ -694,11 +694,11 @@ def main():
-         sys.exit('libinput helper tools do not seem to be installed?')
-
-     if has_subcmd:
--        cmd_debug_events = 'libinput debug-events'
--        cmd_list_devices = 'libinput list-devices'
-+        cmd_debug_events = '@libinput@ debug-events'
-+        cmd_list_devices = '@libinput@ list-devices'
-     else:
--        cmd_debug_events = 'libinput-debug-events'
--        cmd_list_devices = 'libinput-list-devices'
-+        cmd_debug_events = '@libinput@-debug-events'
-+        cmd_list_devices = '@libinput@-list-devices'
-
-     if args.verbose:
-         # Output various info/version info
diff --git a/pkgs/by-name/li/libinput-gestures/package.nix b/pkgs/by-name/li/libinput-gestures/package.nix
index 791ba50e287a..9e4762ed5d3c 100644
--- a/pkgs/by-name/li/libinput-gestures/package.nix
+++ b/pkgs/by-name/li/libinput-gestures/package.nix
@@ -1,24 +1,24 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  libinput,
-  wmctrl,
-  python3,
-  coreutils,
-  xdotool ? null,
-  extraUtilsPath ? lib.optional (xdotool != null) xdotool,
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, libinput
+, wmctrl
+, python3
+, coreutils
+, xdotool ? null
+, extraUtilsPath ? lib.optional (xdotool != null) xdotool
+,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libinput-gestures";
-  version = "2.79";
+  version = "2.81";
 
   src = fetchFromGitHub {
     owner = "bulletmark";
     repo = "libinput-gestures";
     tag = finalAttrs.version;
-    hash = "sha256-oMteEOx2bwPBLgxB9uSE7zuR5vmuqX6J1Tk5nxefWa4=";
+    hash = "sha256-/phnm74P0LsqkI4WxRPyIx1u27HfUPvq5qNbbfMMGzA=";
   };
   patches = [
     ./0001-hardcode-name.patch
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ python3 ];
+  dontBuild = true;
 
   postPatch = ''
     substituteInPlace libinput-gestures-setup --replace-fail /usr/ /
