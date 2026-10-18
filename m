From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.pygame: cleanup, fix build
Date: Sun, 18 Oct 2026 12:53:54 +0000
Message-ID: <575599.patch.c216569daea5@nixpkgs.nixlore.dev>
In-Reply-To: <575599@nixpkgs.nixlore.dev>
References: <575599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575599/commits/c216569daea561abe0f2e30db34b3a680c0a2c05
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pygame-original/default.nix               | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-original/default.nix b/pkgs/development/python-modules/pygame-original/default.nix
index 34e95a42fbf4..1ec5883c2bab 100644
--- a/pkgs/development/python-modules/pygame-original/default.nix
+++ b/pkgs/development/python-modules/pygame-original/default.nix
@@ -27,10 +27,11 @@
   SDL2_ttf,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pygame";
   version = "2.6.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   # https://github.com/NixOS/nixpkgs/pull/475917
   disabled = pythonAtLeast "3.14";
@@ -38,7 +39,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pygame";
     repo = "pygame";
-    tag = version;
+    tag = finalAttrs.version;
     # Unicode file names lead to different checksums on HFS+ vs. other
     # filesystems because of unicode normalisation. The documentation
     # has such files and will be removed.
@@ -54,13 +55,13 @@ buildPythonPackage rec {
           "${lib.getDev dep}/"
           "${lib.getDev dep}/include"
           "${lib.getDev dep}/include/SDL2"
-        ]) buildInputs
+        ]) finalAttrs.buildInputs
       );
       buildinputs_lib = builtins.toJSON (
         builtins.concatMap (dep: [
           "${lib.getLib dep}/"
           "${lib.getLib dep}/lib"
-        ]) buildInputs
+        ]) finalAttrs.buildInputs
       );
     })
 
@@ -81,6 +82,14 @@ buildPythonPackage rec {
     substituteInPlace src_py/sysfont.py \
       --replace-fail 'path="fc-list"' 'path="${fontconfig}/bin/fc-list"' \
       --replace-fail /usr/X11/bin/fc-list ${fontconfig}/bin/fc-list
+  ''
+  # Cython >= 3.3 errors out with "Illegal use of special attribute __dict__".
+  # The assignment is redundant: Cython already allocates __dict__ in tp_new.
+  + ''
+    substituteInPlace src_c/cython/pygame/_sprite.pyx \
+      --replace-fail \
+        "        self.__dict__ = {}" \
+        ""
   '';
 
   build-system = [
@@ -133,11 +142,11 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for games (original distribution)";
     homepage = "https://github.com/pygame/pygame";
-    changelog = "https://github.com/pygame/pygame/releases/tag/${src.tag}";
+    changelog = "https://github.com/pygame/pygame/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ emilytrau ];
     platforms = lib.platforms.unix;
     # https://github.com/pygame/pygame/issues/4706
     broken = pythonAtLeast "3.14";
   };
-}
+})
