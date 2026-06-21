From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poppler: 25.10.0 -> 26.06.0
Date: Sun, 21 Jun 2026 02:30:23 +0000
Message-ID: <521663.c4760677617@nixpkgs.nixlore.dev>
In-Reply-To: <521663@nixpkgs.nixlore.dev>
References: <521663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521663#issuecomment-4760677617
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdal will be fixed by https://github.com/NixOS/nixpkgs/pull/518799
@NixOS/geospatial Make sure to merge that PR before the next staging-next merge.

@Hythera Are you sure https://github.com/NixOS/nixpkgs/commit/3df41bb50f03cf8156c71ad4ddd1ff22f6c37641 fixes scribus? I tried building it after applying your changes on top of master and got
```
In file included from /build/scribus-1.7.3/scribus/plugins/import/pdf/pdftextrecognition.h:16,
                 from /build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp:33:
/build/scribus-1.7.3/scribus/plugins/import/pdf/slaoutput.h:240:14: error: 'void SlaOutputDev::beginMarkedContent(const char*, Dict*)' marked 'override', but does not override
  240 |         void beginMarkedContent(const char *name, Dict *properties) override;
      |              ^~~~~~~~~~~~~~~~~~
/build/scribus-1.7.3/scribus/plugins/import/pdf/slaoutput.h:243:14: error: 'void SlaOutputDev::markPoint(const char*)' marked 'override', but does not override
  243 |         void markPoint(const char *name) override;
      |              ^~~~~~~~~
/build/scribus-1.7.3/scribus/plugins/import/pdf/slaoutput.h:244:14: error: 'void SlaOutputDev::markPoint(const char*, Dict*)' marked 'override', but does not override
  244 |         void markPoint(const char *name, Dict *properties) override;
      |              ^~~~~~~~~
/build/scribus-1.7.3/scribus/plugins/import/pdf/slaoutput.h:277:14: error: 'void SlaOutputDev::setSoftMask(GfxState*, const std::array<double, 4>&, bool, Function*, GfxColor*)' marked 'override', but does not override
  277 |         void setSoftMask(GfxState * /*state*/, const std::array<double, 4> & /*bbox*/, bool /*alpha*/, Function * /*transferFunc*/, GfxColor * /*backdropColor*/) override;
      |              ^~~~~~~~~~~
[ 78%] Building CXX object scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/importpdfplugin.cpp.o
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp: In member function 'bool PdfPlug::convert(const QString&)':
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp:353:87: error: cannot convert 'const PDFRectangle' to 'const PDFRectangle*' in initialization
  353 |                         const PDFRectangle *mediaBox = pdfDoc->getPage(1)->getMediaBox();
      |                                                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                                                       |
      |                                                                                       const PDFRectangle
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp: In member function 'QRectF PdfPlug::getCBox(int, int)':
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp:863:61: error: cannot convert 'const PDFRectangle' to 'const PDFRectangle*' in assignment
  863 |                 cBox = m_pdfDoc->getPage(pgNum)->getMediaBox();
      |                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                             |
      |                                                             const PDFRectangle
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp:865:61: error: cannot convert 'const PDFRectangle' to 'const PDFRectangle*' in assignment
  865 |                 cBox = m_pdfDoc->getPage(pgNum)->getBleedBox();
      |                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                             |
      |                                                             const PDFRectangle
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp:867:60: error: cannot convert 'const PDFRectangle' to 'const PDFRectangle*' in assignment
  867 |                 cBox = m_pdfDoc->getPage(pgNum)->getTrimBox();
      |                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                            |
      |                                                            const PDFRectangle
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp:869:60: error: cannot convert 'const PDFRectangle' to 'const PDFRectangle*' in assignment
  869 |                 cBox = m_pdfDoc->getPage(pgNum)->getCropBox();
      |                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                            |
      |                                                            const PDFRectangle
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp:871:59: error: cannot convert 'const PDFRectangle' to 'const PDFRectangle*' in assignment
  871 |                 cBox = m_pdfDoc->getPage(pgNum)->getArtBox();
      |                        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
      |                                                           |
      |                                                           const PDFRectangle
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp: In member function 'QString PdfPlug::UnicodeParsedString(const GooString*) const':
/build/scribus-1.7.3/scribus/plugins/import/pdf/importpdf.cpp:897:18: warning: comparison of integer expressions of different signedness: 'int' and 'std::__cxx11::basic_string<char>::size_type' {aka 'long unsigned int'} [-Wsign-compare]
  897 |         while (i < s1->size())
      |                ~~^~~~~~~~~~~~
[ 78%] Building CXX object scribus/plugins/import/pm/CMakeFiles/importpm.dir/__/revenge/rawpainter.cpp.o
make[2]: *** [scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/build.make:98: scribus/plugins/import/pdf/CMakeFiles/importpdf.dir/importpdf.cpp.o] Error 1
```
EDIT: Also, why not update to 1.7.4?
