From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] x2t: move under onlyoffice-documentserver
Date: Thu, 19 Mar 2026 14:54:22 +0000
Message-ID: <501328.patch.6dd27a616e52@nixpkgs.nixlore.dev>
In-Reply-To: <501328@nixpkgs.nixlore.dev>
References: <501328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501328/commits/6dd27a616e52d31e8ad9e4af60790a8fdbd56224
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer makes sense to have this as its own entry
---
 .../modules/services/web-apps/onlyoffice.nix  |   2 +-
 .../common-cpp20.patch                        |  13 +
 .../common-pole-c20.patch                     |  35 +
 .../common-v8-no-compress-pointers.patch      |  23 +
 .../common-v8-no-snapshots.patch              |  12 +
 .../core-fontengine-custom-fonts-paths.patch  |  27 +
 .../cximage-types.patch                       |  76 ++
 .../doctrenderer-format-security.patch        |  26 +
 .../doctrenderer-v8-iterator.patch            |  16 +
 .../doctrenderer-v8-test.patch                |  76 ++
 .../fontengine-format-security.patch          |  13 +
 .../ofdfile-test.patch                        |  10 +
 .../on/onlyoffice-documentserver/package.nix  |   9 +-
 .../pdffile-limits-include.patch              |  12 +
 .../v8_updates.patch                          |  28 +
 .../onlyoffice-documentserver/versions.json   |   6 +
 .../web-apps-avoid-phantomjs.patch            |  12 +
 .../web-apps-mobile-no-spinner.patch          |  20 +
 .../web-apps-no-mobile.patch                  |  13 +
 .../on/onlyoffice-documentserver/x2t.nix      | 989 ++++++++++++++++++
 .../xlsx-missing-import.patch                 |  12 +
 .../onlyoffice-documentserver/zlib-cstd.patch |  23 +
 .../x2/x2t/MsBinaryFile-pragma-regions.patch  |  47 -
 pkgs/by-name/x2/x2t/common-cpp20.patch        |  13 -
 pkgs/by-name/x2/x2t/common-pole-c20.patch     |  35 -
 .../x2t/common-v8-no-compress-pointers.patch  |  23 -
 .../x2/x2t/common-v8-no-snapshots.patch       |  12 -
 .../core-fontengine-custom-fonts-paths.patch  |  27 -
 pkgs/by-name/x2/x2t/cximage-types.patch       |  76 --
 .../x2/x2t/doctrenderer-format-security.patch |  26 -
 .../x2/x2t/doctrenderer-v8-iterator.patch     |  16 -
 .../by-name/x2/x2t/doctrenderer-v8-test.patch |  76 --
 .../x2/x2t/fontengine-format-security.patch   |  13 -
 pkgs/by-name/x2/x2t/ofdfile-test.patch        |  10 -
 pkgs/by-name/x2/x2t/package.nix               | 987 -----------------
 .../x2/x2t/pdffile-limits-include.patch       |  12 -
 pkgs/by-name/x2/x2t/v8_updates.patch          |  28 -
 .../x2/x2t/web-apps-avoid-phantomjs.patch     |  12 -
 .../x2/x2t/web-apps-mobile-no-spinner.patch   |  20 -
 pkgs/by-name/x2/x2t/web-apps-no-mobile.patch  |  13 -
 pkgs/by-name/x2/x2t/xlsx-missing-import.patch |  12 -
 pkgs/by-name/x2/x2t/zlib-cstd.patch           |  23 -
 42 files changed, 1450 insertions(+), 1484 deletions(-)
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/common-cpp20.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/common-pole-c20.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/common-v8-no-compress-pointers.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/common-v8-no-snapshots.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/core-fontengine-custom-fonts-paths.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/cximage-types.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-format-security.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-iterator.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-test.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/fontengine-format-security.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/ofdfile-test.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/pdffile-limits-include.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/v8_updates.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/versions.json
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/web-apps-avoid-phantomjs.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/web-apps-mobile-no-spinner.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/web-apps-no-mobile.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/xlsx-missing-import.patch
 create mode 100644 pkgs/by-name/on/onlyoffice-documentserver/zlib-cstd.patch
 delete mode 100644 pkgs/by-name/x2/x2t/MsBinaryFile-pragma-regions.patch
 delete mode 100644 pkgs/by-name/x2/x2t/common-cpp20.patch
 delete mode 100644 pkgs/by-name/x2/x2t/common-pole-c20.patch
 delete mode 100644 pkgs/by-name/x2/x2t/common-v8-no-compress-pointers.patch
 delete mode 100644 pkgs/by-name/x2/x2t/common-v8-no-snapshots.patch
 delete mode 100644 pkgs/by-name/x2/x2t/core-fontengine-custom-fonts-paths.patch
 delete mode 100644 pkgs/by-name/x2/x2t/cximage-types.patch
 delete mode 100644 pkgs/by-name/x2/x2t/doctrenderer-format-security.patch
 delete mode 100644 pkgs/by-name/x2/x2t/doctrenderer-v8-iterator.patch
 delete mode 100644 pkgs/by-name/x2/x2t/doctrenderer-v8-test.patch
 delete mode 100644 pkgs/by-name/x2/x2t/fontengine-format-security.patch
 delete mode 100644 pkgs/by-name/x2/x2t/ofdfile-test.patch
 delete mode 100644 pkgs/by-name/x2/x2t/package.nix
 delete mode 100644 pkgs/by-name/x2/x2t/pdffile-limits-include.patch
 delete mode 100644 pkgs/by-name/x2/x2t/v8_updates.patch
 delete mode 100644 pkgs/by-name/x2/x2t/web-apps-avoid-phantomjs.patch
 delete mode 100644 pkgs/by-name/x2/x2t/web-apps-mobile-no-spinner.patch
 delete mode 100644 pkgs/by-name/x2/x2t/web-apps-no-mobile.patch
 delete mode 100644 pkgs/by-name/x2/x2t/xlsx-missing-import.patch
 delete mode 100644 pkgs/by-name/x2/x2t/zlib-cstd.patch

diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 526ef9269645..d56e7855775d 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -50,7 +50,7 @@ in
 
     package = lib.mkPackageOption pkgs "onlyoffice-documentserver" { };
 
-    x2t = lib.mkPackageOption pkgs "x2t" { };
+    x2t = lib.mkPackageOption pkgs "onlyoffice-documentserver.passthru.x2t" { };
 
     port = lib.mkOption {
       type = lib.types.port;
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/common-cpp20.patch b/pkgs/by-name/on/onlyoffice-documentserver/common-cpp20.patch
new file mode 100644
index 000000000000..292b114ade78
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/common-cpp20.patch
@@ -0,0 +1,13 @@
+diff --git a/Common/base.pri b/Common/base.pri
+index e8dc81b132..a1049b8af1 100644
+--- a/Common/base.pri
++++ b/Common/base.pri
+@@ -414,7 +414,7 @@ core_windows:CONFIG += no_batch
+ message($$CORE_BUILDS_PLATFORM_PREFIX/$$CORE_BUILDS_CONFIGURATION_PREFIX)
+ 
+ # COMPILER
+-CONFIG += c++11
++CONFIG += c++20
+ 
+ !core_windows {
+ 	QMAKE_CXXFLAGS += -Wno-register
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/common-pole-c20.patch b/pkgs/by-name/on/onlyoffice-documentserver/common-pole-c20.patch
new file mode 100644
index 000000000000..6e1f7c3f89fa
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/common-pole-c20.patch
@@ -0,0 +1,35 @@
+diff --git a/Common/3dParty/pole/pole.cpp b/Common/3dParty/pole/pole.cpp
+index fbbd2a4b3d..d229e9cf31 100644
+--- a/Common/3dParty/pole/pole.cpp
++++ b/Common/3dParty/pole/pole.cpp
+@@ -1283,19 +1283,19 @@ void DirTree::debug()
+     DirEntry* e = entry( i );
+     if( !e ) continue;
+     std::cout << i << ": ";
+-	if( !e->valid ) std::cout << L"INVALID ";
++	if( !e->valid ) std::wcout << L"INVALID ";
+     std::wcout << e->name << L" ";
+-    if( e->dir ) std::cout << L"(Dir) ";
+-    else std::cout << L"(File) ";
+-    std::cout << e->size << L" ";
+-	std::cout << L"s:" << e->start << L" ";
+-    std::cout << L"(";
+-    if( e->child == End ) std::cout << L"-"; else std::cout << e->child;
++    if( e->dir ) std::wcout << L"(Dir) ";
++    else std::wcout << L"(File) ";
++    std::wcout << e->size << L" ";
++	std::wcout << L"s:" << e->start << L" ";
++    std::wcout << L"(";
++    if( e->child == End ) std::wcout << L"-"; else std::cout << e->child;
+     std::cout << " ";
+-    if( e->prev == End ) std::cout << L"-"; else std::cout << e->prev;
+-    std::cout << L":";
+-    if( e->next == End ) std::cout << L"-"; else std::cout << e->next;
+-    std::cout << L")";    
++    if( e->prev == End ) std::wcout << L"-"; else std::cout << e->prev;
++    std::wcout << L":";
++    if( e->next == End ) std::wcout << L"-"; else std::cout << e->next;
++    std::wcout << L")";    
+     std::cout << std::endl;
+   }
+ }
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/common-v8-no-compress-pointers.patch b/pkgs/by-name/on/onlyoffice-documentserver/common-v8-no-compress-pointers.patch
new file mode 100644
index 000000000000..a26913a80cf2
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/common-v8-no-compress-pointers.patch
@@ -0,0 +1,23 @@
+diff --git a/Common/3dParty/v8/v8.pri b/Common/3dParty/v8/v8.pri
+index 11c7c72d1b..b945146161 100644
+--- a/Common/3dParty/v8/v8.pri
++++ b/Common/3dParty/v8/v8.pri
+@@ -15,7 +15,8 @@ v8_version_89 {
+         isEqual(CORE_BUILDS_PLATFORM_PREFIX, android_x86):CONFIG += build_platform_32
+     }
+ 
+-    !build_platform_32:DEFINES += V8_COMPRESS_POINTERS
++    # seems v8 from nodejs is built without compressed pointers
++    #!build_platform_32:DEFINES += V8_COMPRESS_POINTERS
+ 
+     CORE_V8_PATH_OVERRIDE = $$PWD/../v8_89
+ }
+@@ -57,7 +58,7 @@ core_windows {
+ 
+ core_linux {
+     use_v8_monolith {
+-        LIBS += -L$$CORE_V8_PATH_LIBS -lv8_monolith
++        LIBS += -L$$CORE_V8_PATH_LIBS -lv8
+     } else {
+         SNAPSHOT_LIB=v8_snapshot
+         !exists($$CORE_V8_PATH_LIBS/libv8_snapshot.a) {
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/common-v8-no-snapshots.patch b/pkgs/by-name/on/onlyoffice-documentserver/common-v8-no-snapshots.patch
new file mode 100644
index 000000000000..8670cd15dbaa
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/common-v8-no-snapshots.patch
@@ -0,0 +1,12 @@
+diff --git a/Common/3dParty/v8/v8.pri b/Common/3dParty/v8/v8.pri
+index 11c7c72d1b..d4a55daa2f 100644
+--- a/Common/3dParty/v8/v8.pri
++++ b/Common/3dParty/v8/v8.pri
+@@ -5,7 +5,6 @@ v8_version_89 {
+     CONFIG += c++14
+     CONFIG += use_v8_monolith
+     DEFINES += V8_VERSION_89_PLUS
+-	DEFINES += V8_SUPPORT_SNAPSHOTS
+ 
+     core_win_32:CONFIG += build_platform_32
+     core_linux_32:CONFIG += build_platform_32
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/core-fontengine-custom-fonts-paths.patch b/pkgs/by-name/on/onlyoffice-documentserver/core-fontengine-custom-fonts-paths.patch
new file mode 100644
index 000000000000..e043e77eb8c0
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/core-fontengine-custom-fonts-paths.patch
@@ -0,0 +1,27 @@
+diff --git a/DesktopEditor/fontengine/ApplicationFonts.cpp b/DesktopEditor/fontengine/ApplicationFonts.cpp
+index ed1a01fb1b..ee071f9ebe 100644
+--- a/DesktopEditor/fontengine/ApplicationFonts.cpp
++++ b/DesktopEditor/fontengine/ApplicationFonts.cpp
+@@ -29,6 +29,7 @@
+  * terms at http://creativecommons.org/licenses/by-sa/4.0/legalcode
+  *
+  */
++#include <sstream>
+ #include "ApplicationFonts.h"
+ #include "../common/File.h"
+ #include "../common/Directory.h"
+@@ -1845,6 +1846,14 @@ std::vector<std::wstring> CApplicationFonts::GetSetupFontFiles(const bool& bIsUs
+ 	std::wstring custom_fonts_path = NSSystemUtils::GetEnvVariable(L"CUSTOM_FONTS_PATH");
+ 	if (!custom_fonts_path.empty())
+ 		NSDirectory::GetFiles2(custom_fonts_path, _array, true);
++
++	std::wstring custom_fonts_paths = NSSystemUtils::GetEnvVariable(L"CUSTOM_FONTS_PATHS");
++	if (!custom_fonts_paths.empty()) {
++		std::wistringstream stream(custom_fonts_paths);
++		while (std::getline(stream, custom_fonts_path, L':')) {
++			NSDirectory::GetFiles2(custom_fonts_path, _array, true);
++		}
++	}
+ #endif
+ 
+ 	return _array;
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/cximage-types.patch b/pkgs/by-name/on/onlyoffice-documentserver/cximage-types.patch
new file mode 100644
index 000000000000..59da6dbed373
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/cximage-types.patch
@@ -0,0 +1,76 @@
+diff --git a/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.c b/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.c
+index 00d406d948..afe7283373 100644
+--- a/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.c
++++ b/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.c
+@@ -83,6 +83,7 @@
+ #include "jasper/jas_malloc.h"
+ #include "jasper/jas_math.h"
+ 
++#include "jpc_fix.h"
+ #include "jpc_qmfb.h"
+ #include "jpc_tsfb.h"
+ #include "jpc_math.h"
+@@ -96,7 +97,7 @@
+ 
+ int jpc_ft_analyze(jpc_fix_t *a, int xstart, int ystart, int width, int height,
+   int stride);
+-int jpc_ft_synthesize(int *a, int xstart, int ystart, int width, int height,
++int jpc_ft_synthesize(jpc_fix_t *a, int xstart, int ystart, int width, int height,
+   int stride);
+ 
+ int jpc_ns_analyze(jpc_fix_t *a, int xstart, int ystart, int width, int height,
+@@ -1592,7 +1593,7 @@ int jpc_ft_analyze(jpc_fix_t *a, int xstart, int ystart, int width, int height,
+ 
+ }
+ 
+-int jpc_ft_synthesize(int *a, int xstart, int ystart, int width, int height,
++int jpc_ft_synthesize(jpc_fix_t *a, int xstart, int ystart, int width, int height,
+   int stride)
+ {
+ 	int numrows = height;
+diff --git a/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.h b/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.h
+index 4f43440bca..eb431d4213 100644
+--- a/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.h
++++ b/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.h
+@@ -76,6 +76,8 @@
+ 
+ #include "jasper/jas_seq.h"
+ 
++#include "jpc_fix.h"
++
+ /******************************************************************************\
+ * Constants.
+ \******************************************************************************/
+@@ -101,8 +103,8 @@ any particular platform.  Hopefully, it is not too unreasonable, however. */
+ #endif
+ 
+ typedef struct {
+-	int (*analyze)(int *, int, int, int, int, int);
+-	int (*synthesize)(int *, int, int, int, int, int);
++	int (*analyze)(jpc_fix_t *, int, int, int, int, int);
++	int (*synthesize)(jpc_fix_t *, int, int, int, int, int);
+ 	double *lpenergywts;
+ 	double *hpenergywts;
+ } jpc_qmfb2d_t;
+diff --git a/DesktopEditor/cximage/jasper/jpc/jpc_tsfb.c b/DesktopEditor/cximage/jasper/jpc/jpc_tsfb.c
+index 2a4eaee670..f5ac889c21 100644
+--- a/DesktopEditor/cximage/jasper/jpc/jpc_tsfb.c
++++ b/DesktopEditor/cximage/jasper/jpc/jpc_tsfb.c
+@@ -119,7 +119,7 @@ void jpc_tsfb_destroy(jpc_tsfb_t *tsfb)
+ 	free(tsfb);
+ }
+ 
+-int jpc_tsfb_analyze2(jpc_tsfb_t *tsfb, int *a, int xstart, int ystart,
++int jpc_tsfb_analyze2(jpc_tsfb_t *tsfb, jpc_fix_t *a, int xstart, int ystart,
+   int width, int height, int stride, int numlvls)
+ {
+ 	if (width > 0 && height > 0) {
+@@ -150,7 +150,7 @@ int jpc_tsfb_analyze(jpc_tsfb_t *tsfb, jas_seq2d_t *a)
+ #endif
+ }
+ 
+-int jpc_tsfb_synthesize2(jpc_tsfb_t *tsfb, int *a, int xstart, int ystart,
++int jpc_tsfb_synthesize2(jpc_tsfb_t *tsfb, jpc_fix_t *a, int xstart, int ystart,
+   int width, int height, int stride, int numlvls)
+ {
+ 	if (numlvls > 0) {
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-format-security.patch b/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-format-security.patch
new file mode 100644
index 000000000000..d491f0496676
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-format-security.patch
@@ -0,0 +1,26 @@
+diff --git a/DesktopEditor/doctrenderer/docbuilder_p.h b/DesktopEditor/doctrenderer/docbuilder_p.h
+index d955b3fb33..64ece3555a 100644
+--- a/DesktopEditor/doctrenderer/docbuilder_p.h
++++ b/DesktopEditor/doctrenderer/docbuilder_p.h
+@@ -1400,7 +1400,7 @@ namespace NSDoctRenderer
+ 			FILE* pFile = oFile.OpenFileNative(sFile, append ? L"a+" : L"a");
+ 			if (pFile)
+ 			{
+-				fprintf(pFile, sValueA.c_str());
++				fprintf(pFile, "%s", sValueA.c_str());
+ 				fclose(pFile);
+ 			}
+ 		}
+diff --git a/DesktopEditor/doctrenderer/js_internal/js_logger.cpp b/DesktopEditor/doctrenderer/js_internal/js_logger.cpp
+index b59ce98b0d..795dcb9ec0 100644
+--- a/DesktopEditor/doctrenderer/js_internal/js_logger.cpp
++++ b/DesktopEditor/doctrenderer/js_internal/js_logger.cpp
+@@ -21,7 +21,7 @@ namespace NSJSBase
+ 
+ 		if (g_logger_file.length() == 1)
+ 		{
+-			printf(details);
++			printf("%s", details);
+ 			printf(": %d\n", (int)(dwCur - g_logger_time));
+ 		}
+ 		else
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-iterator.patch b/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-iterator.patch
new file mode 100644
index 000000000000..25c08ad87f0c
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-iterator.patch
@@ -0,0 +1,16 @@
+diff --git a/DesktopEditor/doctrenderer/js_internal/v8/v8_base.cpp b/DesktopEditor/doctrenderer/js_internal/v8/v8_base.cpp
+index bacd5dedac..4749d8fecb 100644
+--- a/DesktopEditor/doctrenderer/js_internal/v8/v8_base.cpp
++++ b/DesktopEditor/doctrenderer/js_internal/v8/v8_base.cpp
+@@ -259,10 +259,7 @@ namespace NSJSBase
+ 		m_internal->m_contextPersistent.Reset();
+ 		// destroy native object in the weak handles before isolate disposal
+ 		v8::Isolate* isolate = m_internal->m_isolate;
+-		{
+-			v8::Isolate::Scope scope(isolate);
+-			isolate->VisitHandlesWithClassIds(WeakHandleVisitor::getInstance());
+-		}
++		std::cerr << "Could not release memory. This is a nix-specific leak, but should be fine as long as it doesn't happen too frequently" << std::endl;
+ 		isolate->Dispose();
+ 		m_internal->m_isolate = NULL;
+ 	}
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-test.patch b/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-test.patch
new file mode 100644
index 000000000000..3a0e17fac99a
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/doctrenderer-v8-test.patch
@@ -0,0 +1,76 @@
+diff --git a/DesktopEditor/doctrenderer/test/json/main.cpp b/DesktopEditor/doctrenderer/test/json/main.cpp
+index e5c6a0e52d..9b127a9c44 100644
+--- a/DesktopEditor/doctrenderer/test/json/main.cpp
++++ b/DesktopEditor/doctrenderer/test/json/main.cpp
+@@ -472,26 +472,26 @@ TEST_F(CJSONTest, image_externalize)
+ 	int width = 1080;
+ 	int height = 480;
+ 	BYTE* bits = CValue::AllocImageBits(width, height);
+-	CValue img = CValue::CreateImage(bits, width, height, ifBGRA);
++	CValue img = CValue::CreateImage(bits, width, height, ImageFormat::ifBGRA);
+ 
+ 	EXPECT_TRUE(img.IsImage());
+ 	EXPECT_EQ(img.GetImageBits(), bits);
+ 	EXPECT_EQ(img.GetImageWidth(), width);
+ 	EXPECT_EQ(img.GetImageHeight(), height);
+-	EXPECT_EQ(img.GetImageFormat(), ifBGRA);
++	EXPECT_EQ(img.GetImageFormat(), ImageFormat::ifBGRA);
+ 
+ 	CValue::FreeImageBits(bits);
+ 
+ 	width = 50;
+ 	height = 100;
+ 	bits = CValue::AllocImageBits(width, height);
+-	img = CValue::CreateImage(bits, width, height, ifRGBA);
++	img = CValue::CreateImage(bits, width, height, ImageFormat::ifRGBA);
+ 
+ 	EXPECT_TRUE(img.IsImage());
+ 	EXPECT_EQ(img.GetImageBits(), bits);
+ 	EXPECT_EQ(img.GetImageWidth(), width);
+ 	EXPECT_EQ(img.GetImageHeight(), height);
+-	EXPECT_EQ(img.GetImageFormat(), ifRGBA);
++	EXPECT_EQ(img.GetImageFormat(), ImageFormat::ifRGBA);
+ 
+ 	CValue::FreeImageBits(bits);
+ }
+@@ -501,25 +501,25 @@ TEST_F(CJSONTest, image_not_externalize)
+ 	int width = 320;
+ 	int height = 480;
+ 	BYTE* bits = CValue::AllocImageBits(width, height);
+-	CValue img = CValue::CreateImage(bits, width, height, ifARGB, false);
++	CValue img = CValue::CreateImage(bits, width, height, ImageFormat::ifARGB, false);
+ 
+ 	EXPECT_TRUE(img.IsImage());
+ 	EXPECT_EQ(img.GetImageBits(), bits);
+ 	EXPECT_EQ(img.GetImageWidth(), width);
+ 	EXPECT_EQ(img.GetImageHeight(), height);
+-	EXPECT_EQ(img.GetImageFormat(), ifARGB);
++	EXPECT_EQ(img.GetImageFormat(), ImageFormat::ifARGB);
+ }
+ 
+ TEST_F(CJSONTest, image_wrong_size)
+ {
+ 	BYTE* bits = CValue::AllocImageBits(100, 100);
+-	CValue img = CValue::CreateImage(bits, 0, 100, ifARGB, false);
++	CValue img = CValue::CreateImage(bits, 0, 100, ImageFormat::ifARGB, false);
+ 	EXPECT_TRUE(img.IsUndefined());
+-	img = CValue::CreateImage(bits, -1, 100, ifARGB, false);
++	img = CValue::CreateImage(bits, -1, 100, ImageFormat::ifARGB, false);
+ 	EXPECT_TRUE(img.IsUndefined());
+-	img = CValue::CreateImage(bits, 0, 0, ifARGB, false);
++	img = CValue::CreateImage(bits, 0, 0, ImageFormat::ifARGB, false);
+ 	EXPECT_TRUE(img.IsUndefined());
+-	img = CValue::CreateImage(bits, -100, -100, ifARGB, false);
++	img = CValue::CreateImage(bits, -100, -100, ImageFormat::ifARGB, false);
+ 	EXPECT_TRUE(img.IsUndefined());
+ }
+ 
+@@ -593,7 +593,7 @@ TEST_F(CJSONTest, wrong_usage)
+ 	EXPECT_EQ(val.GetCount(), 0);
+ 	EXPECT_EQ(val.GetData(), nullptr);
+ 	EXPECT_EQ(val.GetImageBits(), nullptr);
+-	EXPECT_EQ(val.GetImageFormat(), ifInvalid);
++	EXPECT_EQ(val.GetImageFormat(), ImageFormat::ifInvalid);
+ 	EXPECT_EQ(val.GetImageHeight(), 0);
+ 	EXPECT_EQ(val.GetImageWidth(), 0);
+ #endif
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/fontengine-format-security.patch b/pkgs/by-name/on/onlyoffice-documentserver/fontengine-format-security.patch
new file mode 100644
index 000000000000..369299745fc6
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/fontengine-format-security.patch
@@ -0,0 +1,13 @@
+diff --git a/DesktopEditor/fontengine/MemoryStream.h b/DesktopEditor/fontengine/MemoryStream.h
+index 4abebc1290..9f4a61ee5d 100644
+--- a/DesktopEditor/fontengine/MemoryStream.h
++++ b/DesktopEditor/fontengine/MemoryStream.h
+@@ -59,7 +59,7 @@ static void LOGGING(const std::string& strFile, const std::wstring& strMessage)
+ 	NSFile::CUtf8Converter::GetUtf8StringFromUnicode(strMessage.c_str(), (LONG)strMessage.length(), pData, lLen);
+ 	pData[lLen] = 0;
+ 
+-	fprintf(f, (char*)pData);
++	fprintf(f, "%s", (char*)pData);
+ 	fprintf(f, "\n");
+ 	fclose(f);
+ 
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/ofdfile-test.patch b/pkgs/by-name/on/onlyoffice-documentserver/ofdfile-test.patch
new file mode 100644
index 000000000000..5d55bdfc0444
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/ofdfile-test.patch
@@ -0,0 +1,10 @@
+diff --git a/OFDFile/test/main.cpp b/OFDFile/test/main.cpp
+index 92189f10ff..7aff6df96f 100644
+--- a/OFDFile/test/main.cpp
++++ b/OFDFile/test/main.cpp
+@@ -1,4 +1,4 @@
+-#include "../OfdFile.h"
++#include "../OFDFile.h"
+ #include <iostream>
+ 
+ #include "../../DesktopEditor/common/Directory.h"
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index 61f9d7e50ae8..03915fb061ee 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -1,6 +1,7 @@
 {
   buildFHSEnv,
   buildNpmPackage,
+  callPackage,
   dpkg,
   fetchFromGitHub,
   fetchurl,
@@ -13,13 +14,13 @@
   stdenv,
   vips,
   writeScript,
-  x2t,
 
   extra-fonts ? [ ],
 }:
 
 let
   version = "9.2.1";
+  x2t = callPackage ./x2t.nix { };
   server-src = fetchFromGitHub {
     owner = "ONLYOFFICE";
     repo = "server";
@@ -190,12 +191,16 @@ let
 
     passthru = {
       inherit
+        x2t
         x2t-with-fonts-and-themes
         common
         docservice
         fileconverter
         ;
-      tests = nixosTests.onlyoffice;
+      tests = {
+        nixosTest = nixosTests.onlyoffice;
+      }
+      // x2t.tests;
       fhs = buildFHSEnv {
         name = "onlyoffice-wrapper";
 
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/pdffile-limits-include.patch b/pkgs/by-name/on/onlyoffice-documentserver/pdffile-limits-include.patch
new file mode 100644
index 000000000000..722b335f8e28
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/pdffile-limits-include.patch
@@ -0,0 +1,12 @@
+diff --git a/PdfFile/SrcWriter/Utils.cpp b/PdfFile/SrcWriter/Utils.cpp
+index f4fcd884c6..0454c2a75a 100644
+--- a/PdfFile/SrcWriter/Utils.cpp
++++ b/PdfFile/SrcWriter/Utils.cpp
+@@ -33,6 +33,7 @@
+ #include <vector>
+ #include <ctime>
+ #include <cwctype>
++#include <limits>
+ 
+ namespace PdfWriter
+ {
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/v8_updates.patch b/pkgs/by-name/on/onlyoffice-documentserver/v8_updates.patch
new file mode 100644
index 000000000000..48697ca3dc5c
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/v8_updates.patch
@@ -0,0 +1,28 @@
+diff --git a/Common/3dParty/v8/v8.pri b/Common/3dParty/v8/v8.pri
+index 11c7c72d1b..eef42d3fc5 100644
+--- a/Common/3dParty/v8/v8.pri
++++ b/Common/3dParty/v8/v8.pri
+@@ -57,7 +57,7 @@ core_windows {
+ 
+ core_linux {
+     use_v8_monolith {
+-        LIBS += -L$$CORE_V8_PATH_LIBS -lv8_monolith
++        LIBS += -L$$CORE_V8_PATH_LIBS -lv8
+     } else {
+         SNAPSHOT_LIB=v8_snapshot
+         !exists($$CORE_V8_PATH_LIBS/libv8_snapshot.a) {
+diff --git a/DesktopEditor/doctrenderer/js_internal/v8/inspector/v8_inspector_client.cpp b/DesktopEditor/doctrenderer/js_internal/v8/inspector/v8_inspector_client.cpp
+index dbfda9807c..78af9a4e3a 100644
+--- a/DesktopEditor/doctrenderer/js_internal/v8/inspector/v8_inspector_client.cpp
++++ b/DesktopEditor/doctrenderer/js_internal/v8/inspector/v8_inspector_client.cpp
+@@ -22,7 +22,9 @@ namespace NSJSBase
+ 		// initialize all V8 inspector stuff
+ 		m_pChannel.reset(new CV8InspectorChannelImpl(m_pIsolate, fOnResponse));
+ 		m_pInspector = v8_inspector::V8Inspector::create(m_pIsolate, this);
+-		m_pSession = m_pInspector->connect(m_nContextGroupId, m_pChannel.get(), v8_inspector::StringView());
++		m_pSession = m_pInspector->connect(m_nContextGroupId, m_pChannel.get(), v8_inspector::StringView(),
++		    v8_inspector::V8Inspector::kFullyTrusted,
++		    v8_inspector::V8Inspector::kNotWaitingForDebugger);
+ 		context->SetAlignedPointerInEmbedderData(1, this);
+ 
+ 		v8_inspector::StringView oContextName = convertToStringView("inspector" + std::to_string(nContextGroupId));
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/versions.json b/pkgs/by-name/on/onlyoffice-documentserver/versions.json
new file mode 100644
index 000000000000..84ec2a43e4c0
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/versions.json
@@ -0,0 +1,6 @@
+{
+  "DocumentServer": {
+    "version": "9.2.0",
+    "hash": "xxx"
+  }
+}
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/web-apps-avoid-phantomjs.patch b/pkgs/by-name/on/onlyoffice-documentserver/web-apps-avoid-phantomjs.patch
new file mode 100644
index 000000000000..dd2a4b07eca5
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/web-apps-avoid-phantomjs.patch
@@ -0,0 +1,12 @@
+diff --git a/build/package.json b/build/package.json
+index 96b35b328a..f8ec8397b4 100644
+--- a/package.json
++++ b/package.json
+@@ -45,7 +45,6 @@
+   },
+   "devDependencies": {
+     "chai": "^5.1.0",
+-    "grunt-mocha": "^1.2.0",
+     "mocha": "^10.2.0"
+   }
+ }
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/web-apps-mobile-no-spinner.patch b/pkgs/by-name/on/onlyoffice-documentserver/web-apps-mobile-no-spinner.patch
new file mode 100644
index 000000000000..b07f420dc4d6
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/web-apps-mobile-no-spinner.patch
@@ -0,0 +1,20 @@
+diff --git a/vendor/framework7-react/build/build.js b/vendor/framework7-react/build/build.js
+index 50828275f1..48a609e033 100644
+--- a/build/build.js
++++ b/build/build.js
+@@ -12,14 +12,13 @@ Promise.all([
+     const { default: ora } = oramodule,
+         { default: chalk } = chalkmodule;
+ 
+-    const spinner = ora(env === 'production' ? 'building for production...' : 'building development version...').start();
++    console.log(env === 'production' ? 'building for production...' : 'building development version...');
+ 
+     rm('./www/', (removeErr) => {
+       if (removeErr) throw removeErr;
+ 
+       webpack(config, (err, stats) => {
+         if (err) throw err;
+-        spinner.stop();
+ 
+         process.stdout.write(`${stats.toString({
+           colors: true,
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/web-apps-no-mobile.patch b/pkgs/by-name/on/onlyoffice-documentserver/web-apps-no-mobile.patch
new file mode 100644
index 000000000000..288af88e42ad
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/web-apps-no-mobile.patch
@@ -0,0 +1,13 @@
+diff --git a/build/Gruntfile.js b/build/Gruntfile.js
+index 044fa02213..d4fac2ff01 100644
+--- a/Gruntfile.js
++++ b/Gruntfile.js
+@@ -830,7 +830,7 @@ module.exports = function(grunt) {
+                                                             'replace:writeVersion', 'replace:prepareHelp', 'clean:postbuild']);
+ 
+     grunt.registerTask('deploy-app-mobile',             ['mobile-app-init', 'clean:deploy', /*'cssmin',*/ /*'copy:template-backup',*/
+-                                                            'htmlmin', /*'requirejs',*/ 'exec:webpack_install', 'exec:webpack_app_build', /*'copy:template-restore',*/
++                                                            'htmlmin', /*'requirejs',*/ /*'exec:webpack_install', 'exec:webpack_app_build',*/ /*'copy:template-restore',*/
+                                                             /*'clean:template-backup',*/ 'copy:localization', 'copy:index-page',
+                                                             'copy:images-app', 'copy:webpack-dist', 'concat', 'json-minify'/*,*/
+                                                             /*'replace:writeVersion', 'replace:fixResourceUrl'*/]);
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix b/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
new file mode 100644
index 000000000000..bc9c76ea9bf2
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/x2t.nix
@@ -0,0 +1,989 @@
+{
+  autoconf,
+  automake,
+  boost,
+  buildNpmPackage,
+  closurecompiler,
+  fetchFromGitHub,
+  glibc,
+  harfbuzz,
+  libheif,
+  nixosTests,
+  optipng,
+  x265,
+  libde265,
+  icu,
+  jdk,
+  lib,
+  nodejs_22,
+  nodejs-slim_22,
+  openssl,
+  pkg-config,
+  python3,
+  qt5,
+  runCommand,
+  stdenv,
+  writers,
+  writeScript,
+  onlyoffice-documentserver,
+  grunt-cli,
+}:
+
+let
+  openssl' = openssl.override {
+    enableMD2 = true;
+    static = true;
+  };
+
+  qmake = qt5.qmake;
+  fixIcu = writeScript "fix-icu.sh" ''
+    substituteInPlace \
+      $BUILDRT/Common/3dParty/icu/icu.pri \
+      --replace-fail "ICU_MAJOR_VER = 74" "ICU_MAJOR_VER = ${lib.versions.major icu.version}"
+
+    mkdir $BUILDRT/Common/3dParty/icu/linux_64
+    ln -s ${icu}/lib $BUILDRT/Common/3dParty/icu/linux_64/build
+  '';
+  icuQmakeFlags = [
+    "QMAKE_LFLAGS+=-Wl,--no-undefined"
+    "QMAKE_LFLAGS+=-licuuc"
+    "QMAKE_LFLAGS+=-licudata"
+    "QMAKE_LFLAGS+=-L${icu}/lib"
+  ];
+  # see core/Common/3dParty/html/fetch.py
+  gumbo-parser-src = fetchFromGitHub {
+    owner = "google";
+    repo = "gumbo-parser";
+    rev = "aa91b27b02c0c80c482e24348a457ed7c3c088e0";
+    hash = "sha256-+607iXJxeWKoCwb490pp3mqRZ1fWzxec0tJOEFeHoCs=";
+  };
+  # see core/Common/3dParty/html/fetch.sh
+  katana-parser-src = fetchFromGitHub {
+    owner = "jasenhuang";
+    repo = "katana-parser";
+    rev = "be6df458d4540eee375c513958dcb862a391cdd1";
+    hash = "sha256-SYJFLtrg8raGyr3zQIEzZDjHDmMmt+K0po3viipZW5c=";
+  };
+  # see build_tools scripts/core_common/modules/googletest.py
+  googletest-src = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    tag = "v1.13.0";
+    hash = "sha256-LVLEn+e7c8013pwiLzJiiIObyrlbBHYaioO/SWbItPQ=";
+  };
+  # 'latest' version
+  # (see build_tools scripts/core_common/modules/hyphen.py)
+  hyphen-src = fetchFromGitHub {
+    owner = "hunspell";
+    repo = "hyphen";
+    rev = "73dd2967c8e1e4f6d7334ee9e539a323d6e66cbd";
+    hash = "sha256-WIHpSkOwHkhMvEKxOlgf6gsPs9T3xkzguD8ONXARf1U=";
+  };
+  # core/Common/3dParty/md/fetch.py
+  md4c-src = fetchFromGitHub {
+    owner = "mity";
+    repo = "md4c";
+    rev = "481fbfbdf72daab2912380d62bb5f2187d438408";
+    hash = "sha256-zhInM3R0CJUqnzh6wRxMwlUdErovplbZQ5IwXe9XzZ4=";
+  };
+  # core/Common/3dParty/apple/fetch.py
+  glm-src = fetchFromGitHub {
+    owner = "g-truc";
+    repo = "glm";
+    rev = "33b4a621a697a305bc3a7610d290677b96beb181";
+    hash = "sha256-wwGI17vlQzL/x1O0ANr5+KgU1ETnATpLw3njpKfjnKQ=";
+  };
+  # core/Common/3dParty/apple/fetch.py
+  mdds-src = fetchFromGitHub {
+    owner = "kohei-us";
+    repo = "mdds";
+    rev = "0783158939c6ce4b0b1b89e345ab983ccb0f0ad0";
+    hash = "sha256-HMGMxMRO6SadisUjZ0ZNBGQqksNDFkEh3yaQGet9rc0=";
+  };
+  # core/Common/3dParty/apple/fetch.py
+  librevenge-src = fetchFromGitHub {
+    owner = "DistroTech";
+    repo = "librevenge";
+    rev = "becd044b519ab83893ad6398e3cbb499a7f0aaf4";
+    hash = "sha256-2YRxuMYzKvvQHiwXH08VX6GRkdXnY7q05SL05Vbn0Vs=";
+  };
+  # core/Common/3dParty/apple/fetch.py
+  libodfgen-src = fetchFromGitHub {
+    owner = "DistroTech";
+    repo = "libodfgen";
+    rev = "8ef8c171ebe3c5daebdce80ee422cf7bb96aa3bc";
+    hash = "sha256-Bv/smZFmZn4PEAcOlXD2Z4k96CK7A7YGDHFDsqZpuiE=";
+  };
+  # core/Common/3dParty/apple/fetch.py
+  libetonyek-src = fetchFromGitHub {
+    owner = "LibreOffice";
+    repo = "libetonyek";
+    rev = "cb396b4a9453a457469b62a740d8fb933c9442c3";
+    hash = "sha256-nFYI7PbcLyquhAWVGkjNLHp+tymv+Pzvfa5DNPeqZiw=";
+  };
+  #qmakeFlags = [ "CONFIG+=debug" ];
+  qmakeFlags = [ ];
+  dontStrip = false;
+
+  # x2t is not 'directly' versioned, so we version it after the version
+  # of documentserver it's pulled into as a submodule
+  version = "9.2.1";
+  core-rev = "a22f0bfb6032e91f218951ef1c0fc29f6d1ceb36";
+  core = fetchFromGitHub {
+    owner = "ONLYOFFICE";
+    repo = "core";
+    # rev that the 'core' submodule in documentserver points at
+    rev = core-rev;
+    hash = "sha256-RSoCRcUGnavcNdZEfmBdtxJbEXhiOvbA8IwSeGBkWcs=";
+  };
+  # mini implementation of https://github.com/kentcdodds/cross-env
+  # because that was not trivial to package and we don't need most
+  # of its functionality anyway
+  cross-env = writers.writePython3Bin "cross-env" { } ''
+    import os
+    import subprocess
+    import sys
+
+    env = os.environ
+    cmd = []
+
+    for k in sys.argv[1:]:
+        if '=' in k:
+            env[k.split('=')[0]] = k.split('=')[1]
+        else:
+            cmd += [k]
+
+    subprocess.run(cmd, env=env)
+  '';
+  # rev that the 'web-apps' submodule in documentserver points at
+  web-apps-rev = "c2074bbff69902490d49fa7fb511801a11c581f4";
+  web-apps-hash = "sha256-i+m8a1b8RaVmyUAC+FiEdSyXmPWse9XaJaaLL7iq73o=";
+  web-apps-mobile = buildNpmPackage (finalAttrs: {
+    name = "web-apps-mobile";
+
+    src = fetchFromGitHub {
+      owner = "ONLYOFFICE";
+      repo = "web-apps";
+      rev = web-apps-rev;
+      hash = web-apps-hash;
+    };
+
+    patches = [
+      # the spinner floods the output to the point of
+      # exhausting memory...
+      ./web-apps-mobile-no-spinner.patch
+    ];
+
+    sourceRoot = "${finalAttrs.src.name}/vendor/framework7-react";
+
+    npmDepsHash = "sha256-EBUseLFZ5Hc1DHRWL/2erOjlxfm4wHgyIURi5XTXNP8=";
+
+    dontNpmBuild = true;
+
+    preBuild = ''
+      export PRODUCT_VERSION=${version}
+      # 'd' is for 'debug'
+      export BUILD_NUMBER=$(echo "${web-apps-rev}" | tr d _)
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      chmod u+wx ../../apps/*/mobile
+
+      npm run deploy-word
+      mkdir -p $out/documenteditor/mobile
+      mv ../../apps/documenteditor/mobile/css $out/documenteditor/mobile
+      mv ../../apps/documenteditor/mobile/dist $out/documenteditor/mobile
+      mv ../../apps/documenteditor/mobile/index.html $out/documenteditor/mobile
+
+      npm run deploy-cell
+      mkdir -p $out/spreadsheeteditor/mobile
+      mv ../../apps/spreadsheeteditor/mobile/css $out/spreadsheeteditor/mobile
+      mv ../../apps/spreadsheeteditor/mobile/dist $out/spreadsheeteditor/mobile
+      mv ../../apps/spreadsheeteditor/mobile/index.html $out/spreadsheeteditor/mobile
+
+      npm run deploy-slide
+      mkdir -p $out/presentationeditor/mobile
+      mv ../../apps/presentationeditor/mobile/css $out/presentationeditor/mobile
+      mv ../../apps/presentationeditor/mobile/dist $out/presentationeditor/mobile
+      mv ../../apps/presentationeditor/mobile/index.html $out/presentationeditor/mobile
+
+      npm run deploy-visio
+      mkdir -p $out/visioeditor/mobile
+      mv ../../apps/visioeditor/mobile/css $out/visioeditor/mobile
+      mv ../../apps/visioeditor/mobile/dist $out/visioeditor/mobile
+      mv ../../apps/visioeditor/mobile/index.html $out/visioeditor/mobile
+
+      runHook postInstall
+    '';
+  });
+  web-apps = buildNpmPackage (finalAttrs: {
+    name = "onlyoffice-core-web-apps";
+
+    # workaround for https://github.com/NixOS/nixpkgs/issues/477803
+    nodejs = nodejs_22;
+
+    src = fetchFromGitHub {
+      owner = "ONLYOFFICE";
+      repo = "web-apps";
+      # rev that the 'web-apps' submodule in documentserver points at
+      rev = web-apps-rev;
+      hash = web-apps-hash;
+    };
+    sourceRoot = "${finalAttrs.src.name}/build";
+
+    patches = [
+      ./web-apps-avoid-phantomjs.patch
+      # mobile resources are created separately
+      # in the web-apps-mobile derivation
+      ./web-apps-no-mobile.patch
+    ];
+
+    npmDepsHash = "sha256-Uen7gl6w/0A4MDk+7j+exkdwfCYqMSPJidad8AM60eQ=";
+
+    nativeBuildInputs = [
+      autoconf
+      automake
+      grunt-cli
+      optipng
+    ];
+
+    dontNpmBuild = true;
+
+    preBuild = ''
+      export PRODUCT_VERSION=${version}
+
+      # for device_scale.js
+      chmod u+rwx ../..
+      ln -s ${sdkjs.src} ../../sdkjs
+    '';
+
+    postBuild = ''
+      chmod u+w ..
+      mkdir ../deploy
+      chmod u+w -R ../apps
+
+      mkdir -p ./node_modules/optipng-bin/vendor
+      ln -s ${optipng}/bin/optipng ./node_modules/optipng-bin/vendor/optipng
+
+      grunt
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mv ../deploy/web-apps $out
+
+      for component in documenteditor spreadsheeteditor presentationeditor visioeditor; do
+        ln -s ${web-apps-mobile}/$component/mobile/css $out/apps/$component/mobile/css
+        rm -r $out/apps/$component/mobile/dist
+        ln -s ${web-apps-mobile}/$component/mobile/dist $out/apps/$component/mobile/dist
+        ln -s ${web-apps-mobile}/$component/mobile/index.html $out/apps/$component/mobile/index.html
+      done
+
+      runHook postInstall
+    '';
+  });
+  sdkjs = buildNpmPackage (finalAttrs: {
+    name = "onlyoffice-core-sdkjs";
+    src = fetchFromGitHub {
+      owner = "ONLYOFFICE";
+      repo = "sdkjs";
+      # rev that the 'sdkjs' submodule in documentserver points at
+      rev = "1e81e7e844fcc602c639067cce7d7726749dc11b";
+      hash = "sha256-9vDGU8paLUAk3GtLbawhog2EDtCVHzNPBjkryxyg6Gs=";
+    };
+    sourceRoot = "${finalAttrs.src.name}/build";
+
+    postPatch = ''
+      cp npm-shrinkwrap.json package-lock.json
+    '';
+
+    npmDepsHash = "sha256-C+qp5d4wYmlrEGjIeBsjRhpivy6wKBppJWbcj1z9fbM=";
+
+    dontNpmBuild = true;
+
+    nativeBuildInputs = [
+      grunt-cli
+      jdk
+    ];
+
+    postBuild = ''
+      chmod u+w ..
+
+      # the one from node_modules seems a weird hybrid between dynamic and static linking
+      cp ${closurecompiler}/bin/closure-compiler node_modules/google-closure-compiler-linux/compiler
+
+      grunt
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mv ../deploy/sdkjs $out
+      cp ../common/device_scale.js $out/common
+
+      runHook postInstall
+    '';
+  });
+  dictionaries = fetchFromGitHub {
+    owner = "ONLYOFFICE";
+    repo = "dictionaries";
+    rev = "d3223bbb777883db66ac3cd249f71c6ebdc992c7";
+    hash = "sha256-7hvztNYnYjyOl3ynGP0vqtx9jLPp09XVDNIow1RYuWM=";
+  };
+  buildCoreComponent =
+    rootdir: attrs:
+    stdenv.mkDerivation (
+      finalAttrs:
+      {
+        pname = "onlyoffice-core-${rootdir}";
+        # Could be neater, but these are intermediate derivations anyway
+        version = core-rev;
+        src = core;
+        sourceRoot = "${finalAttrs.src.name}/${rootdir}";
+        dontWrapQtApps = true;
+        nativeBuildInputs = [
+          qmake
+        ];
+        inherit dontStrip qmakeFlags;
+        prePatch = ''
+          export SRCRT=$(pwd)
+          cd $(echo "${rootdir}" | sed -s "s/[^/]*/../g")
+          export BUILDRT=$(pwd)
+          ln -s $(pwd)/../source ../core
+          chmod -R u+w .
+        '';
+        postPatch = ''
+          cd $SRCRT
+        '';
+
+        installPhase = ''
+          runHook preInstall
+
+          mkdir -p $out/lib
+          # debug builds are a level deeper than release builds
+          find $BUILDRT/build -type f -exec cp {} $out/lib \;
+
+          runHook postInstall
+        '';
+      }
+      // attrs
+    );
+  buildCoreTests =
+    rootdir: attrs:
+    (buildCoreComponent rootdir (
+      {
+        doCheck = true;
+        qmakeFlags = qmakeFlags ++ icuQmakeFlags;
+        checkPhase = ''
+          runHook preCheck
+          TEST=$(find . -type f -name test)
+          if [ -f "$TEST" ]; then
+              $TEST
+          else
+              echo "Test executable not found"
+              find .
+              exit 1
+          fi
+          runHook postCheck
+        '';
+        installPhase = ''
+          touch $out
+        '';
+      }
+      // attrs
+    ));
+  unicodeConverter = buildCoreComponent "UnicodeConverter" {
+    patches = [
+      # icu needs c++20 for include/unicode/localpointer.h
+      ./common-cpp20.patch
+    ];
+    qmakeFlags = qmakeFlags ++ icuQmakeFlags;
+    preConfigure = ''
+      source ${fixIcu}
+
+      # https://github.com/ONLYOFFICE/core/pull/1637
+      # (but not as patch because line endings)
+      substituteInPlace \
+        UnicodeConverter.cpp \
+        --replace-fail "TRUE" "true"
+    '';
+    passthru.tests = buildCoreTests "UnicodeConverter/test" {
+      buildInputs = [
+        unicodeConverter
+        kernel
+      ];
+      qmakeFlags = qmakeFlags ++ icuQmakeFlags;
+      preConfigure = ''
+        source ${fixIcu}
+        echo -e "\ninclude(../../Common/3dParty/icu/icu.pri)" >> test.pro
+      '';
+      checkPhase = ''
+        # Many of the tests do not appear to produce the 'expected' output,
+        # but it's not obvious whether this an error in the behaviour
+        # or in the test expectations:
+        TESTS=$(ls testfiles/*_utf8.txt | grep -v "/0_" | grep -v "/11_" | grep -v "/17_" | grep -v "/18_" | grep -v "/20_" | grep -v "/21_" | grep -v "/22_" | grep -v "/23_" | grep -v "/24_" | grep -v "/25_" | grep -v "/26_" | grep -v "/27_" | grep -v "/29_" | grep -v "/30_" | grep -v "/31_" | grep -v "/33_" | grep -v "/35_" | grep -v "/41_" | grep -v "/42_" | grep -v "/43_" | cut -d "/" -f 2 | cut -d "_" -f 1 | sort | uniq)
+
+        # This test expects the test input exactly here:
+        mkdir -p $out/bin
+        cp $(find ./core_build -name test) $out/bin
+        cp -r testfiles $out
+        $out/bin/test
+
+        for test in $TESTS; do
+          echo "Checking test $test"
+          diff $out/testfiles/''${test}_utf8.txt $out/testfiles/''${test}_test_utf8.txt >/dev/null
+        done
+      '';
+      installPhase = ''
+        # TODO: this produces files in $out/testfiles. It looks like this should
+        # test that the files are identical, which they are not - but it is not
+        # obvious the test is 'wrong' :/
+        #md5sum $out/testfiles/*
+      '';
+    };
+  };
+  kernel = buildCoreComponent "Common" {
+    patches = [
+      ./zlib-cstd.patch
+    ];
+    buildInputs = [
+      unicodeConverter
+    ];
+    qmakeFlags = qmakeFlags ++ icuQmakeFlags;
+  };
+  graphics = buildCoreComponent "DesktopEditor/graphics/pro" {
+    patches = [
+      ./cximage-types.patch
+      ./core-fontengine-custom-fonts-paths.patch
+    ];
+    buildInputs = [
+      unicodeConverter
+      kernel
+      libheif.lib
+      x265
+      libde265
+    ];
+    preConfigure = ''
+      ln -s ${katana-parser-src} $BUILDRT/Common/3dParty/html/katana-parser
+
+      mkdir -p $BUILDRT/Common/3dParty/heif/libheif/libheif
+      ln -s ${libheif.dev}/include $BUILDRT/Common/3dParty/heif/libheif/libheif/api
+      mkdir -p $BUILDRT/Common/3dParty/heif/libheif/build/linux_64/release
+      ln -s ${libheif.lib}/lib $BUILDRT/Common/3dParty/heif/libheif/build/linux_64/release/libheif
+      mkdir -p $BUILDRT/Common/3dParty/heif/x265_git/build/linux_64
+      ln -s ${x265}/lib $BUILDRT/Common/3dParty/heif/x265_git/build/linux_64/release
+      mkdir -p $BUILDRT/Common/3dParty/heif/libde265/build/linux_64/release
+      ln -s ${libde265}/lib $BUILDRT/Common/3dParty/heif/libde265/build/linux_64/release/libde265
+
+      # Common/3dParty/harfbuzz/make.py
+      cat >$BUILDRT/Common/3dParty/harfbuzz/harfbuzz.pri <<EOL
+        INCLUDEPATH += ${harfbuzz.dev}/include/harfbuzz
+        LIBS += -L${harfbuzz}/lib -lharfbuzz
+      EOL
+
+      ln -s ${hyphen-src} $BUILDRT/Common/3dParty/hyphen/hyphen
+    '';
+    passthru.tests = lib.attrsets.genAttrs [ "alphaMask" "graphicsLayers" "TestPICT" ] (
+      test:
+      buildCoreTests "DesktopEditor/graphics/tests/${test}" {
+        preConfigure = ''
+          source ${fixIcu}
+        '';
+        buildInputs = [
+          graphics
+          kernel
+          unicodeConverter
+        ];
+      }
+    );
+  };
+  network = buildCoreComponent "Common/Network" {
+    buildInputs = [
+      kernel
+    ];
+  };
+  docxformatlib = buildCoreComponent "OOXML/Projects/Linux/DocxFormatLib" {
+    patches = [
+      # Interestingly only seems to pop up when debug mode is enabled
+      ./xlsx-missing-import.patch
+    ];
+    buildInputs = [ boost ];
+  };
+  cryptopp = buildCoreComponent "Common/3dParty/cryptopp/project" {
+    buildInputs = [ boost ];
+  };
+  xlsbformatlib = buildCoreComponent "OOXML/Projects/Linux/XlsbFormatLib" {
+    buildInputs = [ boost ];
+  };
+  xlsformatlib = buildCoreComponent "MsBinaryFile/Projects/XlsFormatLib/Linux" {
+    patches = [
+      ./MsBinaryFile-pragma-regions.patch
+    ];
+    buildInputs = [ boost ];
+  };
+  docformatlib = buildCoreComponent "MsBinaryFile/Projects/DocFormatLib/Linux" {
+    buildInputs = [ boost ];
+  };
+  pptformatlib = buildCoreComponent "MsBinaryFile/Projects/PPTFormatLib/Linux" {
+    buildInputs = [ boost ];
+  };
+  rtfformatlib = buildCoreComponent "RtfFile/Projects/Linux" {
+    buildInputs = [ boost ];
+  };
+  txtxmlformatlib = buildCoreComponent "TxtFile/Projects/Linux" {
+    buildInputs = [ boost ];
+  };
+  bindocument = buildCoreComponent "OOXML/Projects/Linux/BinDocument" {
+    buildInputs = [ boost ];
+  };
+  pptxformatlib = buildCoreComponent "OOXML/Projects/Linux/PPTXFormatLib" {
+    buildInputs = [ boost ];
+  };
+  compoundfilelib = buildCoreComponent "Common/cfcpp" { };
+  iworkfile = buildCoreComponent "Apple" {
+    patches = [
+      ./zlib-cstd.patch
+    ];
+    # mdds uses bool_constant which needs a newer c++
+    qmakeFlags = qmakeFlags ++ [ "CONFIG+=c++1z" ];
+    buildInputs = [
+      kernel
+      unicodeConverter
+      boost
+    ];
+    preConfigure = ''
+      ln -s ${glm-src} $BUILDRT/Common/3dParty/apple/glm
+      ln -s ${mdds-src} $BUILDRT/Common/3dParty/apple/mdds
+      ln -s ${libodfgen-src} $BUILDRT/Common/3dParty/apple/libodfgen
+      ln -s ${librevenge-src} $BUILDRT/Common/3dParty/apple/librevenge
+      cp -r ${libetonyek-src} $BUILDRT/Common/3dParty/apple/libetonyek
+      substituteInPlace \
+        $BUILDRT/Common/3dParty/apple/libetonyek/src/lib/IWORKTable.cpp \
+        --replace-fail "is_tree_valid" "valid_tree"
+      chmod u+w $BUILDRT/Common/3dParty/apple/libetonyek/src/lib
+      cp $BUILDRT/Common/3dParty/apple/headers/* $BUILDRT/Common/3dParty/apple/libetonyek/src/lib
+    '';
+    doCheck = true;
+    passthru.tests = buildCoreTests "Apple/test" {
+      buildInputs = [
+        unicodeConverter
+        kernel
+        iworkfile
+      ];
+      qmakeFlags = qmakeFlags ++ icuQmakeFlags;
+      preConfigure = ''
+        source ${fixIcu}
+      '';
+    };
+  };
+  vbaformatlib = buildCoreComponent "MsBinaryFile/Projects/VbaFormatLib/Linux" {
+    buildInputs = [ boost ];
+  };
+  odfformatlib = buildCoreComponent "OdfFile/Projects/Linux" {
+    buildInputs = [ boost ];
+  };
+  hwpfile = buildCoreComponent "HwpFile" {
+    buildInputs = [
+      cryptopp
+      kernel
+      unicodeConverter
+      graphics
+    ];
+  };
+  ofdfile = buildCoreComponent "OFDFile" {
+    buildInputs = [
+      boost
+      unicodeConverter
+      graphics
+      kernel
+      pdffile
+    ];
+    passthru.tests = buildCoreTests "OFDFile/test" {
+      buildInputs = [
+        unicodeConverter
+        ofdfile
+        graphics
+        kernel
+      ];
+      patches = [ ./ofdfile-test.patch ];
+      qmakeFlags = qmakeFlags ++ icuQmakeFlags;
+      preConfigure = ''
+        source ${fixIcu}
+      '';
+    };
+  };
+  pdffile = buildCoreComponent "PdfFile" {
+    buildInputs = [
+      graphics
+      kernel
+      unicodeConverter
+      cryptopp
+      network
+    ];
+    patches = [
+      ./pdffile-limits-include.patch
+    ];
+  };
+  djvufile = buildCoreComponent "DjVuFile" {
+    buildInputs = [
+      unicodeConverter
+      kernel
+      graphics
+      pdffile
+    ];
+  };
+  textcommandrenderer = buildCoreComponent "DocxRenderer/test/TextCommandRenderer" {
+    buildInputs = [
+      unicodeConverter
+      kernel
+      graphics
+    ];
+  };
+  docxrenderer = buildCoreComponent "DocxRenderer" {
+    buildInputs = [
+      unicodeConverter
+      kernel
+      graphics
+    ];
+    passthru.tests = buildCoreTests "DocxRenderer/test" {
+      buildInputs = [
+        unicodeConverter
+        kernel
+        network
+        graphics
+        pdffile
+        djvufile
+        xpsfile
+        docxrenderer
+        textcommandrenderer
+      ];
+      preConfigure = ''
+        # (not as patch because of line endings)
+        sed -i '47 a #include <limits>' $BUILDRT/Common/OfficeFileFormatChecker2.cpp
+
+        source ${fixIcu}
+      '';
+    };
+  };
+  xpsfile = buildCoreComponent "XpsFile" {
+    buildInputs = [
+      unicodeConverter
+      graphics
+      kernel
+      pdffile
+    ];
+  };
+  doctrenderer = buildCoreComponent "DesktopEditor/doctrenderer" {
+    buildInputs = [
+      graphics
+      boost
+      kernel
+      unicodeConverter
+      network
+      pdffile
+      djvufile
+      xpsfile
+      docxrenderer
+    ];
+    patches = [
+      # https://github.com/ONLYOFFICE/core/pull/1631
+      ./doctrenderer-format-security.patch
+      ./doctrenderer-v8-iterator.patch
+      ./fontengine-format-security.patch
+      ./v8_updates.patch
+      ./common-v8-no-compress-pointers.patch
+      # we can enable snapshots again once we
+      # compile sdkjs from source as well
+      ./common-v8-no-snapshots.patch
+      # needed for c++ 20 for nodejs_23
+      ./common-pole-c20.patch
+    ];
+    qmakeFlags =
+      qmakeFlags
+      ++ icuQmakeFlags
+      ++ [
+        # c++1z for nodejs-slim_22.libv8 (20 seems to produce errors around 'is_void_v' there)
+        # c++ 20 for nodejs_23.libv8
+        "CONFIG+=c++2a"
+        # v8_base.h will set nMaxVirtualMemory to 4000000000/5000000000
+        # which is not page-aligned, so disable memory limitation for now
+        "QMAKE_CXXFLAGS+=-DV8_VERSION_121_PLUS"
+        "QMAKE_CXXFLAGS+=-DDISABLE_MEMORY_LIMITATION"
+        "QMAKE_LFLAGS+=-licui18n"
+      ];
+    preConfigure = ''
+      cd $BUILDRT
+
+      substituteInPlace \
+        DesktopEditor/doctrenderer/nativecontrol.h \
+        --replace-fail "fprintf(f, strVal.c_str());" "fprintf(f, \"%s\", strVal.c_str());" \
+        --replace-fail "fprintf(_file, sParam.c_str());" "fprintf(_file, \"%s\", sParam.c_str());"
+
+      # (not as patch because of line endings)
+      sed -i '47 a #include <limits>' Common/OfficeFileFormatChecker2.cpp
+
+      echo "== openssl =="
+      mkdir -p Common/3dParty/openssl/build/linux_64/lib
+      echo "Including openssl from ${openssl'.dev}"
+      ln -s ${openssl'.dev}/include Common/3dParty/openssl/build/linux_64/include
+      for i in ${openssl'.out}/lib/*; do
+        ln -s $i Common/3dParty/openssl/build/linux_64/lib/$(basename $i)
+      done
+
+      echo "== v8 =="
+      mkdir -p Common/3dParty/v8_89/v8/out.gn/linux_64
+      # using nodejs_22 here is a workaround for https://github.com/NixOS/nixpkgs/issues/477805
+      ln -s ${nodejs-slim_22.libv8}/lib Common/3dParty/v8_89/v8/out.gn/linux_64/obj
+      tar xf ${nodejs-slim_22.libv8.src} --one-top-level=/tmp/xxxxx
+      for i in /tmp/xxxxx/*/deps/v8/*; do
+        cp -r $i Common/3dParty/v8_89/v8/
+      done
+
+      cd $BUILDRT/DesktopEditor/doctrenderer
+    '';
+    passthru.tests = lib.attrsets.genAttrs [ "embed/external" "embed/internal" "js_internal" "json" ] (
+      test:
+      buildCoreTests "DesktopEditor/doctrenderer/test/${test}" {
+        patches = [ ./doctrenderer-v8-test.patch ];
+        buildInputs = [ doctrenderer ];
+        preConfigure = ''
+          ln -s ${googletest-src} $BUILDRT/Common/3dParty/googletest/googletest
+        '';
+      }
+    );
+  };
+  htmlfile2 = buildCoreComponent "HtmlFile2" {
+    buildInputs = [
+      boost
+      kernel
+      network
+      graphics
+      unicodeConverter
+    ];
+    preConfigure = ''
+      ln -s ${katana-parser-src} $BUILDRT/Common/3dParty/html/katana-parser
+      ln -s ${gumbo-parser-src} $BUILDRT/Common/3dParty/html/gumbo-parser
+      ln -s ${md4c-src} $BUILDRT/Common/3dParty/md/md4c
+    '';
+  };
+  epubfile = buildCoreComponent "EpubFile" {
+    buildInputs = [
+      kernel
+      graphics
+      htmlfile2
+    ];
+  };
+  fb2file = buildCoreComponent "Fb2File" {
+    buildInputs = [
+      unicodeConverter
+      kernel
+      graphics
+      boost
+    ];
+    qmakeFlags = qmakeFlags ++ [
+      "QMAKE_LFLAGS+=-Wl,--no-undefined"
+    ];
+    preConfigure = ''
+      ln -s ${gumbo-parser-src} $BUILDRT/Common/3dParty/html/gumbo-parser
+    '';
+    passthru.tests.run = buildCoreTests "Fb2File/test" {
+      buildInputs = [
+        fb2file
+        kernel
+      ];
+      preConfigure = ''
+        source ${fixIcu}
+      '';
+      checkPhase = ''
+        for i in ../examples/*.fb2; do
+          cp $i build/linux_64/res.fb2
+          ./build/linux_64/test
+        done
+      '';
+    };
+  };
+  allfontsgen = buildCoreComponent "DesktopEditor/AllFontsGen" {
+    buildInputs = [
+      unicodeConverter
+      kernel
+      graphics
+      libheif.lib
+    ];
+    qmakeFlags = qmakeFlags ++ icuQmakeFlags;
+    preConfigure = ''
+      source ${fixIcu}
+    '';
+    dontStrip = true;
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      find $BUILDRT/build -type f -exec cp {} $out/bin \;
+
+      runHook postInstall
+    '';
+  };
+  allthemesgen = buildCoreComponent "DesktopEditor/allthemesgen" {
+    buildInputs = [
+      unicodeConverter
+      kernel
+      graphics
+      network
+      doctrenderer
+      docxrenderer
+      pdffile
+      xpsfile
+      djvufile
+    ];
+    qmakeFlags = qmakeFlags ++ icuQmakeFlags;
+    preConfigure = ''
+      source ${fixIcu}
+    '';
+    dontStrip = true;
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      find $BUILDRT/build -type f -exec cp {} $out/bin \;
+
+      runHook postInstall
+    '';
+  };
+  core-fonts = fetchFromGitHub {
+    owner = "ONLYOFFICE";
+    repo = "core-fonts";
+    rev = "7030c6681fb5bbed560675cb42422f91df15d5c9";
+    hash = "sha256-yNUDyIJ09Ejbyt/kMrOpDbT15QTDOe7GTQChRU5+QY4=";
+  };
+  allfonts = runCommand "allfonts" { } ''
+    mkdir -p $out/web
+    mkdir -p $out/converter
+    mkdir -p $out/images
+    mkdir -p $out/fonts
+    ${allfontsgen}/bin/allfontsgen \
+      --input=${core-fonts} \
+      --allfonts-web=$out/web/AllFonts.js \
+      --allfonts=$out/converter/AllFonts.js \
+      --images=$out/images \
+      --selection=$out/converter/font_selection.bin \
+      --output-web=$out/fonts
+  '';
+in
+buildCoreComponent "X2tConverter/build/Qt" {
+  pname = "x2t";
+  inherit version;
+
+  buildInputs = [
+    unicodeConverter
+    kernel
+    graphics
+    network
+    boost
+    docformatlib
+    pptformatlib
+    rtfformatlib
+    txtxmlformatlib
+    bindocument
+    pptxformatlib
+    docxformatlib
+    xlsbformatlib
+    xlsformatlib
+    compoundfilelib
+    cryptopp
+    fb2file
+    pdffile
+    htmlfile2
+    epubfile
+    xpsfile
+    djvufile
+    doctrenderer
+    docxrenderer
+    iworkfile
+    hwpfile
+    ofdfile
+    vbaformatlib
+    odfformatlib
+  ];
+  qmakeFlags = qmakeFlags ++ icuQmakeFlags ++ [ "X2tConverter.pro" ];
+  preConfigure = ''
+    source ${fixIcu}
+
+    # (not as patch because of line endings)
+    sed -i '47 a #include <limits>' $BUILDRT/Common/OfficeFileFormatChecker2.cpp
+
+    substituteInPlace \
+      $BUILDRT/Test/Applications/TestDownloader/mainwindow.h \
+      --replace-fail "../core" ""
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    find $BUILDRT/build -type f -exec cp {} $out/bin \;
+
+    cat >$out/bin/DoctRenderer.config <<EOF
+      <Settings>
+        <file>${sdkjs}/common/Native/native.js</file>
+        <file>${sdkjs}/common/Native/jquery_native.js</file>
+        <allfonts>${allfonts}/converter/AllFonts.js</allfonts>
+        <file>${web-apps}/vendor/xregexp/xregexp-all-min.js</file>
+        <sdkjs>${sdkjs}</sdkjs>
+        <dictionaries>${dictionaries}</dictionaries>
+      </Settings>
+    EOF
+
+    runHook postInstall
+  '';
+  passthru.tests = {
+    unicodeConverter = unicodeConverter.tests;
+    fb2file = fb2file.tests;
+    graphics = graphics.tests;
+    iworkfile = iworkfile.tests;
+    docxrenderer = docxrenderer.tests;
+    doctrenderer = doctrenderer.tests;
+    ofdfile = ofdfile.tests;
+    starmath = starmath.tests;
+    ooxmlsignature = ooxmlsignature.tests;
+    x2t = runCommand "x2t-test" { } ''
+      (${onlyoffice-documentserver.x2t}/bin/x2t || true) | grep "OOX/binary file converter." && mkdir -p $out
+    '';
+    nixos-module = nixosTests.onlyoffice;
+  };
+  passthru.components = {
+    inherit
+      allfontsgen
+      allthemesgen
+      allfonts
+      core-fonts
+      unicodeConverter
+      kernel
+      graphics
+      network
+      docxformatlib
+      cryptopp
+      xlsbformatlib
+      xlsformatlib
+      doctrenderer
+      htmlfile2
+      epubfile
+      fb2file
+      iworkfile
+      web-apps
+      web-apps-mobile
+      cross-env
+      sdkjs
+      dictionaries
+      ;
+  };
+  meta = {
+    description = "Convert files from one format to another";
+    homepage = "https://github.com/ONLYOFFICE/core/tree/master/X2tConverter";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ raboof ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/xlsx-missing-import.patch b/pkgs/by-name/on/onlyoffice-documentserver/xlsx-missing-import.patch
new file mode 100644
index 000000000000..d071b01a5ac7
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/xlsx-missing-import.patch
@@ -0,0 +1,12 @@
+diff --git a/OOXML/XlsxFormat/Worksheets/SheetData.cpp b/OOXML/XlsxFormat/Worksheets/SheetData.cpp
+index b808b46cb7..c90eb4e254 100644
+--- a/OOXML/XlsxFormat/Worksheets/SheetData.cpp
++++ b/OOXML/XlsxFormat/Worksheets/SheetData.cpp
+@@ -71,6 +71,7 @@
+ #include <boost/regex.hpp>
+ #include <boost/date_time/gregorian/gregorian.hpp>
+ #include <boost/date_time/posix_time/posix_time.hpp>
++#include <cfloat>
+ 
+ #ifndef MININT32
+ #define MAXUINT32   ((uint32_t)~((uint32_t)0))
diff --git a/pkgs/by-name/on/onlyoffice-documentserver/zlib-cstd.patch b/pkgs/by-name/on/onlyoffice-documentserver/zlib-cstd.patch
new file mode 100644
index 000000000000..fdc788159a58
--- /dev/null
+++ b/pkgs/by-name/on/onlyoffice-documentserver/zlib-cstd.patch
@@ -0,0 +1,23 @@
+diff --git a/OfficeUtils/OfficeUtils.pri b/OfficeUtils/OfficeUtils.pri
+index b4e1f497a8..6d99014ddd 100644
+--- a/OfficeUtils/OfficeUtils.pri
++++ b/OfficeUtils/OfficeUtils.pri
+@@ -1,5 +1,6 @@
+ core_linux {
+     QMAKE_CXXFLAGS += -Wall -Wno-ignored-qualifiers
++    QMAKE_CFLAGS += -DSTDC
+ }
+ core_mac {
+     QMAKE_CXXFLAGS += -Wall -Wno-ignored-qualifiers
+diff --git a/OfficeUtils/src/zlib-1.2.11/gzguts.h b/OfficeUtils/src/zlib-1.2.11/gzguts.h
+index 990a4d2514..aefbbd8879 100644
+--- a/OfficeUtils/src/zlib-1.2.11/gzguts.h
++++ b/OfficeUtils/src/zlib-1.2.11/gzguts.h
+@@ -24,6 +24,7 @@
+ #  include <string.h>
+ #  include <stdlib.h>
+ #  include <limits.h>
++#  include <unistd.h>
+ #endif
+ 
+ #ifndef _POSIX_SOURCE
diff --git a/pkgs/by-name/x2/x2t/MsBinaryFile-pragma-regions.patch b/pkgs/by-name/x2/x2t/MsBinaryFile-pragma-regions.patch
deleted file mode 100644
index d167c51e3a3d..000000000000
--- a/pkgs/by-name/x2/x2t/MsBinaryFile-pragma-regions.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-diff --git a/MsBinaryFile/XlsFile/Format/Logic/Biff_structures/StringPtgParser.cpp b/MsBinaryFile/XlsFile/Format/Logic/Biff_structures/StringPtgParser.cpp
-index 08f56fb64e..dfbc4e4e15 100644
---- a/MsBinaryFile/XlsFile/Format/Logic/Biff_structures/StringPtgParser.cpp
-+++ b/MsBinaryFile/XlsFile/Format/Logic/Biff_structures/StringPtgParser.cpp
-@@ -73,7 +73,6 @@ const bool StringPtgParser::parseToPtgs(const std::wstring& assembled_formula, R
- 
-     for(std::wstring::const_iterator it = assembled_formula.begin(), itEnd = assembled_formula.end(); it != itEnd;)
-     {
--        #pragma region Operators
-         if(SyntaxPtg::is_operators(it, itEnd) || SyntaxPtg::is_PtgIsect(it, itEnd))
-         {
-             OperatorPtgPtr found_operator;
-@@ -182,8 +181,6 @@ const bool StringPtgParser::parseToPtgs(const std::wstring& assembled_formula, R
-             ptg_stack.push(found_operator);
-             last_ptg = found_operator;
-         }
--        #pragma endregion
--        #pragma region Parenthesis
-         else if(SyntaxPtg::extract_LeftParenthesis(it, itEnd))
-         {
-             PtgFuncPtr func;
-@@ -246,8 +243,6 @@ const bool StringPtgParser::parseToPtgs(const std::wstring& assembled_formula, R
-             rgce.addPtg(last_ptg);
-             operand_expected = false;
-         }
--        #pragma endregion
--        #pragma region Comma and PtgUnion
-         else if(SyntaxPtg::extract_comma(it, itEnd))
-         {
-             PtgParenPtr left_p;
-@@ -271,8 +266,6 @@ const bool StringPtgParser::parseToPtgs(const std::wstring& assembled_formula, R
-             last_ptg = left_p; // PtgParen. Mostly to differ unary and binary minuses and pluses
-             operand_expected = true;
-         }
--        #pragma endregion
--        #pragma region Operands
-         else
-         {
-             OperandPtgPtr found_operand;
-@@ -401,7 +394,6 @@ const bool StringPtgParser::parseToPtgs(const std::wstring& assembled_formula, R
-             last_ptg = found_operand;
-             operand_expected = false;
-         }
--        #pragma endregion
-     }
- 
-     while(ptg_stack.size())
diff --git a/pkgs/by-name/x2/x2t/common-cpp20.patch b/pkgs/by-name/x2/x2t/common-cpp20.patch
deleted file mode 100644
index 292b114ade78..000000000000
--- a/pkgs/by-name/x2/x2t/common-cpp20.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Common/base.pri b/Common/base.pri
-index e8dc81b132..a1049b8af1 100644
---- a/Common/base.pri
-+++ b/Common/base.pri
-@@ -414,7 +414,7 @@ core_windows:CONFIG += no_batch
- message($$CORE_BUILDS_PLATFORM_PREFIX/$$CORE_BUILDS_CONFIGURATION_PREFIX)
- 
- # COMPILER
--CONFIG += c++11
-+CONFIG += c++20
- 
- !core_windows {
- 	QMAKE_CXXFLAGS += -Wno-register
diff --git a/pkgs/by-name/x2/x2t/common-pole-c20.patch b/pkgs/by-name/x2/x2t/common-pole-c20.patch
deleted file mode 100644
index 6e1f7c3f89fa..000000000000
--- a/pkgs/by-name/x2/x2t/common-pole-c20.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/Common/3dParty/pole/pole.cpp b/Common/3dParty/pole/pole.cpp
-index fbbd2a4b3d..d229e9cf31 100644
---- a/Common/3dParty/pole/pole.cpp
-+++ b/Common/3dParty/pole/pole.cpp
-@@ -1283,19 +1283,19 @@ void DirTree::debug()
-     DirEntry* e = entry( i );
-     if( !e ) continue;
-     std::cout << i << ": ";
--	if( !e->valid ) std::cout << L"INVALID ";
-+	if( !e->valid ) std::wcout << L"INVALID ";
-     std::wcout << e->name << L" ";
--    if( e->dir ) std::cout << L"(Dir) ";
--    else std::cout << L"(File) ";
--    std::cout << e->size << L" ";
--	std::cout << L"s:" << e->start << L" ";
--    std::cout << L"(";
--    if( e->child == End ) std::cout << L"-"; else std::cout << e->child;
-+    if( e->dir ) std::wcout << L"(Dir) ";
-+    else std::wcout << L"(File) ";
-+    std::wcout << e->size << L" ";
-+	std::wcout << L"s:" << e->start << L" ";
-+    std::wcout << L"(";
-+    if( e->child == End ) std::wcout << L"-"; else std::cout << e->child;
-     std::cout << " ";
--    if( e->prev == End ) std::cout << L"-"; else std::cout << e->prev;
--    std::cout << L":";
--    if( e->next == End ) std::cout << L"-"; else std::cout << e->next;
--    std::cout << L")";    
-+    if( e->prev == End ) std::wcout << L"-"; else std::cout << e->prev;
-+    std::wcout << L":";
-+    if( e->next == End ) std::wcout << L"-"; else std::cout << e->next;
-+    std::wcout << L")";    
-     std::cout << std::endl;
-   }
- }
diff --git a/pkgs/by-name/x2/x2t/common-v8-no-compress-pointers.patch b/pkgs/by-name/x2/x2t/common-v8-no-compress-pointers.patch
deleted file mode 100644
index a26913a80cf2..000000000000
--- a/pkgs/by-name/x2/x2t/common-v8-no-compress-pointers.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/Common/3dParty/v8/v8.pri b/Common/3dParty/v8/v8.pri
-index 11c7c72d1b..b945146161 100644
---- a/Common/3dParty/v8/v8.pri
-+++ b/Common/3dParty/v8/v8.pri
-@@ -15,7 +15,8 @@ v8_version_89 {
-         isEqual(CORE_BUILDS_PLATFORM_PREFIX, android_x86):CONFIG += build_platform_32
-     }
- 
--    !build_platform_32:DEFINES += V8_COMPRESS_POINTERS
-+    # seems v8 from nodejs is built without compressed pointers
-+    #!build_platform_32:DEFINES += V8_COMPRESS_POINTERS
- 
-     CORE_V8_PATH_OVERRIDE = $$PWD/../v8_89
- }
-@@ -57,7 +58,7 @@ core_windows {
- 
- core_linux {
-     use_v8_monolith {
--        LIBS += -L$$CORE_V8_PATH_LIBS -lv8_monolith
-+        LIBS += -L$$CORE_V8_PATH_LIBS -lv8
-     } else {
-         SNAPSHOT_LIB=v8_snapshot
-         !exists($$CORE_V8_PATH_LIBS/libv8_snapshot.a) {
diff --git a/pkgs/by-name/x2/x2t/common-v8-no-snapshots.patch b/pkgs/by-name/x2/x2t/common-v8-no-snapshots.patch
deleted file mode 100644
index 8670cd15dbaa..000000000000
--- a/pkgs/by-name/x2/x2t/common-v8-no-snapshots.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/Common/3dParty/v8/v8.pri b/Common/3dParty/v8/v8.pri
-index 11c7c72d1b..d4a55daa2f 100644
---- a/Common/3dParty/v8/v8.pri
-+++ b/Common/3dParty/v8/v8.pri
-@@ -5,7 +5,6 @@ v8_version_89 {
-     CONFIG += c++14
-     CONFIG += use_v8_monolith
-     DEFINES += V8_VERSION_89_PLUS
--	DEFINES += V8_SUPPORT_SNAPSHOTS
- 
-     core_win_32:CONFIG += build_platform_32
-     core_linux_32:CONFIG += build_platform_32
diff --git a/pkgs/by-name/x2/x2t/core-fontengine-custom-fonts-paths.patch b/pkgs/by-name/x2/x2t/core-fontengine-custom-fonts-paths.patch
deleted file mode 100644
index e043e77eb8c0..000000000000
--- a/pkgs/by-name/x2/x2t/core-fontengine-custom-fonts-paths.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/DesktopEditor/fontengine/ApplicationFonts.cpp b/DesktopEditor/fontengine/ApplicationFonts.cpp
-index ed1a01fb1b..ee071f9ebe 100644
---- a/DesktopEditor/fontengine/ApplicationFonts.cpp
-+++ b/DesktopEditor/fontengine/ApplicationFonts.cpp
-@@ -29,6 +29,7 @@
-  * terms at http://creativecommons.org/licenses/by-sa/4.0/legalcode
-  *
-  */
-+#include <sstream>
- #include "ApplicationFonts.h"
- #include "../common/File.h"
- #include "../common/Directory.h"
-@@ -1845,6 +1846,14 @@ std::vector<std::wstring> CApplicationFonts::GetSetupFontFiles(const bool& bIsUs
- 	std::wstring custom_fonts_path = NSSystemUtils::GetEnvVariable(L"CUSTOM_FONTS_PATH");
- 	if (!custom_fonts_path.empty())
- 		NSDirectory::GetFiles2(custom_fonts_path, _array, true);
-+
-+	std::wstring custom_fonts_paths = NSSystemUtils::GetEnvVariable(L"CUSTOM_FONTS_PATHS");
-+	if (!custom_fonts_paths.empty()) {
-+		std::wistringstream stream(custom_fonts_paths);
-+		while (std::getline(stream, custom_fonts_path, L':')) {
-+			NSDirectory::GetFiles2(custom_fonts_path, _array, true);
-+		}
-+	}
- #endif
- 
- 	return _array;
diff --git a/pkgs/by-name/x2/x2t/cximage-types.patch b/pkgs/by-name/x2/x2t/cximage-types.patch
deleted file mode 100644
index 59da6dbed373..000000000000
--- a/pkgs/by-name/x2/x2t/cximage-types.patch
+++ /dev/null
@@ -1,76 +0,0 @@
-diff --git a/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.c b/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.c
-index 00d406d948..afe7283373 100644
---- a/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.c
-+++ b/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.c
-@@ -83,6 +83,7 @@
- #include "jasper/jas_malloc.h"
- #include "jasper/jas_math.h"
- 
-+#include "jpc_fix.h"
- #include "jpc_qmfb.h"
- #include "jpc_tsfb.h"
- #include "jpc_math.h"
-@@ -96,7 +97,7 @@
- 
- int jpc_ft_analyze(jpc_fix_t *a, int xstart, int ystart, int width, int height,
-   int stride);
--int jpc_ft_synthesize(int *a, int xstart, int ystart, int width, int height,
-+int jpc_ft_synthesize(jpc_fix_t *a, int xstart, int ystart, int width, int height,
-   int stride);
- 
- int jpc_ns_analyze(jpc_fix_t *a, int xstart, int ystart, int width, int height,
-@@ -1592,7 +1593,7 @@ int jpc_ft_analyze(jpc_fix_t *a, int xstart, int ystart, int width, int height,
- 
- }
- 
--int jpc_ft_synthesize(int *a, int xstart, int ystart, int width, int height,
-+int jpc_ft_synthesize(jpc_fix_t *a, int xstart, int ystart, int width, int height,
-   int stride)
- {
- 	int numrows = height;
-diff --git a/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.h b/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.h
-index 4f43440bca..eb431d4213 100644
---- a/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.h
-+++ b/DesktopEditor/cximage/jasper/jpc/jpc_qmfb.h
-@@ -76,6 +76,8 @@
- 
- #include "jasper/jas_seq.h"
- 
-+#include "jpc_fix.h"
-+
- /******************************************************************************\
- * Constants.
- \******************************************************************************/
-@@ -101,8 +103,8 @@ any particular platform.  Hopefully, it is not too unreasonable, however. */
- #endif
- 
- typedef struct {
--	int (*analyze)(int *, int, int, int, int, int);
--	int (*synthesize)(int *, int, int, int, int, int);
-+	int (*analyze)(jpc_fix_t *, int, int, int, int, int);
-+	int (*synthesize)(jpc_fix_t *, int, int, int, int, int);
- 	double *lpenergywts;
- 	double *hpenergywts;
- } jpc_qmfb2d_t;
-diff --git a/DesktopEditor/cximage/jasper/jpc/jpc_tsfb.c b/DesktopEditor/cximage/jasper/jpc/jpc_tsfb.c
-index 2a4eaee670..f5ac889c21 100644
---- a/DesktopEditor/cximage/jasper/jpc/jpc_tsfb.c
-+++ b/DesktopEditor/cximage/jasper/jpc/jpc_tsfb.c
-@@ -119,7 +119,7 @@ void jpc_tsfb_destroy(jpc_tsfb_t *tsfb)
- 	free(tsfb);
- }
- 
--int jpc_tsfb_analyze2(jpc_tsfb_t *tsfb, int *a, int xstart, int ystart,
-+int jpc_tsfb_analyze2(jpc_tsfb_t *tsfb, jpc_fix_t *a, int xstart, int ystart,
-   int width, int height, int stride, int numlvls)
- {
- 	if (width > 0 && height > 0) {
-@@ -150,7 +150,7 @@ int jpc_tsfb_analyze(jpc_tsfb_t *tsfb, jas_seq2d_t *a)
- #endif
- }
- 
--int jpc_tsfb_synthesize2(jpc_tsfb_t *tsfb, int *a, int xstart, int ystart,
-+int jpc_tsfb_synthesize2(jpc_tsfb_t *tsfb, jpc_fix_t *a, int xstart, int ystart,
-   int width, int height, int stride, int numlvls)
- {
- 	if (numlvls > 0) {
diff --git a/pkgs/by-name/x2/x2t/doctrenderer-format-security.patch b/pkgs/by-name/x2/x2t/doctrenderer-format-security.patch
deleted file mode 100644
index d491f0496676..000000000000
--- a/pkgs/by-name/x2/x2t/doctrenderer-format-security.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/DesktopEditor/doctrenderer/docbuilder_p.h b/DesktopEditor/doctrenderer/docbuilder_p.h
-index d955b3fb33..64ece3555a 100644
---- a/DesktopEditor/doctrenderer/docbuilder_p.h
-+++ b/DesktopEditor/doctrenderer/docbuilder_p.h
-@@ -1400,7 +1400,7 @@ namespace NSDoctRenderer
- 			FILE* pFile = oFile.OpenFileNative(sFile, append ? L"a+" : L"a");
- 			if (pFile)
- 			{
--				fprintf(pFile, sValueA.c_str());
-+				fprintf(pFile, "%s", sValueA.c_str());
- 				fclose(pFile);
- 			}
- 		}
-diff --git a/DesktopEditor/doctrenderer/js_internal/js_logger.cpp b/DesktopEditor/doctrenderer/js_internal/js_logger.cpp
-index b59ce98b0d..795dcb9ec0 100644
---- a/DesktopEditor/doctrenderer/js_internal/js_logger.cpp
-+++ b/DesktopEditor/doctrenderer/js_internal/js_logger.cpp
-@@ -21,7 +21,7 @@ namespace NSJSBase
- 
- 		if (g_logger_file.length() == 1)
- 		{
--			printf(details);
-+			printf("%s", details);
- 			printf(": %d\n", (int)(dwCur - g_logger_time));
- 		}
- 		else
diff --git a/pkgs/by-name/x2/x2t/doctrenderer-v8-iterator.patch b/pkgs/by-name/x2/x2t/doctrenderer-v8-iterator.patch
deleted file mode 100644
index 25c08ad87f0c..000000000000
--- a/pkgs/by-name/x2/x2t/doctrenderer-v8-iterator.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/DesktopEditor/doctrenderer/js_internal/v8/v8_base.cpp b/DesktopEditor/doctrenderer/js_internal/v8/v8_base.cpp
-index bacd5dedac..4749d8fecb 100644
---- a/DesktopEditor/doctrenderer/js_internal/v8/v8_base.cpp
-+++ b/DesktopEditor/doctrenderer/js_internal/v8/v8_base.cpp
-@@ -259,10 +259,7 @@ namespace NSJSBase
- 		m_internal->m_contextPersistent.Reset();
- 		// destroy native object in the weak handles before isolate disposal
- 		v8::Isolate* isolate = m_internal->m_isolate;
--		{
--			v8::Isolate::Scope scope(isolate);
--			isolate->VisitHandlesWithClassIds(WeakHandleVisitor::getInstance());
--		}
-+		std::cerr << "Could not release memory. This is a nix-specific leak, but should be fine as long as it doesn't happen too frequently" << std::endl;
- 		isolate->Dispose();
- 		m_internal->m_isolate = NULL;
- 	}
diff --git a/pkgs/by-name/x2/x2t/doctrenderer-v8-test.patch b/pkgs/by-name/x2/x2t/doctrenderer-v8-test.patch
deleted file mode 100644
index 3a0e17fac99a..000000000000
--- a/pkgs/by-name/x2/x2t/doctrenderer-v8-test.patch
+++ /dev/null
@@ -1,76 +0,0 @@
-diff --git a/DesktopEditor/doctrenderer/test/json/main.cpp b/DesktopEditor/doctrenderer/test/json/main.cpp
-index e5c6a0e52d..9b127a9c44 100644
---- a/DesktopEditor/doctrenderer/test/json/main.cpp
-+++ b/DesktopEditor/doctrenderer/test/json/main.cpp
-@@ -472,26 +472,26 @@ TEST_F(CJSONTest, image_externalize)
- 	int width = 1080;
- 	int height = 480;
- 	BYTE* bits = CValue::AllocImageBits(width, height);
--	CValue img = CValue::CreateImage(bits, width, height, ifBGRA);
-+	CValue img = CValue::CreateImage(bits, width, height, ImageFormat::ifBGRA);
- 
- 	EXPECT_TRUE(img.IsImage());
- 	EXPECT_EQ(img.GetImageBits(), bits);
- 	EXPECT_EQ(img.GetImageWidth(), width);
- 	EXPECT_EQ(img.GetImageHeight(), height);
--	EXPECT_EQ(img.GetImageFormat(), ifBGRA);
-+	EXPECT_EQ(img.GetImageFormat(), ImageFormat::ifBGRA);
- 
- 	CValue::FreeImageBits(bits);
- 
- 	width = 50;
- 	height = 100;
- 	bits = CValue::AllocImageBits(width, height);
--	img = CValue::CreateImage(bits, width, height, ifRGBA);
-+	img = CValue::CreateImage(bits, width, height, ImageFormat::ifRGBA);
- 
- 	EXPECT_TRUE(img.IsImage());
- 	EXPECT_EQ(img.GetImageBits(), bits);
- 	EXPECT_EQ(img.GetImageWidth(), width);
- 	EXPECT_EQ(img.GetImageHeight(), height);
--	EXPECT_EQ(img.GetImageFormat(), ifRGBA);
-+	EXPECT_EQ(img.GetImageFormat(), ImageFormat::ifRGBA);
- 
- 	CValue::FreeImageBits(bits);
- }
-@@ -501,25 +501,25 @@ TEST_F(CJSONTest, image_not_externalize)
- 	int width = 320;
- 	int height = 480;
- 	BYTE* bits = CValue::AllocImageBits(width, height);
--	CValue img = CValue::CreateImage(bits, width, height, ifARGB, false);
-+	CValue img = CValue::CreateImage(bits, width, height, ImageFormat::ifARGB, false);
- 
- 	EXPECT_TRUE(img.IsImage());
- 	EXPECT_EQ(img.GetImageBits(), bits);
- 	EXPECT_EQ(img.GetImageWidth(), width);
- 	EXPECT_EQ(img.GetImageHeight(), height);
--	EXPECT_EQ(img.GetImageFormat(), ifARGB);
-+	EXPECT_EQ(img.GetImageFormat(), ImageFormat::ifARGB);
- }
- 
- TEST_F(CJSONTest, image_wrong_size)
- {
- 	BYTE* bits = CValue::AllocImageBits(100, 100);
--	CValue img = CValue::CreateImage(bits, 0, 100, ifARGB, false);
-+	CValue img = CValue::CreateImage(bits, 0, 100, ImageFormat::ifARGB, false);
- 	EXPECT_TRUE(img.IsUndefined());
--	img = CValue::CreateImage(bits, -1, 100, ifARGB, false);
-+	img = CValue::CreateImage(bits, -1, 100, ImageFormat::ifARGB, false);
- 	EXPECT_TRUE(img.IsUndefined());
--	img = CValue::CreateImage(bits, 0, 0, ifARGB, false);
-+	img = CValue::CreateImage(bits, 0, 0, ImageFormat::ifARGB, false);
- 	EXPECT_TRUE(img.IsUndefined());
--	img = CValue::CreateImage(bits, -100, -100, ifARGB, false);
-+	img = CValue::CreateImage(bits, -100, -100, ImageFormat::ifARGB, false);
- 	EXPECT_TRUE(img.IsUndefined());
- }
- 
-@@ -593,7 +593,7 @@ TEST_F(CJSONTest, wrong_usage)
- 	EXPECT_EQ(val.GetCount(), 0);
- 	EXPECT_EQ(val.GetData(), nullptr);
- 	EXPECT_EQ(val.GetImageBits(), nullptr);
--	EXPECT_EQ(val.GetImageFormat(), ifInvalid);
-+	EXPECT_EQ(val.GetImageFormat(), ImageFormat::ifInvalid);
- 	EXPECT_EQ(val.GetImageHeight(), 0);
- 	EXPECT_EQ(val.GetImageWidth(), 0);
- #endif
diff --git a/pkgs/by-name/x2/x2t/fontengine-format-security.patch b/pkgs/by-name/x2/x2t/fontengine-format-security.patch
deleted file mode 100644
index 369299745fc6..000000000000
--- a/pkgs/by-name/x2/x2t/fontengine-format-security.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/DesktopEditor/fontengine/MemoryStream.h b/DesktopEditor/fontengine/MemoryStream.h
-index 4abebc1290..9f4a61ee5d 100644
---- a/DesktopEditor/fontengine/MemoryStream.h
-+++ b/DesktopEditor/fontengine/MemoryStream.h
-@@ -59,7 +59,7 @@ static void LOGGING(const std::string& strFile, const std::wstring& strMessage)
- 	NSFile::CUtf8Converter::GetUtf8StringFromUnicode(strMessage.c_str(), (LONG)strMessage.length(), pData, lLen);
- 	pData[lLen] = 0;
- 
--	fprintf(f, (char*)pData);
-+	fprintf(f, "%s", (char*)pData);
- 	fprintf(f, "\n");
- 	fclose(f);
- 
diff --git a/pkgs/by-name/x2/x2t/ofdfile-test.patch b/pkgs/by-name/x2/x2t/ofdfile-test.patch
deleted file mode 100644
index 5d55bdfc0444..000000000000
--- a/pkgs/by-name/x2/x2t/ofdfile-test.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/OFDFile/test/main.cpp b/OFDFile/test/main.cpp
-index 92189f10ff..7aff6df96f 100644
---- a/OFDFile/test/main.cpp
-+++ b/OFDFile/test/main.cpp
-@@ -1,4 +1,4 @@
--#include "../OfdFile.h"
-+#include "../OFDFile.h"
- #include <iostream>
- 
- #include "../../DesktopEditor/common/Directory.h"
diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
deleted file mode 100644
index 2d6595ac45c8..000000000000
--- a/pkgs/by-name/x2/x2t/package.nix
+++ /dev/null
@@ -1,987 +0,0 @@
-{
-  autoconf,
-  automake,
-  boost,
-  buildNpmPackage,
-  closurecompiler,
-  fetchFromGitHub,
-  glibc,
-  harfbuzz,
-  libheif,
-  nixosTests,
-  optipng,
-  x265,
-  libde265,
-  icu,
-  jdk,
-  lib,
-  nodejs_22,
-  nodejs-slim_22,
-  openssl,
-  pkg-config,
-  python3,
-  qt5,
-  runCommand,
-  stdenv,
-  writers,
-  writeScript,
-  x2t,
-  grunt-cli,
-}:
-
-let
-  openssl' = openssl.override {
-    enableMD2 = true;
-    static = true;
-  };
-
-  qmake = qt5.qmake;
-  fixIcu = writeScript "fix-icu.sh" ''
-    substituteInPlace \
-      $BUILDRT/Common/3dParty/icu/icu.pri \
-      --replace-fail "ICU_MAJOR_VER = 74" "ICU_MAJOR_VER = ${lib.versions.major icu.version}"
-
-    mkdir $BUILDRT/Common/3dParty/icu/linux_64
-    ln -s ${icu}/lib $BUILDRT/Common/3dParty/icu/linux_64/build
-  '';
-  icuQmakeFlags = [
-    "QMAKE_LFLAGS+=-Wl,--no-undefined"
-    "QMAKE_LFLAGS+=-licuuc"
-    "QMAKE_LFLAGS+=-licudata"
-    "QMAKE_LFLAGS+=-L${icu}/lib"
-  ];
-  # see core/Common/3dParty/html/fetch.py
-  gumbo-parser-src = fetchFromGitHub {
-    owner = "google";
-    repo = "gumbo-parser";
-    rev = "aa91b27b02c0c80c482e24348a457ed7c3c088e0";
-    hash = "sha256-+607iXJxeWKoCwb490pp3mqRZ1fWzxec0tJOEFeHoCs=";
-  };
-  # see core/Common/3dParty/html/fetch.sh
-  katana-parser-src = fetchFromGitHub {
-    owner = "jasenhuang";
-    repo = "katana-parser";
-    rev = "be6df458d4540eee375c513958dcb862a391cdd1";
-    hash = "sha256-SYJFLtrg8raGyr3zQIEzZDjHDmMmt+K0po3viipZW5c=";
-  };
-  # see build_tools scripts/core_common/modules/googletest.py
-  googletest-src = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    tag = "v1.13.0";
-    hash = "sha256-LVLEn+e7c8013pwiLzJiiIObyrlbBHYaioO/SWbItPQ=";
-  };
-  # 'latest' version
-  # (see build_tools scripts/core_common/modules/hyphen.py)
-  hyphen-src = fetchFromGitHub {
-    owner = "hunspell";
-    repo = "hyphen";
-    rev = "73dd2967c8e1e4f6d7334ee9e539a323d6e66cbd";
-    hash = "sha256-WIHpSkOwHkhMvEKxOlgf6gsPs9T3xkzguD8ONXARf1U=";
-  };
-  # core/Common/3dParty/md/fetch.py
-  md4c-src = fetchFromGitHub {
-    owner = "mity";
-    repo = "md4c";
-    rev = "481fbfbdf72daab2912380d62bb5f2187d438408";
-    hash = "sha256-zhInM3R0CJUqnzh6wRxMwlUdErovplbZQ5IwXe9XzZ4=";
-  };
-  # core/Common/3dParty/apple/fetch.py
-  glm-src = fetchFromGitHub {
-    owner = "g-truc";
-    repo = "glm";
-    rev = "33b4a621a697a305bc3a7610d290677b96beb181";
-    hash = "sha256-wwGI17vlQzL/x1O0ANr5+KgU1ETnATpLw3njpKfjnKQ=";
-  };
-  # core/Common/3dParty/apple/fetch.py
-  mdds-src = fetchFromGitHub {
-    owner = "kohei-us";
-    repo = "mdds";
-    rev = "0783158939c6ce4b0b1b89e345ab983ccb0f0ad0";
-    hash = "sha256-HMGMxMRO6SadisUjZ0ZNBGQqksNDFkEh3yaQGet9rc0=";
-  };
-  # core/Common/3dParty/apple/fetch.py
-  librevenge-src = fetchFromGitHub {
-    owner = "DistroTech";
-    repo = "librevenge";
-    rev = "becd044b519ab83893ad6398e3cbb499a7f0aaf4";
-    hash = "sha256-2YRxuMYzKvvQHiwXH08VX6GRkdXnY7q05SL05Vbn0Vs=";
-  };
-  # core/Common/3dParty/apple/fetch.py
-  libodfgen-src = fetchFromGitHub {
-    owner = "DistroTech";
-    repo = "libodfgen";
-    rev = "8ef8c171ebe3c5daebdce80ee422cf7bb96aa3bc";
-    hash = "sha256-Bv/smZFmZn4PEAcOlXD2Z4k96CK7A7YGDHFDsqZpuiE=";
-  };
-  # core/Common/3dParty/apple/fetch.py
-  libetonyek-src = fetchFromGitHub {
-    owner = "LibreOffice";
-    repo = "libetonyek";
-    rev = "cb396b4a9453a457469b62a740d8fb933c9442c3";
-    hash = "sha256-nFYI7PbcLyquhAWVGkjNLHp+tymv+Pzvfa5DNPeqZiw=";
-  };
-  #qmakeFlags = [ "CONFIG+=debug" ];
-  qmakeFlags = [ ];
-  dontStrip = false;
-
-  # x2t is not 'directly' versioned, so we version it after the version
-  # of documentserver it's pulled into as a submodule
-  version = "9.2.1";
-  core-rev = "a22f0bfb6032e91f218951ef1c0fc29f6d1ceb36";
-  core = fetchFromGitHub {
-    owner = "ONLYOFFICE";
-    repo = "core";
-    # rev that the 'core' submodule in documentserver points at
-    rev = core-rev;
-    hash = "sha256-RSoCRcUGnavcNdZEfmBdtxJbEXhiOvbA8IwSeGBkWcs=";
-  };
-  # mini implementation of https://github.com/kentcdodds/cross-env
-  # because that was not trivial to package and we don't need most
-  # of its functionality anyway
-  cross-env = writers.writePython3Bin "cross-env" { } ''
-    import os
-    import subprocess
-    import sys
-
-    env = os.environ
-    cmd = []
-
-    for k in sys.argv[1:]:
-        if '=' in k:
-            env[k.split('=')[0]] = k.split('=')[1]
-        else:
-            cmd += [k]
-
-    subprocess.run(cmd, env=env)
-  '';
-  # rev that the 'web-apps' submodule in documentserver points at
-  web-apps-rev = "c2074bbff69902490d49fa7fb511801a11c581f4";
-  web-apps-hash = "sha256-i+m8a1b8RaVmyUAC+FiEdSyXmPWse9XaJaaLL7iq73o=";
-  web-apps-mobile = buildNpmPackage (finalAttrs: {
-    name = "web-apps-mobile";
-
-    src = fetchFromGitHub {
-      owner = "ONLYOFFICE";
-      repo = "web-apps";
-      rev = web-apps-rev;
-      hash = web-apps-hash;
-    };
-
-    patches = [
-      # the spinner floods the output to the point of
-      # exhausting memory...
-      ./web-apps-mobile-no-spinner.patch
-    ];
-
-    sourceRoot = "${finalAttrs.src.name}/vendor/framework7-react";
-
-    npmDepsHash = "sha256-EBUseLFZ5Hc1DHRWL/2erOjlxfm4wHgyIURi5XTXNP8=";
-
-    dontNpmBuild = true;
-
-    preBuild = ''
-      export PRODUCT_VERSION=${version}
-      # 'd' is for 'debug'
-      export BUILD_NUMBER=$(echo "${web-apps-rev}" | tr d _)
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      chmod u+wx ../../apps/*/mobile
-
-      npm run deploy-word
-      mkdir -p $out/documenteditor/mobile
-      mv ../../apps/documenteditor/mobile/css $out/documenteditor/mobile
-      mv ../../apps/documenteditor/mobile/dist $out/documenteditor/mobile
-      mv ../../apps/documenteditor/mobile/index.html $out/documenteditor/mobile
-
-      npm run deploy-cell
-      mkdir -p $out/spreadsheeteditor/mobile
-      mv ../../apps/spreadsheeteditor/mobile/css $out/spreadsheeteditor/mobile
-      mv ../../apps/spreadsheeteditor/mobile/dist $out/spreadsheeteditor/mobile
-      mv ../../apps/spreadsheeteditor/mobile/index.html $out/spreadsheeteditor/mobile
-
-      npm run deploy-slide
-      mkdir -p $out/presentationeditor/mobile
-      mv ../../apps/presentationeditor/mobile/css $out/presentationeditor/mobile
-      mv ../../apps/presentationeditor/mobile/dist $out/presentationeditor/mobile
-      mv ../../apps/presentationeditor/mobile/index.html $out/presentationeditor/mobile
-
-      npm run deploy-visio
-      mkdir -p $out/visioeditor/mobile
-      mv ../../apps/visioeditor/mobile/css $out/visioeditor/mobile
-      mv ../../apps/visioeditor/mobile/dist $out/visioeditor/mobile
-      mv ../../apps/visioeditor/mobile/index.html $out/visioeditor/mobile
-
-      runHook postInstall
-    '';
-  });
-  web-apps = buildNpmPackage (finalAttrs: {
-    name = "onlyoffice-core-web-apps";
-
-    # workaround for https://github.com/NixOS/nixpkgs/issues/477803
-    nodejs = nodejs_22;
-
-    src = fetchFromGitHub {
-      owner = "ONLYOFFICE";
-      repo = "web-apps";
-      # rev that the 'web-apps' submodule in documentserver points at
-      rev = web-apps-rev;
-      hash = web-apps-hash;
-    };
-    sourceRoot = "${finalAttrs.src.name}/build";
-
-    patches = [
-      ./web-apps-avoid-phantomjs.patch
-      # mobile resources are created separately
-      # in the web-apps-mobile derivation
-      ./web-apps-no-mobile.patch
-    ];
-
-    npmDepsHash = "sha256-Uen7gl6w/0A4MDk+7j+exkdwfCYqMSPJidad8AM60eQ=";
-
-    nativeBuildInputs = [
-      autoconf
-      automake
-      grunt-cli
-      optipng
-    ];
-
-    dontNpmBuild = true;
-
-    preBuild = ''
-      export PRODUCT_VERSION=${version}
-
-      # for device_scale.js
-      chmod u+rwx ../..
-      ln -s ${sdkjs.src} ../../sdkjs
-    '';
-
-    postBuild = ''
-      chmod u+w ..
-      mkdir ../deploy
-      chmod u+w -R ../apps
-
-      mkdir -p ./node_modules/optipng-bin/vendor
-      ln -s ${optipng}/bin/optipng ./node_modules/optipng-bin/vendor/optipng
-
-      grunt
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mv ../deploy/web-apps $out
-
-      for component in documenteditor spreadsheeteditor presentationeditor visioeditor; do
-        ln -s ${web-apps-mobile}/$component/mobile/css $out/apps/$component/mobile/css
-        rm -r $out/apps/$component/mobile/dist
-        ln -s ${web-apps-mobile}/$component/mobile/dist $out/apps/$component/mobile/dist
-        ln -s ${web-apps-mobile}/$component/mobile/index.html $out/apps/$component/mobile/index.html
-      done
-
-      runHook postInstall
-    '';
-  });
-  sdkjs = buildNpmPackage (finalAttrs: {
-    name = "onlyoffice-core-sdkjs";
-    src = fetchFromGitHub {
-      owner = "ONLYOFFICE";
-      repo = "sdkjs";
-      # rev that the 'sdkjs' submodule in documentserver points at
-      rev = "1e81e7e844fcc602c639067cce7d7726749dc11b";
-      hash = "sha256-9vDGU8paLUAk3GtLbawhog2EDtCVHzNPBjkryxyg6Gs=";
-    };
-    sourceRoot = "${finalAttrs.src.name}/build";
-
-    postPatch = ''
-      cp npm-shrinkwrap.json package-lock.json
-    '';
-
-    npmDepsHash = "sha256-C+qp5d4wYmlrEGjIeBsjRhpivy6wKBppJWbcj1z9fbM=";
-
-    dontNpmBuild = true;
-
-    nativeBuildInputs = [
-      grunt-cli
-      jdk
-    ];
-
-    postBuild = ''
-      chmod u+w ..
-
-      # the one from node_modules seems a weird hybrid between dynamic and static linking
-      cp ${closurecompiler}/bin/closure-compiler node_modules/google-closure-compiler-linux/compiler
-
-      grunt
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mv ../deploy/sdkjs $out
-      cp ../common/device_scale.js $out/common
-
-      runHook postInstall
-    '';
-  });
-  dictionaries = fetchFromGitHub {
-    owner = "ONLYOFFICE";
-    repo = "dictionaries";
-    rev = "d3223bbb777883db66ac3cd249f71c6ebdc992c7";
-    hash = "sha256-7hvztNYnYjyOl3ynGP0vqtx9jLPp09XVDNIow1RYuWM=";
-  };
-  buildCoreComponent =
-    rootdir: attrs:
-    stdenv.mkDerivation (
-      finalAttrs:
-      {
-        pname = "onlyoffice-core-${rootdir}";
-        # Could be neater, but these are intermediate derivations anyway
-        version = core-rev;
-        src = core;
-        sourceRoot = "${finalAttrs.src.name}/${rootdir}";
-        dontWrapQtApps = true;
-        nativeBuildInputs = [
-          qmake
-        ];
-        inherit dontStrip qmakeFlags;
-        prePatch = ''
-          export SRCRT=$(pwd)
-          cd $(echo "${rootdir}" | sed -s "s/[^/]*/../g")
-          export BUILDRT=$(pwd)
-          ln -s $(pwd)/../source ../core
-          chmod -R u+w .
-        '';
-        postPatch = ''
-          cd $SRCRT
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          mkdir -p $out/lib
-          # debug builds are a level deeper than release builds
-          find $BUILDRT/build -type f -exec cp {} $out/lib \;
-
-          runHook postInstall
-        '';
-      }
-      // attrs
-    );
-  buildCoreTests =
-    rootdir: attrs:
-    (buildCoreComponent rootdir (
-      {
-        doCheck = true;
-        qmakeFlags = qmakeFlags ++ icuQmakeFlags;
-        checkPhase = ''
-          runHook preCheck
-          TEST=$(find . -type f -name test)
-          if [ -f "$TEST" ]; then
-              $TEST
-          else
-              echo "Test executable not found"
-              find .
-              exit 1
-          fi
-          runHook postCheck
-        '';
-        installPhase = ''
-          touch $out
-        '';
-      }
-      // attrs
-    ));
-  unicodeConverter = buildCoreComponent "UnicodeConverter" {
-    patches = [
-      # icu needs c++20 for include/unicode/localpointer.h
-      ./common-cpp20.patch
-    ];
-    qmakeFlags = qmakeFlags ++ icuQmakeFlags;
-    preConfigure = ''
-      source ${fixIcu}
-
-      # https://github.com/ONLYOFFICE/core/pull/1637
-      # (but not as patch because line endings)
-      substituteInPlace \
-        UnicodeConverter.cpp \
-        --replace-fail "TRUE" "true"
-    '';
-    passthru.tests = buildCoreTests "UnicodeConverter/test" {
-      buildInputs = [
-        unicodeConverter
-        kernel
-      ];
-      qmakeFlags = qmakeFlags ++ icuQmakeFlags;
-      preConfigure = ''
-        source ${fixIcu}
-        echo -e "\ninclude(../../Common/3dParty/icu/icu.pri)" >> test.pro
-      '';
-      checkPhase = ''
-        # Many of the tests do not appear to produce the 'expected' output,
-        # but it's not obvious whether this an error in the behaviour
-        # or in the test expectations:
-        TESTS=$(ls testfiles/*_utf8.txt | grep -v "/0_" | grep -v "/11_" | grep -v "/17_" | grep -v "/18_" | grep -v "/20_" | grep -v "/21_" | grep -v "/22_" | grep -v "/23_" | grep -v "/24_" | grep -v "/25_" | grep -v "/26_" | grep -v "/27_" | grep -v "/29_" | grep -v "/30_" | grep -v "/31_" | grep -v "/33_" | grep -v "/35_" | grep -v "/41_" | grep -v "/42_" | grep -v "/43_" | cut -d "/" -f 2 | cut -d "_" -f 1 | sort | uniq)
-
-        # This test expects the test input exactly here:
-        mkdir -p $out/bin
-        cp $(find ./core_build -name test) $out/bin
-        cp -r testfiles $out
-        $out/bin/test
-
-        for test in $TESTS; do
-          echo "Checking test $test"
-          diff $out/testfiles/''${test}_utf8.txt $out/testfiles/''${test}_test_utf8.txt >/dev/null
-        done
-      '';
-      installPhase = ''
-        # TODO: this produces files in $out/testfiles. It looks like this should
-        # test that the files are identical, which they are not - but it is not
-        # obvious the test is 'wrong' :/
-        #md5sum $out/testfiles/*
-      '';
-    };
-  };
-  kernel = buildCoreComponent "Common" {
-    patches = [
-      ./zlib-cstd.patch
-    ];
-    buildInputs = [
-      unicodeConverter
-    ];
-    qmakeFlags = qmakeFlags ++ icuQmakeFlags;
-  };
-  graphics = buildCoreComponent "DesktopEditor/graphics/pro" {
-    patches = [
-      ./cximage-types.patch
-      ./core-fontengine-custom-fonts-paths.patch
-    ];
-    buildInputs = [
-      unicodeConverter
-      kernel
-      libheif.lib
-      x265
-      libde265
-    ];
-    preConfigure = ''
-      ln -s ${katana-parser-src} $BUILDRT/Common/3dParty/html/katana-parser
-
-      mkdir -p $BUILDRT/Common/3dParty/heif/libheif/libheif
-      ln -s ${libheif.dev}/include $BUILDRT/Common/3dParty/heif/libheif/libheif/api
-      mkdir -p $BUILDRT/Common/3dParty/heif/libheif/build/linux_64/release
-      ln -s ${libheif.lib}/lib $BUILDRT/Common/3dParty/heif/libheif/build/linux_64/release/libheif
-      mkdir -p $BUILDRT/Common/3dParty/heif/x265_git/build/linux_64
-      ln -s ${x265}/lib $BUILDRT/Common/3dParty/heif/x265_git/build/linux_64/release
-      mkdir -p $BUILDRT/Common/3dParty/heif/libde265/build/linux_64/release
-      ln -s ${libde265}/lib $BUILDRT/Common/3dParty/heif/libde265/build/linux_64/release/libde265
-
-      # Common/3dParty/harfbuzz/make.py
-      cat >$BUILDRT/Common/3dParty/harfbuzz/harfbuzz.pri <<EOL
-        INCLUDEPATH += ${harfbuzz.dev}/include/harfbuzz
-        LIBS += -L${harfbuzz}/lib -lharfbuzz
-      EOL
-
-      ln -s ${hyphen-src} $BUILDRT/Common/3dParty/hyphen/hyphen
-    '';
-    passthru.tests = lib.attrsets.genAttrs [ "alphaMask" "graphicsLayers" "TestPICT" ] (
-      test:
-      buildCoreTests "DesktopEditor/graphics/tests/${test}" {
-        preConfigure = ''
-          source ${fixIcu}
-        '';
-        buildInputs = [
-          graphics
-          kernel
-          unicodeConverter
-        ];
-      }
-    );
-  };
-  network = buildCoreComponent "Common/Network" {
-    buildInputs = [
-      kernel
-    ];
-  };
-  docxformatlib = buildCoreComponent "OOXML/Projects/Linux/DocxFormatLib" {
-    patches = [
-      # Interestingly only seems to pop up when debug mode is enabled
-      ./xlsx-missing-import.patch
-    ];
-    buildInputs = [ boost ];
-  };
-  cryptopp = buildCoreComponent "Common/3dParty/cryptopp/project" {
-    buildInputs = [ boost ];
-  };
-  xlsbformatlib = buildCoreComponent "OOXML/Projects/Linux/XlsbFormatLib" {
-    buildInputs = [ boost ];
-  };
-  xlsformatlib = buildCoreComponent "MsBinaryFile/Projects/XlsFormatLib/Linux" {
-    patches = [
-      ./MsBinaryFile-pragma-regions.patch
-    ];
-    buildInputs = [ boost ];
-  };
-  docformatlib = buildCoreComponent "MsBinaryFile/Projects/DocFormatLib/Linux" {
-    buildInputs = [ boost ];
-  };
-  pptformatlib = buildCoreComponent "MsBinaryFile/Projects/PPTFormatLib/Linux" {
-    buildInputs = [ boost ];
-  };
-  rtfformatlib = buildCoreComponent "RtfFile/Projects/Linux" {
-    buildInputs = [ boost ];
-  };
-  txtxmlformatlib = buildCoreComponent "TxtFile/Projects/Linux" {
-    buildInputs = [ boost ];
-  };
-  bindocument = buildCoreComponent "OOXML/Projects/Linux/BinDocument" {
-    buildInputs = [ boost ];
-  };
-  pptxformatlib = buildCoreComponent "OOXML/Projects/Linux/PPTXFormatLib" {
-    buildInputs = [ boost ];
-  };
-  compoundfilelib = buildCoreComponent "Common/cfcpp" { };
-  iworkfile = buildCoreComponent "Apple" {
-    patches = [
-      ./zlib-cstd.patch
-    ];
-    # mdds uses bool_constant which needs a newer c++
-    qmakeFlags = qmakeFlags ++ [ "CONFIG+=c++1z" ];
-    buildInputs = [
-      kernel
-      unicodeConverter
-      boost
-    ];
-    preConfigure = ''
-      ln -s ${glm-src} $BUILDRT/Common/3dParty/apple/glm
-      ln -s ${mdds-src} $BUILDRT/Common/3dParty/apple/mdds
-      ln -s ${libodfgen-src} $BUILDRT/Common/3dParty/apple/libodfgen
-      ln -s ${librevenge-src} $BUILDRT/Common/3dParty/apple/librevenge
-      cp -r ${libetonyek-src} $BUILDRT/Common/3dParty/apple/libetonyek
-      substituteInPlace \
-        $BUILDRT/Common/3dParty/apple/libetonyek/src/lib/IWORKTable.cpp \
-        --replace-fail "is_tree_valid" "valid_tree"
-      chmod u+w $BUILDRT/Common/3dParty/apple/libetonyek/src/lib
-      cp $BUILDRT/Common/3dParty/apple/headers/* $BUILDRT/Common/3dParty/apple/libetonyek/src/lib
-    '';
-    doCheck = true;
-    passthru.tests = buildCoreTests "Apple/test" {
-      buildInputs = [
-        unicodeConverter
-        kernel
-        iworkfile
-      ];
-      qmakeFlags = qmakeFlags ++ icuQmakeFlags;
-      preConfigure = ''
-        source ${fixIcu}
-      '';
-    };
-  };
-  vbaformatlib = buildCoreComponent "MsBinaryFile/Projects/VbaFormatLib/Linux" {
-    buildInputs = [ boost ];
-  };
-  odfformatlib = buildCoreComponent "OdfFile/Projects/Linux" {
-    buildInputs = [ boost ];
-  };
-  hwpfile = buildCoreComponent "HwpFile" {
-    buildInputs = [
-      cryptopp
-      kernel
-      unicodeConverter
-      graphics
-    ];
-  };
-  ofdfile = buildCoreComponent "OFDFile" {
-    buildInputs = [
-      boost
-      unicodeConverter
-      graphics
-      kernel
-      pdffile
-    ];
-    passthru.tests = buildCoreTests "OFDFile/test" {
-      buildInputs = [
-        unicodeConverter
-        ofdfile
-        graphics
-        kernel
-      ];
-      patches = [ ./ofdfile-test.patch ];
-      qmakeFlags = qmakeFlags ++ icuQmakeFlags;
-      preConfigure = ''
-        source ${fixIcu}
-      '';
-    };
-  };
-  pdffile = buildCoreComponent "PdfFile" {
-    buildInputs = [
-      graphics
-      kernel
-      unicodeConverter
-      cryptopp
-      network
-    ];
-    patches = [
-      ./pdffile-limits-include.patch
-    ];
-  };
-  djvufile = buildCoreComponent "DjVuFile" {
-    buildInputs = [
-      unicodeConverter
-      kernel
-      graphics
-      pdffile
-    ];
-  };
-  textcommandrenderer = buildCoreComponent "DocxRenderer/test/TextCommandRenderer" {
-    buildInputs = [
-      unicodeConverter
-      kernel
-      graphics
-    ];
-  };
-  docxrenderer = buildCoreComponent "DocxRenderer" {
-    buildInputs = [
-      unicodeConverter
-      kernel
-      graphics
-    ];
-    passthru.tests = buildCoreTests "DocxRenderer/test" {
-      buildInputs = [
-        unicodeConverter
-        kernel
-        network
-        graphics
-        pdffile
-        djvufile
-        xpsfile
-        docxrenderer
-        textcommandrenderer
-      ];
-      preConfigure = ''
-        # (not as patch because of line endings)
-        sed -i '47 a #include <limits>' $BUILDRT/Common/OfficeFileFormatChecker2.cpp
-
-        source ${fixIcu}
-      '';
-    };
-  };
-  xpsfile = buildCoreComponent "XpsFile" {
-    buildInputs = [
-      unicodeConverter
-      graphics
-      kernel
-      pdffile
-    ];
-  };
-  doctrenderer = buildCoreComponent "DesktopEditor/doctrenderer" {
-    buildInputs = [
-      graphics
-      boost
-      kernel
-      unicodeConverter
-      network
-      pdffile
-      djvufile
-      xpsfile
-      docxrenderer
-    ];
-    patches = [
-      # https://github.com/ONLYOFFICE/core/pull/1631
-      ./doctrenderer-format-security.patch
-      ./doctrenderer-v8-iterator.patch
-      ./fontengine-format-security.patch
-      ./v8_updates.patch
-      ./common-v8-no-compress-pointers.patch
-      # we can enable snapshots again once we
-      # compile sdkjs from source as well
-      ./common-v8-no-snapshots.patch
-      # needed for c++ 20 for nodejs_23
-      ./common-pole-c20.patch
-    ];
-    qmakeFlags =
-      qmakeFlags
-      ++ icuQmakeFlags
-      ++ [
-        # c++1z for nodejs-slim_22.libv8 (20 seems to produce errors around 'is_void_v' there)
-        # c++ 20 for nodejs_23.libv8
-        "CONFIG+=c++2a"
-        # v8_base.h will set nMaxVirtualMemory to 4000000000/5000000000
-        # which is not page-aligned, so disable memory limitation for now
-        "QMAKE_CXXFLAGS+=-DV8_VERSION_121_PLUS"
-        "QMAKE_CXXFLAGS+=-DDISABLE_MEMORY_LIMITATION"
-        "QMAKE_LFLAGS+=-licui18n"
-      ];
-    preConfigure = ''
-      cd $BUILDRT
-
-      substituteInPlace \
-        DesktopEditor/doctrenderer/nativecontrol.h \
-        --replace-fail "fprintf(f, strVal.c_str());" "fprintf(f, \"%s\", strVal.c_str());" \
-        --replace-fail "fprintf(_file, sParam.c_str());" "fprintf(_file, \"%s\", sParam.c_str());"
-
-      # (not as patch because of line endings)
-      sed -i '47 a #include <limits>' Common/OfficeFileFormatChecker2.cpp
-
-      echo "== openssl =="
-      mkdir -p Common/3dParty/openssl/build/linux_64/lib
-      echo "Including openssl from ${openssl'.dev}"
-      ln -s ${openssl'.dev}/include Common/3dParty/openssl/build/linux_64/include
-      for i in ${openssl'.out}/lib/*; do
-        ln -s $i Common/3dParty/openssl/build/linux_64/lib/$(basename $i)
-      done
-
-      echo "== v8 =="
-      mkdir -p Common/3dParty/v8_89/v8/out.gn/linux_64
-      # using nodejs_22 here is a workaround for https://github.com/NixOS/nixpkgs/issues/477805
-      ln -s ${nodejs-slim_22.libv8}/lib Common/3dParty/v8_89/v8/out.gn/linux_64/obj
-      tar xf ${nodejs-slim_22.libv8.src} --one-top-level=/tmp/xxxxx
-      for i in /tmp/xxxxx/*/deps/v8/*; do
-        cp -r $i Common/3dParty/v8_89/v8/
-      done
-
-      cd $BUILDRT/DesktopEditor/doctrenderer
-    '';
-    passthru.tests = lib.attrsets.genAttrs [ "embed/external" "embed/internal" "js_internal" "json" ] (
-      test:
-      buildCoreTests "DesktopEditor/doctrenderer/test/${test}" {
-        patches = [ ./doctrenderer-v8-test.patch ];
-        buildInputs = [ doctrenderer ];
-        preConfigure = ''
-          ln -s ${googletest-src} $BUILDRT/Common/3dParty/googletest/googletest
-        '';
-      }
-    );
-  };
-  htmlfile2 = buildCoreComponent "HtmlFile2" {
-    buildInputs = [
-      boost
-      kernel
-      network
-      graphics
-      unicodeConverter
-    ];
-    preConfigure = ''
-      ln -s ${katana-parser-src} $BUILDRT/Common/3dParty/html/katana-parser
-      ln -s ${gumbo-parser-src} $BUILDRT/Common/3dParty/html/gumbo-parser
-      ln -s ${md4c-src} $BUILDRT/Common/3dParty/md/md4c
-    '';
-  };
-  epubfile = buildCoreComponent "EpubFile" {
-    buildInputs = [
-      kernel
-      graphics
-      htmlfile2
-    ];
-  };
-  fb2file = buildCoreComponent "Fb2File" {
-    buildInputs = [
-      unicodeConverter
-      kernel
-      graphics
-      boost
-    ];
-    qmakeFlags = qmakeFlags ++ [
-      "QMAKE_LFLAGS+=-Wl,--no-undefined"
-    ];
-    preConfigure = ''
-      ln -s ${gumbo-parser-src} $BUILDRT/Common/3dParty/html/gumbo-parser
-    '';
-    passthru.tests.run = buildCoreTests "Fb2File/test" {
-      buildInputs = [
-        fb2file
-        kernel
-      ];
-      preConfigure = ''
-        source ${fixIcu}
-      '';
-      checkPhase = ''
-        for i in ../examples/*.fb2; do
-          cp $i build/linux_64/res.fb2
-          ./build/linux_64/test
-        done
-      '';
-    };
-  };
-  allfontsgen = buildCoreComponent "DesktopEditor/AllFontsGen" {
-    buildInputs = [
-      unicodeConverter
-      kernel
-      graphics
-      libheif.lib
-    ];
-    qmakeFlags = qmakeFlags ++ icuQmakeFlags;
-    preConfigure = ''
-      source ${fixIcu}
-    '';
-    dontStrip = true;
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      find $BUILDRT/build -type f -exec cp {} $out/bin \;
-
-      runHook postInstall
-    '';
-  };
-  allthemesgen = buildCoreComponent "DesktopEditor/allthemesgen" {
-    buildInputs = [
-      unicodeConverter
-      kernel
-      graphics
-      network
-      doctrenderer
-      docxrenderer
-      pdffile
-      xpsfile
-      djvufile
-    ];
-    qmakeFlags = qmakeFlags ++ icuQmakeFlags;
-    preConfigure = ''
-      source ${fixIcu}
-    '';
-    dontStrip = true;
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      find $BUILDRT/build -type f -exec cp {} $out/bin \;
-
-      runHook postInstall
-    '';
-  };
-  core-fonts = fetchFromGitHub {
-    owner = "ONLYOFFICE";
-    repo = "core-fonts";
-    rev = "7030c6681fb5bbed560675cb42422f91df15d5c9";
-    hash = "sha256-yNUDyIJ09Ejbyt/kMrOpDbT15QTDOe7GTQChRU5+QY4=";
-  };
-  allfonts = runCommand "allfonts" { } ''
-    mkdir -p $out/web
-    mkdir -p $out/converter
-    mkdir -p $out/images
-    mkdir -p $out/fonts
-    ${allfontsgen}/bin/allfontsgen \
-      --input=${core-fonts} \
-      --allfonts-web=$out/web/AllFonts.js \
-      --allfonts=$out/converter/AllFonts.js \
-      --images=$out/images \
-      --selection=$out/converter/font_selection.bin \
-      --output-web=$out/fonts
-  '';
-in
-buildCoreComponent "X2tConverter/build/Qt" {
-  pname = "x2t";
-  inherit version;
-
-  buildInputs = [
-    unicodeConverter
-    kernel
-    graphics
-    network
-    boost
-    docformatlib
-    pptformatlib
-    rtfformatlib
-    txtxmlformatlib
-    bindocument
-    pptxformatlib
-    docxformatlib
-    xlsbformatlib
-    xlsformatlib
-    compoundfilelib
-    cryptopp
-    fb2file
-    pdffile
-    htmlfile2
-    epubfile
-    xpsfile
-    djvufile
-    doctrenderer
-    docxrenderer
-    iworkfile
-    hwpfile
-    ofdfile
-    vbaformatlib
-    odfformatlib
-  ];
-  qmakeFlags = qmakeFlags ++ icuQmakeFlags ++ [ "X2tConverter.pro" ];
-  preConfigure = ''
-    source ${fixIcu}
-
-    # (not as patch because of line endings)
-    sed -i '47 a #include <limits>' $BUILDRT/Common/OfficeFileFormatChecker2.cpp
-
-    substituteInPlace \
-      $BUILDRT/Test/Applications/TestDownloader/mainwindow.h \
-      --replace-fail "../core" ""
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    find $BUILDRT/build -type f -exec cp {} $out/bin \;
-
-    cat >$out/bin/DoctRenderer.config <<EOF
-      <Settings>
-        <file>${sdkjs}/common/Native/native.js</file>
-        <file>${sdkjs}/common/Native/jquery_native.js</file>
-        <allfonts>${allfonts}/converter/AllFonts.js</allfonts>
-        <file>${web-apps}/vendor/xregexp/xregexp-all-min.js</file>
-        <sdkjs>${sdkjs}</sdkjs>
-        <dictionaries>${dictionaries}</dictionaries>
-      </Settings>
-    EOF
-
-    runHook postInstall
-  '';
-  passthru.tests = {
-    unicodeConverter = unicodeConverter.tests;
-    fb2file = fb2file.tests;
-    graphics = graphics.tests;
-    iworkfile = iworkfile.tests;
-    docxrenderer = docxrenderer.tests;
-    doctrenderer = doctrenderer.tests;
-    ofdfile = ofdfile.tests;
-    x2t = runCommand "x2t-test" { } ''
-      (${x2t}/bin/x2t || true) | grep "OOX/binary file converter." && mkdir -p $out
-    '';
-    nixos-module = nixosTests.onlyoffice;
-  };
-  passthru.components = {
-    inherit
-      allfontsgen
-      allthemesgen
-      allfonts
-      core-fonts
-      unicodeConverter
-      kernel
-      graphics
-      network
-      docxformatlib
-      cryptopp
-      xlsbformatlib
-      xlsformatlib
-      doctrenderer
-      htmlfile2
-      epubfile
-      fb2file
-      iworkfile
-      web-apps
-      web-apps-mobile
-      cross-env
-      sdkjs
-      dictionaries
-      ;
-  };
-  meta = {
-    description = "Convert files from one format to another";
-    homepage = "https://github.com/ONLYOFFICE/core/tree/master/X2tConverter";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ raboof ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/x2/x2t/pdffile-limits-include.patch b/pkgs/by-name/x2/x2t/pdffile-limits-include.patch
deleted file mode 100644
index 722b335f8e28..000000000000
--- a/pkgs/by-name/x2/x2t/pdffile-limits-include.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/PdfFile/SrcWriter/Utils.cpp b/PdfFile/SrcWriter/Utils.cpp
-index f4fcd884c6..0454c2a75a 100644
---- a/PdfFile/SrcWriter/Utils.cpp
-+++ b/PdfFile/SrcWriter/Utils.cpp
-@@ -33,6 +33,7 @@
- #include <vector>
- #include <ctime>
- #include <cwctype>
-+#include <limits>
- 
- namespace PdfWriter
- {
diff --git a/pkgs/by-name/x2/x2t/v8_updates.patch b/pkgs/by-name/x2/x2t/v8_updates.patch
deleted file mode 100644
index 48697ca3dc5c..000000000000
--- a/pkgs/by-name/x2/x2t/v8_updates.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/Common/3dParty/v8/v8.pri b/Common/3dParty/v8/v8.pri
-index 11c7c72d1b..eef42d3fc5 100644
---- a/Common/3dParty/v8/v8.pri
-+++ b/Common/3dParty/v8/v8.pri
-@@ -57,7 +57,7 @@ core_windows {
- 
- core_linux {
-     use_v8_monolith {
--        LIBS += -L$$CORE_V8_PATH_LIBS -lv8_monolith
-+        LIBS += -L$$CORE_V8_PATH_LIBS -lv8
-     } else {
-         SNAPSHOT_LIB=v8_snapshot
-         !exists($$CORE_V8_PATH_LIBS/libv8_snapshot.a) {
-diff --git a/DesktopEditor/doctrenderer/js_internal/v8/inspector/v8_inspector_client.cpp b/DesktopEditor/doctrenderer/js_internal/v8/inspector/v8_inspector_client.cpp
-index dbfda9807c..78af9a4e3a 100644
---- a/DesktopEditor/doctrenderer/js_internal/v8/inspector/v8_inspector_client.cpp
-+++ b/DesktopEditor/doctrenderer/js_internal/v8/inspector/v8_inspector_client.cpp
-@@ -22,7 +22,9 @@ namespace NSJSBase
- 		// initialize all V8 inspector stuff
- 		m_pChannel.reset(new CV8InspectorChannelImpl(m_pIsolate, fOnResponse));
- 		m_pInspector = v8_inspector::V8Inspector::create(m_pIsolate, this);
--		m_pSession = m_pInspector->connect(m_nContextGroupId, m_pChannel.get(), v8_inspector::StringView());
-+		m_pSession = m_pInspector->connect(m_nContextGroupId, m_pChannel.get(), v8_inspector::StringView(),
-+		    v8_inspector::V8Inspector::kFullyTrusted,
-+		    v8_inspector::V8Inspector::kNotWaitingForDebugger);
- 		context->SetAlignedPointerInEmbedderData(1, this);
- 
- 		v8_inspector::StringView oContextName = convertToStringView("inspector" + std::to_string(nContextGroupId));
diff --git a/pkgs/by-name/x2/x2t/web-apps-avoid-phantomjs.patch b/pkgs/by-name/x2/x2t/web-apps-avoid-phantomjs.patch
deleted file mode 100644
index dd2a4b07eca5..000000000000
--- a/pkgs/by-name/x2/x2t/web-apps-avoid-phantomjs.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/build/package.json b/build/package.json
-index 96b35b328a..f8ec8397b4 100644
---- a/package.json
-+++ b/package.json
-@@ -45,7 +45,6 @@
-   },
-   "devDependencies": {
-     "chai": "^5.1.0",
--    "grunt-mocha": "^1.2.0",
-     "mocha": "^10.2.0"
-   }
- }
diff --git a/pkgs/by-name/x2/x2t/web-apps-mobile-no-spinner.patch b/pkgs/by-name/x2/x2t/web-apps-mobile-no-spinner.patch
deleted file mode 100644
index b07f420dc4d6..000000000000
--- a/pkgs/by-name/x2/x2t/web-apps-mobile-no-spinner.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/vendor/framework7-react/build/build.js b/vendor/framework7-react/build/build.js
-index 50828275f1..48a609e033 100644
---- a/build/build.js
-+++ b/build/build.js
-@@ -12,14 +12,13 @@ Promise.all([
-     const { default: ora } = oramodule,
-         { default: chalk } = chalkmodule;
- 
--    const spinner = ora(env === 'production' ? 'building for production...' : 'building development version...').start();
-+    console.log(env === 'production' ? 'building for production...' : 'building development version...');
- 
-     rm('./www/', (removeErr) => {
-       if (removeErr) throw removeErr;
- 
-       webpack(config, (err, stats) => {
-         if (err) throw err;
--        spinner.stop();
- 
-         process.stdout.write(`${stats.toString({
-           colors: true,
diff --git a/pkgs/by-name/x2/x2t/web-apps-no-mobile.patch b/pkgs/by-name/x2/x2t/web-apps-no-mobile.patch
deleted file mode 100644
index 288af88e42ad..000000000000
--- a/pkgs/by-name/x2/x2t/web-apps-no-mobile.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/build/Gruntfile.js b/build/Gruntfile.js
-index 044fa02213..d4fac2ff01 100644
---- a/Gruntfile.js
-+++ b/Gruntfile.js
-@@ -830,7 +830,7 @@ module.exports = function(grunt) {
-                                                             'replace:writeVersion', 'replace:prepareHelp', 'clean:postbuild']);
- 
-     grunt.registerTask('deploy-app-mobile',             ['mobile-app-init', 'clean:deploy', /*'cssmin',*/ /*'copy:template-backup',*/
--                                                            'htmlmin', /*'requirejs',*/ 'exec:webpack_install', 'exec:webpack_app_build', /*'copy:template-restore',*/
-+                                                            'htmlmin', /*'requirejs',*/ /*'exec:webpack_install', 'exec:webpack_app_build',*/ /*'copy:template-restore',*/
-                                                             /*'clean:template-backup',*/ 'copy:localization', 'copy:index-page',
-                                                             'copy:images-app', 'copy:webpack-dist', 'concat', 'json-minify'/*,*/
-                                                             /*'replace:writeVersion', 'replace:fixResourceUrl'*/]);
diff --git a/pkgs/by-name/x2/x2t/xlsx-missing-import.patch b/pkgs/by-name/x2/x2t/xlsx-missing-import.patch
deleted file mode 100644
index d071b01a5ac7..000000000000
--- a/pkgs/by-name/x2/x2t/xlsx-missing-import.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/OOXML/XlsxFormat/Worksheets/SheetData.cpp b/OOXML/XlsxFormat/Worksheets/SheetData.cpp
-index b808b46cb7..c90eb4e254 100644
---- a/OOXML/XlsxFormat/Worksheets/SheetData.cpp
-+++ b/OOXML/XlsxFormat/Worksheets/SheetData.cpp
-@@ -71,6 +71,7 @@
- #include <boost/regex.hpp>
- #include <boost/date_time/gregorian/gregorian.hpp>
- #include <boost/date_time/posix_time/posix_time.hpp>
-+#include <cfloat>
- 
- #ifndef MININT32
- #define MAXUINT32   ((uint32_t)~((uint32_t)0))
diff --git a/pkgs/by-name/x2/x2t/zlib-cstd.patch b/pkgs/by-name/x2/x2t/zlib-cstd.patch
deleted file mode 100644
index fdc788159a58..000000000000
--- a/pkgs/by-name/x2/x2t/zlib-cstd.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/OfficeUtils/OfficeUtils.pri b/OfficeUtils/OfficeUtils.pri
-index b4e1f497a8..6d99014ddd 100644
---- a/OfficeUtils/OfficeUtils.pri
-+++ b/OfficeUtils/OfficeUtils.pri
-@@ -1,5 +1,6 @@
- core_linux {
-     QMAKE_CXXFLAGS += -Wall -Wno-ignored-qualifiers
-+    QMAKE_CFLAGS += -DSTDC
- }
- core_mac {
-     QMAKE_CXXFLAGS += -Wall -Wno-ignored-qualifiers
-diff --git a/OfficeUtils/src/zlib-1.2.11/gzguts.h b/OfficeUtils/src/zlib-1.2.11/gzguts.h
-index 990a4d2514..aefbbd8879 100644
---- a/OfficeUtils/src/zlib-1.2.11/gzguts.h
-+++ b/OfficeUtils/src/zlib-1.2.11/gzguts.h
-@@ -24,6 +24,7 @@
- #  include <string.h>
- #  include <stdlib.h>
- #  include <limits.h>
-+#  include <unistd.h>
- #endif
- 
- #ifndef _POSIX_SOURCE
