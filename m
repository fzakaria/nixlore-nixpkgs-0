From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopen-wakeword: mark broken on aarch64-linux
Date: Sat, 09 May 2026 13:07:02 +0000
Message-ID: <518379.patch.e7a51bcfc04c@nixpkgs.nixlore.dev>
In-Reply-To: <518379@nixpkgs.nixlore.dev>
References: <518379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518379/commits/e7a51bcfc04c28808e8ea38e7adb08eebe5c6206
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks in the tests when calling into libtensorflowlite.so.
---
 .../python-modules/pyopen-wakeword/default.nix           | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopen-wakeword/default.nix b/pkgs/development/python-modules/pyopen-wakeword/default.nix
index ba225efb1611..9c005c2640bd 100644
--- a/pkgs/development/python-modules/pyopen-wakeword/default.nix
+++ b/pkgs/development/python-modules/pyopen-wakeword/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    # install pre-compiled libtensorflowlite
     python ./script/copy_lib
   '';
 
@@ -46,8 +47,12 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    # elftools.common.exceptions.ELFError: Magic number does not match
-    broken = stdenv.hostPlatform.isDarwin;
+    broken =
+      # elftools.common.exceptions.ELFError: Magic number does not match
+      stdenv.hostPlatform.isDarwin
+      ||
+        # segfaults when calling into libtensorflowlite
+        stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
     description = "Alternative Python library for openWakeWord";
     homepage = "https://github.com/rhasspy/pyopen-wakeword";
     changelog = "https://github.com/rhasspy/pyopen-wakeword/blob/${src.tag}/CHANGELOG.md";
