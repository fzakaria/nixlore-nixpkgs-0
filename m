From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygame-ce: 2.5.6 -> 2.5.7
Date: Mon, 27 Apr 2026 07:08:26 +0000
Message-ID: <513890.patch.44084017b1c8@nixpkgs.nixlore.dev>
In-Reply-To: <513890@nixpkgs.nixlore.dev>
References: <513890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513890/commits/44084017b1c81b9f3392c001ef9a538a348c459f
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygame-ce/default.nix      | 20 ++++++-------
 .../pygame-ce/fix-dependency-finding.patch    | 30 +++++++++++--------
 .../pygame-ce/skip-failing-tests.patch        | 20 ++-----------
 3 files changed, 30 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 76810dad5f8c..4f61e303208f 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -29,16 +29,16 @@
   pygame-gui,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pygame-ce";
-  version = "2.5.6";
+  version = "2.5.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygame-community";
     repo = "pygame-ce";
-    tag = version;
-    hash = "sha256-0DNvAs1E6OhN6wTvbMCDt9YAEFoBZp1r7hI4GSnJUl8=";
+    tag = finalAttrs.version;
+    hash = "sha256-Yjs2SLgPVMOy8DCS+Pfk0fs0G//sY20jfGQNJ5rN58Q=";
     # Unicode files cause different checksums on HFS+ vs. other filesystems
     postFetch = "rm -rf $out/docs/reST";
   };
@@ -50,13 +50,13 @@ buildPythonPackage rec {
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
 
@@ -69,11 +69,11 @@ buildPythonPackage rec {
     # cython was pinned to fix windows build hangs (pygame-community/pygame-ce/pull/3015)
     substituteInPlace pyproject.toml \
       --replace-fail '"pyproject-metadata!=0.9.1",' '"pyproject-metadata",' \
-      --replace-fail '"meson<=1.9.1",' '"meson",' \
+      --replace-fail '"meson<=1.10.0",' '"meson",' \
       --replace-fail '"meson-python<=0.18.0",' '"meson-python",' \
       --replace-fail '"ninja<=1.13.0",' "" \
       --replace-fail '"astroid<4.0.0",' "" \
-      --replace-fail '"cython<=3.1.4",' '"cython",' \
+      --replace-fail '"cython<=3.2.4",' '"cython",' \
       --replace-fail '"sphinx<=8.2.3",' "" \
       --replace-fail '"sphinx-autoapi<=3.6.0",' ""
     substituteInPlace buildconfig/config_{unix,darwin}.py \
@@ -167,9 +167,9 @@ buildPythonPackage rec {
   meta = {
     description = "Pygame Community Edition (CE) - library for multimedia application built on SDL";
     homepage = "https://pyga.me/";
-    changelog = "https://github.com/pygame-community/pygame-ce/releases/tag/${src.tag}";
+    changelog = "https://github.com/pygame-community/pygame-ce/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.pbsds ];
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/development/python-modules/pygame-ce/fix-dependency-finding.patch b/pkgs/development/python-modules/pygame-ce/fix-dependency-finding.patch
index 5e39dff13575..95314002de8c 100644
--- a/pkgs/development/python-modules/pygame-ce/fix-dependency-finding.patch
+++ b/pkgs/development/python-modules/pygame-ce/fix-dependency-finding.patch
@@ -1,13 +1,19 @@
 diff --git a/buildconfig/config_darwin.py b/buildconfig/config_darwin.py
-index 9503ea70..d0d3ab6e 100644
+index a7c3d4f61..d0d3ab6e1 100644
 --- a/buildconfig/config_darwin.py
 +++ b/buildconfig/config_darwin.py
-@@ -140,16 +140,8 @@ def main(auto_config=False):
-     ])
- 
+@@ -137,22 +137,8 @@ def main(auto_config=False):
+
      print('Hunting dependencies...')
--    incdirs = ['/usr/local/include', '/opt/homebrew/include']
--    incdirs.extend(['/usr/local/include/SDL2', '/opt/homebrew/include/SDL2', '/opt/local/include/SDL2'])
+
+-    homebrew_prefix = '/opt/homebrew'
+-    try:
+-        homebrew_prefix = check_output(['brew', '--prefix'], text=True, stderr=DEVNULL).strip()
+-    except (FileNotFoundError, CalledProcessError):
+-        pass
+-
+-    incdirs = ['/usr/local/include', f'{homebrew_prefix}/include']
+-    incdirs.extend(['/usr/local/include/SDL2', f'{homebrew_prefix}/include/SDL2', '/opt/local/include/SDL2'])
 -
 -    incdirs.extend([
 -       #'/usr/X11/include',
@@ -15,20 +21,20 @@ index 9503ea70..d0d3ab6e 100644
 -       '/opt/local/include/freetype2/freetype']
 -    )
 -    #libdirs = ['/usr/local/lib', '/usr/X11/lib', '/opt/local/lib']
--    libdirs = ['/usr/local/lib', '/opt/local/lib', '/opt/homebrew/lib']
+-    libdirs = ['/usr/local/lib', '/opt/local/lib', f'{homebrew_prefix}/lib']
 +    incdirs = @buildinputs_include@
 +    libdirs = @buildinputs_lib@
- 
+
      for d in DEPS:
          if isinstance(d, (list, tuple)):
 diff --git a/buildconfig/config_unix.py b/buildconfig/config_unix.py
-index 3eba5b5c..53cc6233 100644
+index 3eba5b5c5..53cc62334 100644
 --- a/buildconfig/config_unix.py
 +++ b/buildconfig/config_unix.py
-@@ -240,11 +240,8 @@ def main(auto_config=False):
+@@ -238,11 +238,8 @@ def main(auto_config=False):
      if not DEPS[0].found:
          raise RuntimeError('Unable to run "sdl-config". Please make sure a development version of SDL is installed.')
- 
+
 -    incdirs = []
 -    libdirs = []
 -    for extrabase in extrabases:
@@ -36,6 +42,6 @@ index 3eba5b5c..53cc6233 100644
 -        libdirs += [extrabase + d for d in origlibdirs]
 +    incdirs = @buildinputs_include@
 +    libdirs = @buildinputs_lib@
- 
+
      for arg in DEPS[0].cflags.split():
          if arg[:2] == '-I':
diff --git a/pkgs/development/python-modules/pygame-ce/skip-failing-tests.patch b/pkgs/development/python-modules/pygame-ce/skip-failing-tests.patch
index d85b591ab13a..bcd5635400c0 100644
--- a/pkgs/development/python-modules/pygame-ce/skip-failing-tests.patch
+++ b/pkgs/development/python-modules/pygame-ce/skip-failing-tests.patch
@@ -5,7 +5,7 @@ index ed99f0ce9..0484ef53d 100644
 @@ -7496,6 +7496,10 @@ class DrawModuleTest(unittest.TestCase):
              with self.assertRaises(TypeError):
                  draw.polygon(surf, col, points, 0)
- 
+
 +    @unittest.skipIf(
 +        True,
 +        "https://github.com/pygame-community/pygame-ce/pull/3680#issuecomment-3796052119",
@@ -20,24 +20,8 @@ index c2c91f4f5..35b9e1aaf 100644
 @@ -286,6 +286,7 @@ class SurfaceTypeTest(unittest.TestCase):
          for pt in test_utils.rect_outer_bounds(fill_rect):
              self.assertNotEqual(s1.get_at(pt), color)
- 
+
 +    @unittest.skipIf(True, "https://github.com/libsdl-org/sdl2-compat/issues/575")
      def test_fill_rle(self):
          """Test RLEACCEL flag with fill()"""
          color = (250, 25, 25, 255)
-diff --git a/test/window_test.py b/test/window_test.py
-index b8dd1f005..5b7939908 100644
---- a/test/window_test.py
-+++ b/test/window_test.py
-@@ -113,10 +113,7 @@ class WindowTypeTest(unittest.TestCase):
-         self.win.always_on_top = False
-         self.assertFalse(self.win.always_on_top)
- 
--    @unittest.skipIf(
--        SDL < (2, 0, 18),
--        "requires SDL 2.0.18+",
--    )
-+    @unittest.skipIf(True, "https://github.com/pygame-community/pygame-ce/pull/3680")
-     def test_mouse_rect(self):
-         self.win.mouse_rect = None
-         self.assertIsNone(self.win.mouse_rect)
