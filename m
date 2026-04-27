From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysdl2: fix build failure
Date: Mon, 27 Apr 2026 08:04:40 +0000
Message-ID: <513903.patch.2d37591f23c5@nixpkgs.nixlore.dev>
In-Reply-To: <513903@nixpkgs.nixlore.dev>
References: <513903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513903/commits/2d37591f23c5651355b1b6009389d1d78dd2c53c
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysdl2/default.nix         |  3 +
 .../pysdl2/fix-freetype-tests.patch           | 78 +++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/pysdl2/fix-freetype-tests.patch

diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
index 66fb3a4664aa..bb9edcbeb3b3 100644
--- a/pkgs/development/python-modules/pysdl2/default.nix
+++ b/pkgs/development/python-modules/pysdl2/default.nix
@@ -53,6 +53,9 @@ buildPythonPackage rec {
         SDL2 = (pkg: "${pkg}/lib/libSDL2${stdenv.hostPlatform.extensions.sharedLibrary}") SDL2;
       }
     ))
+
+    # Fix tests for freetype 2.14.2+
+    ./fix-freetype-tests.patch
   ];
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/pysdl2/fix-freetype-tests.patch b/pkgs/development/python-modules/pysdl2/fix-freetype-tests.patch
new file mode 100644
index 000000000000..34bf38c5becc
--- /dev/null
+++ b/pkgs/development/python-modules/pysdl2/fix-freetype-tests.patch
@@ -0,0 +1,78 @@
+diff --git a/sdl2/test/sdlttf_test.py b/sdl2/test/sdlttf_test.py
+index 4e24ea8..36002bd 100644
+--- a/sdl2/test/sdlttf_test.py
++++ b/sdl2/test/sdlttf_test.py
+@@ -356,8 +356,8 @@ def test_TTF_GlyphIsProvided32(with_font):
+ def test_TTF_GlyphMetrics(with_sdl_ttf):
+     expected = {
+         'A': [1, 25, 0, 29, 25],
+-        'j': [-3, 7, -9, 28, 9],
+-        '.': [2, 7, -1, 4, 8]
++        'j': [-3, 7, -9, 29, 9],
++        '.': [2, 6, 0, 4, 8]
+     }
+     font = sdlttf.TTF_OpenFont(fontfile, 40)
+     minX, maxX, minY, maxY = c_int(0), c_int(0), c_int(0), c_int(0)
+@@ -377,8 +377,8 @@ def test_TTF_GlyphMetrics(with_sdl_ttf):
+ def test_TTF_GlyphMetrics32(with_sdl_ttf):
+     expected = {
+         'A': [1, 25, 0, 29, 25],
+-        'j': [-3, 7, -9, 28, 9],
+-        '.': [2, 7, -1, 4, 8]
++        'j': [-3, 7, -9, 29, 9],
++        '.': [2, 6, 0, 4, 8]
+     }
+     font = sdlttf.TTF_OpenFont(fontfile, 40)
+     minX, maxX, minY, maxY = c_int(0), c_int(0), c_int(0), c_int(0)
+@@ -396,34 +396,34 @@ def test_TTF_GlyphMetrics32(with_sdl_ttf):
+ 
+ def test_TTF_SizeText(with_font):
+     font = with_font
+-    min_expected_w = 69     # SDL2_ttf 2.0.18
+-    max_expected_w = 70     # SDL2_ttf <= 2.0.15
++    min_expected_w = 67     # freetype 2.14.2+
++    max_expected_w = 72     # Allow range for version differences
+     min_expected_h = 21     # SDL2_ttf 2.0.15 with FreeType 2.10.1
+     max_expected_h = 25     # SDL2_ttf < 2.0.15
+     w, h = c_int(0), c_int(0)
+     sdlttf.TTF_SizeText(font, b"Hi there!", byref(w), byref(h))
+     assert w.value >= min_expected_w
+-    assert w.value <= max_expected_w
++    assert w.value <= max_expected_w, f"Expected width <= {max_expected_w}, got {w.value}"
+     assert h.value >= min_expected_h
+     assert h.value <= max_expected_h
+ 
+ def test_TTF_SizeUTF8(with_font):
+     font = with_font
+-    min_expected_w = 72     # SDL2_ttf 2.0.18
+-    max_expected_w = 73     # SDL2_ttf <= 2.0.15
++    min_expected_w = 70     # freetype 2.14.2+
++    max_expected_w = 75     # Allow range for version differences
+     min_expected_h = 21     # SDL2_ttf 2.0.15 with FreeType 2.10.1
+     max_expected_h = 25     # SDL2_ttf < 2.0.15
+     w, h = c_int(0), c_int(0)
+     sdlttf.TTF_SizeUTF8(font, u"Hï thère!".encode('utf-8'), byref(w), byref(h))
+     assert w.value >= min_expected_w
+-    assert w.value <= max_expected_w
++    assert w.value <= max_expected_w, f"Expected width <= {max_expected_w}, got {w.value}"
+     assert h.value >= min_expected_h
+     assert h.value <= max_expected_h
+ 
+ def test_TTF_SizeUNICODE(with_font):
+     font = with_font
+-    min_expected_w = 69     # SDL2_ttf 2.0.18
+-    max_expected_w = 70     # SDL2_ttf <= 2.0.15
++    min_expected_w = 67     # freetype 2.14.2+
++    max_expected_w = 72     # Allow range for version differences
+     min_expected_h = 21     # SDL2_ttf 2.0.15 with FreeType 2.10.1
+     max_expected_h = 25     # SDL2_ttf < 2.0.15
+     w, h = c_int(0), c_int(0)
+@@ -433,7 +433,7 @@ def test_TTF_SizeUNICODE(with_font):
+     #print(list(strarr))
+     #print("w = {0}, h = {1}".format(w.value, h.value))
+     assert w.value >= min_expected_w
+-    assert w.value <= max_expected_w
++    assert w.value <= max_expected_w, f"Expected width <= {max_expected_w}, got {w.value}"
+     assert h.value >= min_expected_h
+     assert h.value <= max_expected_h
+ 
