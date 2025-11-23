From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.aggdraw
Date: Sun, 23 Nov 2025 11:58:14 +0000
Message-ID: <464244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464244
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. nix shell nixpkgs#python3Packages.aggdraw

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313213319

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/sw2x745dg6sg4dhli2qra0jlnx1sijcb-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/setup.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
Trying freetype-config to find freetype library...
Using ctypes to find freetype library...
Trying 'pkgconfig' to find freetype library...
=== freetype found: '/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3'
running egg_info
creating aggdraw.egg-info
writing aggdraw.egg-info/PKG-INFO
writing dependency_links to aggdraw.egg-info/dependency_links.txt
writing top-level names to aggdraw.egg-info/top_level.txt
writing manifest file 'aggdraw.egg-info/SOURCES.txt'
reading manifest file 'aggdraw.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.txt'
writing manifest file 'aggdraw.egg-info/SOURCES.txt'
* Building wheel...
Trying freetype-config to find freetype library...
Using ctypes to find freetype library...
Trying 'pkgconfig' to find freetype library...
=== freetype found: '/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3'
running bdist_wheel
running build
running build_ext
building 'aggdraw' extension
creating build/temp.linux-x86_64-cpython-312/agg2/font_freetype
creating build/temp.linux-x86_64-cpython-312/agg2/src
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c agg2/font_freetype/agg_font_freetype.cpp -o build/temp.linux-x86_64-cpython-312/agg2/font_freetype/agg_font_freetype.o
In file included from agg2/font_freetype/agg_font_freetype.h:28,
                 from agg2/font_freetype/agg_font_freetype.cpp:18:
agg2/include/agg_scanline_storage_bin.h: In member function ‘unsigned int agg::scanline_storage_bin::byte_size() const’:
agg2/include/agg_scanline_storage_bin.h:247:38: warning: unused variable ‘sp’ [-Wunused-variable]
  247 |                     const span_data& sp = m_spans[span_idx++];
      |                                      ^~
In file included from agg2/font_freetype/agg_font_freetype.h:29:
agg2/include/agg_scanline_u.h: At global scope:
agg2/include/agg_scanline_u.h:135:22: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
  135 |         scanline_u<T>(const scanline_u<T>&);
      |                      ^
agg2/include/agg_scanline_u.h:135:22: note: remove the ‘< >’
agg2/font_freetype/agg_font_freetype.cpp: In member function ‘void agg::font_engine_freetype_base::update_signature()’:
agg2/font_freetype/agg_font_freetype.cpp:766:44: warning: format ‘%d’ expects argument of type ‘int’, but argument 10 has type ‘FT_Fixed’ {aka ‘long int’} [-Wformat=]
  766 |                     "%s,%u,%d,%d,%d:%dx%d,%d,%d,%d,%d,%d,%d,%08X",
      |                                           ~^
      |                                            |
      |                                            int
      |                                           %ld
......
  774 |                     m_matrix.xx,
      |                     ~~~~~~~~~~~             
      |                              |
      |                              FT_Fixed {aka long int}
agg2/font_freetype/agg_font_freetype.cpp:766:47: warning: format ‘%d’ expects argument of type ‘int’, but argument 11 has type ‘FT_Fixed’ {aka ‘long int’} [-Wformat=]
  766 |                     "%s,%u,%d,%d,%d:%dx%d,%d,%d,%d,%d,%d,%d,%08X",
      |                                              ~^
      |                                               |
      |                                               int
      |                                              %ld
......
  775 |                     m_matrix.xy,
      |                     ~~~~~~~~~~~                
      |                              |
      |                              FT_Fixed {aka long int}
agg2/font_freetype/agg_font_freetype.cpp:766:50: warning: format ‘%d’ expects argument of type ‘int’, but argument 12 has type ‘FT_Fixed’ {aka ‘long int’} [-Wformat=]
  766 |                     "%s,%u,%d,%d,%d:%dx%d,%d,%d,%d,%d,%d,%d,%08X",
      |                                                 ~^
      |                                                  |
      |                                                  int
      |                                                 %ld
......
  776 |                     m_matrix.yx,
      |                     ~~~~~~~~~~~                   
      |                              |
      |                              FT_Fixed {aka long int}
agg2/font_freetype/agg_font_freetype.cpp:766:53: warning: format ‘%d’ expects argument of type ‘int’, but argument 13 has type ‘FT_Fixed’ {aka ‘long int’} [-Wformat=]
  766 |                     "%s,%u,%d,%d,%d:%dx%d,%d,%d,%d,%d,%d,%d,%08X",
      |                                                    ~^
      |                                                     |
      |                                                     int
      |                                                    %ld
......
  777 |                     m_matrix.yy,
      |                     ~~~~~~~~~~~                      
      |                              |
      |                              FT_Fixed {aka long int}
agg2/font_freetype/agg_font_freetype.cpp: In member function ‘void agg::font_engine_freetype_base::write_glyph_to(agg::int8u*) const’:
agg2/font_freetype/agg_font_freetype.cpp:1008:19: warning: enumeration value ‘glyph_data_invalid’ not handled in switch [-Wswitch]
 1008 |             switch(m_data_type)
      |                   ^
agg2/font_freetype/agg_font_freetype.cpp: In instantiation of ‘void agg::decompose_ft_bitmap_mono(const FT_Bitmap&, int, int, bool, Scanline&, ScanlineStorage&) [with Scanline = scanline_bin; ScanlineStorage = scanline_storage_bin; FT_Bitmap = FT_Bitmap_]’:
agg2/font_freetype/agg_font_freetype.cpp:832:45:   required from here
  832 |                     decompose_ft_bitmap_mono(m_cur_face->glyph->bitmap,
      |                     ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
  833 |                                              m_cur_face->glyph->bitmap_left,
      |                                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  834 |                                              flip ? -m_cur_face->glyph->bitmap_top :
      |                                              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  835 |                                                      m_cur_face->glyph->bitmap_top,
      |                                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  836 |                                              flip,
      |                                              ~~~~~
  837 |                                              m_scanline_bin,
      |                                              ~~~~~~~~~~~~~~~
  838 |                                              m_scanlines_bin);
      |                                              ~~~~~~~~~~~~~~~~
agg2/font_freetype/agg_font_freetype.cpp:341:22: warning: comparison of integer expressions of different signedness: ‘int’ and ‘const unsigned int’ [-Wsign-compare]
  341 |         for(i = 0; i < bitmap.rows; i++)
      |                    ~~^~~~~~~~~~~~~
agg2/font_freetype/agg_font_freetype.cpp:346:26: warning: comparison of integer expressions of different signedness: ‘int’ and ‘const unsigned int’ [-Wsign-compare]
  346 |             for(j = 0; j < bitmap.width; j++)
      |                        ~~^~~~~~~~~~~~~~
agg2/font_freetype/agg_font_freetype.cpp: In instantiation of ‘void agg::decompose_ft_bitmap_gray8(const FT_Bitmap&, int, int, bool, Rasterizer&, Scanline&, ScanlineStorage&) [with Rasterizer = rasterizer_scanline_aa<>; Scanline = scanline_u<unsigned char>; ScanlineStorage = scanline_storage_aa<unsigned char>; FT_Bitmap = FT_Bitmap_]’:
agg2/font_freetype/agg_font_freetype.cpp:856:46:   required from here
  856 |                     decompose_ft_bitmap_gray8(m_cur_face->glyph->bitmap,
      |                     ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~
  857 |                                               m_cur_face->glyph->bitmap_left,
      |                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  858 |                                               flip ? -m_cur_face->glyph->bitmap_top :
      |                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  859 |                                                       m_cur_face->glyph->bitmap_top,
      |                                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  860 |                                               flip,
      |                                               ~~~~~
  861 |                                               m_rasterizer,
      |                                               ~~~~~~~~~~~~~
  862 |                                               m_scanline_aa,
      |                                               ~~~~~~~~~~~~~~
  863 |                                               m_scanlines_aa);
      |                                               ~~~~~~~~~~~~~~~
agg2/font_freetype/agg_font_freetype.cpp:382:22: warning: comparison of integer expressions of different signedness: ‘int’ and ‘const unsigned int’ [-Wsign-compare]
  382 |         for(i = 0; i < bitmap.rows; i++)
      |                    ~~^~~~~~~~~~~~~
agg2/font_freetype/agg_font_freetype.cpp:386:26: warning: comparison of integer expressions of different signedness: ‘int’ and ‘const unsigned int’ [-Wsign-compare]
  386 |             for(j = 0; j < bitmap.width; j++)
      |                        ~~^~~~~~~~~~~~~~
In file included from agg2/font_freetype/agg_font_freetype.h:31:
agg2/include/agg_path_storage_integer.h: In instantiation of ‘agg::rect_d agg::path_storage_integer<T, CoordShift>::bounding_rect() const [with T = int; unsigned int CoordShift = 6; agg::rect_d = agg::rect_base<double>]’:
agg2/font_freetype/agg_font_freetype.cpp:888:65:   required from here
  888 |                             rect_d bnd  = m_path32.bounding_rect();
      |                                           ~~~~~~~~~~~~~~~~~~~~~~^~
agg2/include/agg_path_storage_integer.h:174:27: warning: operation on ‘bounds.agg::rect_base<double>::x1’ may be undefined [-Wsequence-point]
  174 |                 bounds.x1 = bounds.x1 = bounds.x2 = bounds.y2 = 0.0;
      |                 ~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
agg2/include/agg_path_storage_integer.h: In instantiation of ‘agg::rect_d agg::path_storage_integer<T, CoordShift>::bounding_rect() const [with T = short int; unsigned int CoordShift = 6; agg::rect_d = agg::rect_base<double>]’:
agg2/font_freetype/agg_font_freetype.cpp:908:65:   required from here
  908 |                             rect_d bnd  = m_path16.bounding_rect();
      |                                           ~~~~~~~~~~~~~~~~~~~~~~^~
agg2/include/agg_path_storage_integer.h:174:27: warning: operation on ‘bounds.agg::rect_base<double>::x1’ may be undefined [-Wsequence-point]
  174 |                 bounds.x1 = bounds.x1 = bounds.x2 = bounds.y2 = 0.0;
      |                 ~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c agg2/src/agg_arc.cpp -o build/temp.linux-x86_64-cpython-312/agg2/src/agg_arc.o
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c agg2/src/agg_bezier_arc.cpp -o build/temp.linux-x86_64-cpython-312/agg2/src/agg_bezier_arc.o
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c agg2/src/agg_curves.cpp -o build/temp.linux-x86_64-cpython-312/agg2/src/agg_curves.o
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c agg2/src/agg_path_storage.cpp -o build/temp.linux-x86_64-cpython-312/agg2/src/agg_path_storage.o
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c agg2/src/agg_rasterizer_scanline_aa.cpp -o build/temp.linux-x86_64-cpython-312/agg2/src/agg_rasterizer_scanline_aa.o
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c agg2/src/agg_trans_affine.cpp -o build/temp.linux-x86_64-cpython-312/agg2/src/agg_trans_affine.o
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c agg2/src/agg_vcgen_contour.cpp -o build/temp.linux-x86_64-cpython-312/agg2/src/agg_vcgen_contour.o
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c agg2/src/agg_vcgen_stroke.cpp -o build/temp.linux-x86_64-cpython-312/agg2/src/agg_vcgen_stroke.o
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -fPIC -DVERSION=1.3.19 -DHAVE_FREETYPE2 -Iagg2/include -Iagg2/font_freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype -I/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/include/freetype2 -I/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/include/python3.12 -c aggdraw.cxx -o build/temp.linux-x86_64-cpython-312/aggdraw.o
In file included from agg2/font_freetype/agg_font_freetype.h:28,
                 from aggdraw.cxx:86:
agg2/include/agg_scanline_storage_bin.h: In member function ‘unsigned int agg::scanline_storage_bin::byte_size() const’:
agg2/include/agg_scanline_storage_bin.h:247:38: warning: unused variable ‘sp’ [-Wunused-variable]
  247 |                     const span_data& sp = m_spans[span_idx++];
      |                                      ^~
In file included from agg2/font_freetype/agg_font_freetype.h:29:
agg2/include/agg_scanline_u.h: At global scope:
agg2/include/agg_scanline_u.h:135:22: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
  135 |         scanline_u<T>(const scanline_u<T>&);
      |                      ^
agg2/include/agg_scanline_u.h:135:22: note: remove the ‘< >’
In file included from agg2/font_freetype/agg_font_freetype.h:35:
agg2/include/agg_font_cache_manager.h: In instantiation of ‘void agg::font_cache_manager<FontEngine>::init_embedded_adaptors(const agg::glyph_cache*, double, double) [with FontEngine = agg::font_engine_freetype_int32]’:
aggdraw.cxx:492:48:   required from ‘void draw_adaptor<PixFmt>::drawtext(float*, PyObject*, FontObject*) [with PixFmt = agg::pixel_formats_rgba32<agg::order_rgba32>; PyObject = _object]’
  492 |             font_manager.init_embedded_adaptors(glyph, x, y);
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~
aggdraw.cxx:462:10:   required from here
  462 |     void drawtext(float xy[2], PyObject* text, FontObject* font)
      |          ^~~~~~~~
agg2/include/agg_font_cache_manager.h:306:17: warning: enumeration value ‘glyph_data_invalid’ not handled in switch [-Wswitch]
  306 |                 switch(gl->data_type)
      |                 ^~~~~~
In file included from aggdraw.cxx:88:
agg2/include/agg_path_storage.h: In function ‘PyObject* draw_ellipse(DrawObject*, PyObject*)’:
agg2/include/agg_path_storage.h:179:20: warning: ‘x’ may be used uninitialized [-Wmaybe-uninitialized]
  179 |             double x, y;
      |                    ^
agg2/include/agg_path_storage.h:179:23: warning: ‘y’ may be used uninitialized [-Wmaybe-uninitialized]
  179 |             double x, y;
      |                       ^
In file included from aggdraw.cxx:80:
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘PyObject* path_coords(PathObject*, PyObject*)’ at aggdraw.cxx:2501:44:
agg2/include/agg_conv_curve.h:143:26: warning: ‘end_x’ may be used uninitialized [-Wmaybe-uninitialized]
  143 |             m_curve3.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  144 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  145 |                           end_x,     end_y);
      |                           ~~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘PyObject* path_coords(PathObject*, PyObject*)’:
agg2/include/agg_conv_curve.h:127:16: note: ‘end_x’ was declared here
  127 |         double end_x;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘PyObject* path_coords(PathObject*, PyObject*)’ at aggdraw.cxx:2501:44:
agg2/include/agg_conv_curve.h:143:26: warning: ‘end_y’ may be used uninitialized [-Wmaybe-uninitialized]
  143 |             m_curve3.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  144 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  145 |                           end_x,     end_y);
      |                           ~~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘PyObject* path_coords(PathObject*, PyObject*)’:
agg2/include/agg_conv_curve.h:128:16: note: ‘end_y’ was declared here
  128 |         double end_y;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘PyObject* path_coords(PathObject*, PyObject*)’ at aggdraw.cxx:2501:44:
agg2/include/agg_conv_curve.h:156:26: warning: ‘ct2_x’ may be used uninitialized [-Wmaybe-uninitialized]
  156 |             m_curve4.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  157 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  158 |                           ct2_x,    ct2_y,
      |                           ~~~~~~~~~~~~~~~~
  159 |                           end_x,    end_y);
      |                           ~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘PyObject* path_coords(PathObject*, PyObject*)’:
agg2/include/agg_conv_curve.h:125:16: note: ‘ct2_x’ was declared here
  125 |         double ct2_x;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘PyObject* path_coords(PathObject*, PyObject*)’ at aggdraw.cxx:2501:44:
agg2/include/agg_conv_curve.h:156:26: warning: ‘ct2_y’ may be used uninitialized [-Wmaybe-uninitialized]
  156 |             m_curve4.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  157 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  158 |                           ct2_x,    ct2_y,
      |                           ~~~~~~~~~~~~~~~~
  159 |                           end_x,    end_y);
      |                           ~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘PyObject* path_coords(PathObject*, PyObject*)’:
agg2/include/agg_conv_curve.h:126:16: note: ‘ct2_y’ was declared here
  126 |         double ct2_y;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43,
    inlined from ‘PyObject* path_close(PathObject*, PyObject*)’ at aggdraw.cxx:2445:25:
agg2/include/agg_conv_curve.h:143:26: warning: ‘end_x’ may be used uninitialized [-Wmaybe-uninitialized]
  143 |             m_curve3.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  144 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  145 |                           end_x,     end_y);
      |                           ~~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘PyObject* path_close(PathObject*, PyObject*)’:
agg2/include/agg_conv_curve.h:127:16: note: ‘end_x’ was declared here
  127 |         double end_x;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43,
    inlined from ‘PyObject* path_close(PathObject*, PyObject*)’ at aggdraw.cxx:2445:25:
agg2/include/agg_conv_curve.h:143:26: warning: ‘end_y’ may be used uninitialized [-Wmaybe-uninitialized]
  143 |             m_curve3.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  144 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  145 |                           end_x,     end_y);
      |                           ~~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘PyObject* path_close(PathObject*, PyObject*)’:
agg2/include/agg_conv_curve.h:128:16: note: ‘end_y’ was declared here
  128 |         double end_y;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43,
    inlined from ‘PyObject* path_close(PathObject*, PyObject*)’ at aggdraw.cxx:2445:25:
agg2/include/agg_conv_curve.h:156:26: warning: ‘ct2_x’ may be used uninitialized [-Wmaybe-uninitialized]
  156 |             m_curve4.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  157 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  158 |                           ct2_x,    ct2_y,
      |                           ~~~~~~~~~~~~~~~~
  159 |                           end_x,    end_y);
      |                           ~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘PyObject* path_close(PathObject*, PyObject*)’:
agg2/include/agg_conv_curve.h:125:16: note: ‘ct2_x’ was declared here
  125 |         double ct2_x;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43,
    inlined from ‘PyObject* path_close(PathObject*, PyObject*)’ at aggdraw.cxx:2445:25:
agg2/include/agg_conv_curve.h:156:26: warning: ‘ct2_y’ may be used uninitialized [-Wmaybe-uninitialized]
  156 |             m_curve4.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  157 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  158 |                           ct2_x,    ct2_y,
      |                           ~~~~~~~~~~~~~~~~
  159 |                           end_x,    end_y);
      |                           ~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘PyObject* path_close(PathObject*, PyObject*)’:
agg2/include/agg_conv_curve.h:126:16: note: ‘ct2_y’ was declared here
  126 |         double ct2_y;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43,
    inlined from ‘void expandPaths(PathObject*)’ at aggdraw.cxx:2288:25:
agg2/include/agg_conv_curve.h:143:26: warning: ‘end_x’ may be used uninitialized [-Wmaybe-uninitialized]
  143 |             m_curve3.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  144 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  145 |                           end_x,     end_y);
      |                           ~~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘void expandPaths(PathObject*)’:
agg2/include/agg_conv_curve.h:127:16: note: ‘end_x’ was declared here
  127 |         double end_x;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43,
    inlined from ‘void expandPaths(PathObject*)’ at aggdraw.cxx:2288:25:
agg2/include/agg_conv_curve.h:143:26: warning: ‘end_y’ may be used uninitialized [-Wmaybe-uninitialized]
  143 |             m_curve3.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  144 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  145 |                           end_x,     end_y);
      |                           ~~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘void expandPaths(PathObject*)’:
agg2/include/agg_conv_curve.h:128:16: note: ‘end_y’ was declared here
  128 |         double end_y;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43,
    inlined from ‘void expandPaths(PathObject*)’ at aggdraw.cxx:2288:25:
agg2/include/agg_conv_curve.h:156:26: warning: ‘ct2_x’ may be used uninitialized [-Wmaybe-uninitialized]
  156 |             m_curve4.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  157 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  158 |                           ct2_x,    ct2_y,
      |                           ~~~~~~~~~~~~~~~~
  159 |                           end_x,    end_y);
      |                           ~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘void expandPaths(PathObject*)’:
agg2/include/agg_conv_curve.h:125:16: note: ‘ct2_x’ was declared here
  125 |         double ct2_x;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43,
    inlined from ‘void expandPaths(PathObject*)’ at aggdraw.cxx:2288:25:
agg2/include/agg_conv_curve.h:156:26: warning: ‘ct2_y’ may be used uninitialized [-Wmaybe-uninitialized]
  156 |             m_curve4.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  157 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  158 |                           ct2_x,    ct2_y,
      |                           ~~~~~~~~~~~~~~~~
  159 |                           end_x,    end_y);
      |                           ~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In function ‘void expandPaths(PathObject*)’:
agg2/include/agg_conv_curve.h:126:16: note: ‘ct2_y’ was declared here
  126 |         double ct2_y;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43:
agg2/include/agg_conv_curve.h:143:26: warning: ‘end_x’ may be used uninitialized [-Wmaybe-uninitialized]
  143 |             m_curve3.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  144 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  145 |                           end_x,     end_y);
      |                           ~~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In member function ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’:
agg2/include/agg_conv_curve.h:127:16: note: ‘end_x’ was declared here
  127 |         double end_x;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43:
agg2/include/agg_conv_curve.h:143:26: warning: ‘end_y’ may be used uninitialized [-Wmaybe-uninitialized]
  143 |             m_curve3.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  144 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  145 |                           end_x,     end_y);
      |                           ~~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In member function ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’:
agg2/include/agg_conv_curve.h:128:16: note: ‘end_y’ was declared here
  128 |         double end_y;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43:
agg2/include/agg_conv_curve.h:156:26: warning: ‘ct2_x’ may be used uninitialized [-Wmaybe-uninitialized]
  156 |             m_curve4.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  157 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  158 |                           ct2_x,    ct2_y,
      |                           ~~~~~~~~~~~~~~~~
  159 |                           end_x,    end_y);
      |                           ~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In member function ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’:
agg2/include/agg_conv_curve.h:125:16: note: ‘ct2_x’ was declared here
  125 |         double ct2_x;
      |                ^~~~~
In member function ‘unsigned int agg::conv_curve<VertexSource>::vertex(double*, double*) [with VertexSource = agg::path_storage]’,
    inlined from ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’ at agg2/include/agg_path_storage.h:182:43:
agg2/include/agg_conv_curve.h:156:26: warning: ‘ct2_y’ may be used uninitialized [-Wmaybe-uninitialized]
  156 |             m_curve4.init(m_last_x, m_last_y,
      |             ~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
  157 |                           *x,       *y,
      |                           ~~~~~~~~~~~~~
  158 |                           ct2_x,    ct2_y,
      |                           ~~~~~~~~~~~~~~~~
  159 |                           end_x,    end_y);
      |                           ~~~~~~~~~~~~~~~~
agg2/include/agg_conv_curve.h: In member function ‘void agg::path_storage::add_path(VertexSource&, unsigned int, bool) [with VertexSource = agg::conv_curve<agg::path_storage>]’:
agg2/include/agg_conv_curve.h:126:16: note: ‘ct2_y’ was declared here
  126 |         double ct2_y;
      |                ^~~~~
creating build/lib.linux-x86_64-cpython-312
g++ -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/include -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.83/lib -L/nix/store/gcci07i5wc02vralf6mccyzkyd5q6zjj-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/laxv31xpv7azplbaiq2q3pgilz7mfrj8-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.83/lib -L/nix/store/gcci07i5wc02vralf6mccyzkyd5q6zjj-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.linux-x86_64-cpython-312/agg2/font_freetype/agg_font_freetype.o build/temp.linux-x86_64-cpython-312/agg2/src/agg_arc.o build/temp.linux-x86_64-cpython-312/agg2/src/agg_bezier_arc.o build/temp.linux-x86_64-cpython-312/agg2/src/agg_curves.o build/temp.linux-x86_64-cpython-312/agg2/src/agg_path_storage.o build/temp.linux-x86_64-cpython-312/agg2/src/agg_rasterizer_scanline_aa.o build/temp.linux-x86_64-cpython-312/agg2/src/agg_trans_affine.o build/temp.linux-x86_64-cpython-312/agg2/src/agg_vcgen_contour.o build/temp.linux-x86_64-cpython-312/agg2/src/agg_vcgen_stroke.o build/temp.linux-x86_64-cpython-312/aggdraw.o -L/nix/store/2dh6zm7vzlsr5xz32jv0h3yqkylkjri2-freetype-2.13.3/lib -L/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib -lfreetype -o build/lib.linux-x86_64-cpython-312/aggdraw.cpython-312-x86_64-linux-gnu.so
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
copying build/lib.linux-x86_64-cpython-312/aggdraw.cpython-312-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/.
running install_egg_info
running egg_info
writing aggdraw.egg-info/PKG-INFO
writing dependency_links to aggdraw.egg-info/dependency_links.txt
writing top-level names to aggdraw.egg-info/top_level.txt
reading manifest file 'aggdraw.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE.txt'
writing manifest file 'aggdraw.egg-info/SOURCES.txt'
Copying aggdraw.egg-info to build/bdist.linux-x86_64/wheel/./aggdraw-1.3.19-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/aggdraw-1.3.19.dist-info/WHEEL
creating '/build/source/dist/.tmp-_hurgvvb/aggdraw-1.3.19-cp312-cp312-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'aggdraw.cpython-312-x86_64-linux-gnu.so'
adding 'aggdraw-1.3.19.dist-info/licenses/LICENSE.txt'
adding 'aggdraw-1.3.19.dist-info/METADATA'
adding 'aggdraw-1.3.19.dist-info/WHEEL'
adding 'aggdraw-1.3.19.dist-info/top_level.txt'
adding 'aggdraw-1.3.19.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built aggdraw-1.3.19-cp312-cp312-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aggdraw-1.3.19-cp312-cp312-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed aggdraw-1.3.19-cp312-cp312-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/yjgiqq1rzqyh7w18w152hgxfcm14vjyq-python3.12-aggdraw-1.3.19
shrinking /nix/store/yjgiqq1rzqyh7w18w152hgxfcm14vjyq-python3.12-aggdraw-1.3.19/lib/python3.12/site-packages/aggdraw.cpython-312-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/yjgiqq1rzqyh7w18w152hgxfcm14vjyq-python3.12-aggdraw-1.3.19...
patching script interpreter paths in /nix/store/yjgiqq1rzqyh7w18w152hgxfcm14vjyq-python3.12-aggdraw-1.3.19
stripping (with command strip and flags -S -p) in  /nix/store/yjgiqq1rzqyh7w18w152hgxfcm14vjyq-python3.12-aggdraw-1.3.19/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/534pi2kry2ip3swvw6q28bw5d6ixy2gv-python3.12-aggdraw-1.3.19-dist
checking for references to /build/ in /nix/store/534pi2kry2ip3swvw6q28bw5d6ixy2gv-python3.12-aggdraw-1.3.19-dist...
patching script interpreter paths in /nix/store/534pi2kry2ip3swvw6q28bw5d6ixy2gv-python3.12-aggdraw-1.3.19-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 11 items                                                             

selftest.py ......F....                                                  [100%]

=================================== FAILURES ===================================
________________________________ test_graphics2 ________________________________

obj = array([[[0., 0., 0.],
        [0., 0., 0.],
        [0., 0., 0.],
        ...,
        [0., 0., 0.],
        [0., 0., ...    [0., 0., 0.],
        ...,
        [0., 0., 0.],
        [0., 0., 0.],
        [0., 0., 0.]]], shape=(800, 600, 3))
mode = 'RGB'

    def fromarray(obj: SupportsArrayInterface, mode: str | None = None) -> Image:
        """
        Creates an image memory from an object exporting the array interface
        (using the buffer protocol)::
    
          from PIL import Image
          import numpy as np
          a = np.zeros((5, 5))
          im = Image.fromarray(a)
    
        If ``obj`` is not contiguous, then the ``tobytes`` method is called
        and :py:func:`~PIL.Image.frombuffer` is used.
    
        In the case of NumPy, be aware that Pillow modes do not always correspond
        to NumPy dtypes. Pillow modes only offer 1-bit pixels, 8-bit pixels,
        32-bit signed integer pixels, and 32-bit floating point pixels.
    
        Pillow images can also be converted to arrays::
    
          from PIL import Image
          import numpy as np
          im = Image.open("hopper.jpg")
          a = np.asarray(im)
    
        When converting Pillow images to arrays however, only pixel values are
        transferred. This means that P and PA mode images will lose their palette.
    
        :param obj: Object with array interface
        :param mode: Optional mode to use when reading ``obj``. Since pixel values do not
          contain information about palettes or color spaces, this can be used to place
          grayscale L mode data within a P mode image, or read RGB data as YCbCr for
          example.
    
          See: :ref:`concept-modes` for general information about modes.
        :returns: An image object.
    
        .. versionadded:: 1.1.6
        """
        arr = obj.__array_interface__
        shape = arr["shape"]
        ndim = len(shape)
        strides = arr.get("strides", None)
        try:
            typekey = (1, 1) + shape[2:], arr["typestr"]
        except KeyError as e:
            if mode is not None:
                typekey = None
                color_modes: list[str] = []
            else:
                msg = "Cannot handle this data type"
                raise TypeError(msg) from e
        if typekey is not None:
            try:
>               typemode, rawmode, color_modes = _fromarray_typemap[typekey]
                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^
E               KeyError: ((1, 1, 3), '<f8')

/nix/store/g5gniibpjf8ggma9ixjvdnh93ln8mk9g-python3.12-pillow-12.0.0/lib/python3.12/site-packages/PIL/Image.py:3285: KeyError

The above exception was the direct cause of the following exception:

    def test_graphics2():
        """See issue #14."""
        from aggdraw import Draw, Symbol, Pen
        from PIL import Image
        import numpy as np
        symbol = Symbol("M400 200 L400 400")
        pen = Pen("red")
>       image = Image.fromarray(np.zeros((800, 600, 3)), mode="RGB")
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

selftest.py:101: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

obj = array([[[0., 0., 0.],
        [0., 0., 0.],
        [0., 0., 0.],
        ...,
        [0., 0., 0.],
        [0., 0., ...    [0., 0., 0.],
        ...,
        [0., 0., 0.],
        [0., 0., 0.],
        [0., 0., 0.]]], shape=(800, 600, 3))
mode = 'RGB'

    def fromarray(obj: SupportsArrayInterface, mode: str | None = None) -> Image:
        """
        Creates an image memory from an object exporting the array interface
        (using the buffer protocol)::
    
          from PIL import Image
          import numpy as np
          a = np.zeros((5, 5))
          im = Image.fromarray(a)
    
        If ``obj`` is not contiguous, then the ``tobytes`` method is called
        and :py:func:`~PIL.Image.frombuffer` is used.
    
        In the case of NumPy, be aware that Pillow modes do not always correspond
        to NumPy dtypes. Pillow modes only offer 1-bit pixels, 8-bit pixels,
        32-bit signed integer pixels, and 32-bit floating point pixels.
    
        Pillow images can also be converted to arrays::
    
          from PIL import Image
          import numpy as np
          im = Image.open("hopper.jpg")
          a = np.asarray(im)
    
        When converting Pillow images to arrays however, only pixel values are
        transferred. This means that P and PA mode images will lose their palette.
    
        :param obj: Object with array interface
        :param mode: Optional mode to use when reading ``obj``. Since pixel values do not
          contain information about palettes or color spaces, this can be used to place
          grayscale L mode data within a P mode image, or read RGB data as YCbCr for
          example.
    
          See: :ref:`concept-modes` for general information about modes.
        :returns: An image object.
    
        .. versionadded:: 1.1.6
        """
        arr = obj.__array_interface__
        shape = arr["shape"]
        ndim = len(shape)
        strides = arr.get("strides", None)
        try:
            typekey = (1, 1) + shape[2:], arr["typestr"]
        except KeyError as e:
            if mode is not None:
                typekey = None
                color_modes: list[str] = []
            else:
                msg = "Cannot handle this data type"
                raise TypeError(msg) from e
        if typekey is not None:
            try:
                typemode, rawmode, color_modes = _fromarray_typemap[typekey]
            except KeyError as e:
                typekey_shape, typestr = typekey
                msg = f"Cannot handle this data type: {typekey_shape}, {typestr}"
>               raise TypeError(msg) from e
E               TypeError: Cannot handle this data type: (1, 1, 3), <f8

/nix/store/g5gniibpjf8ggma9ixjvdnh93ln8mk9g-python3.12-pillow-12.0.0/lib/python3.12/site-packages/PIL/Image.py:3289: TypeError
=========================== short test summary info ============================
FAILED selftest.py::test_graphics2 - TypeError: Cannot handle this data type: (1, 1, 3), <f8
========================= 1 failed, 10 passed in 0.33s =========================
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251120.117cc7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qkph2sflcz4i39krcsk6zjk16jr9w3s4-source`

### Notify maintainers

@onny

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464244
