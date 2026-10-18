From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] gdal: fix build with poppler 26.08.0
Date: Sun, 18 Oct 2026 05:20:19 +0000
Message-ID: <575490.patch.00295ee70d59@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490/commits/00295ee70d592b8378e5d04e4ac0ac43d8a6fc3c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-pdf-fix-build-against-poppler-26.08.patch | 129 ++++++++++++++++++
 pkgs/by-name/gd/gdal/package.nix              |   4 +
 2 files changed, 133 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdal/0007-pdf-fix-build-against-poppler-26.08.patch

diff --git a/pkgs/by-name/gd/gdal/0007-pdf-fix-build-against-poppler-26.08.patch b/pkgs/by-name/gd/gdal/0007-pdf-fix-build-against-poppler-26.08.patch
new file mode 100644
index 000000000000..75eb21b04708
--- /dev/null
+++ b/pkgs/by-name/gd/gdal/0007-pdf-fix-build-against-poppler-26.08.patch
@@ -0,0 +1,129 @@
+From ef0530dcfd752ea4e8ce12e9c80c5d0677e100de Mon Sep 17 00:00:00 2001
+From: Even Rouault <even.rouault@spatialys.com>
+Date: Thu, 16 Jul 2026 01:13:21 +0200
+Subject: [PATCH] Fix build against Poppler 26.08dev
+
+---
+ frmts/pdf/pdfobject.cpp | 77 ++++++++++++++++++++++++++++++++++++++---
+ 1 file changed, 72 insertions(+), 5 deletions(-)
+
+diff --git a/frmts/pdf/pdfobject.cpp b/frmts/pdf/pdfobject.cpp
+index fd734ac010..da86d0db3f 100644
+--- a/frmts/pdf/pdfobject.cpp
++++ b/frmts/pdf/pdfobject.cpp
+@@ -1450,6 +1450,34 @@ int64_t GDALPDFStreamPoppler::GetLength(int64_t nMaxSize)
+     return m_nLength;
+ }
+
++#if (POPPLER_MAJOR_VERSION > 26 ||                                             \
++     (POPPLER_MAJOR_VERSION == 26 && POPPLER_MINOR_VERSION > 7) ||             \
++     (POPPLER_MAJOR_VERSION == 26 && POPPLER_MINOR_VERSION == 7 &&             \
++      POPPLER_MICRO_VERSION > 0))
++
++/************************************************************************/
++/*                          StringToCharStar()                          */
++/************************************************************************/
++
++static char *StringToCharStar(const std::string &str)
++{
++    const auto nLength = str.size();
++    if (nLength)
++    {
++        char *pszContent = static_cast<char *>(VSI_MALLOC_VERBOSE(nLength + 1));
++        if (pszContent)
++        {
++            const char *srcStr = str.c_str();
++            memcpy(pszContent, srcStr, nLength);
++            pszContent[nLength] = '\0';
++        }
++        return pszContent;
++    }
++    return nullptr;
++}
++
++#else
++
+ /************************************************************************/
+ /*                         GooStringToCharStart()                       */
+ /************************************************************************/
+@@ -1475,6 +1503,7 @@ static char *GooStringToCharStart(GooString &gstr)
+     }
+     return nullptr;
+ }
++#endif
+
+ /************************************************************************/
+ /*                               GetBytes()                             */
+@@ -1482,6 +1511,24 @@ static char *GooStringToCharStart(GooString &gstr)
+
+ char *GDALPDFStreamPoppler::GetBytes()
+ {
++#if POPPLER_MAJOR_VERSION > 26 ||                                              \
++    (POPPLER_MAJOR_VERSION == 26 && POPPLER_MINOR_VERSION > 7) ||              \
++    (POPPLER_MAJOR_VERSION == 26 && POPPLER_MINOR_VERSION == 7 &&              \
++     POPPLER_MICRO_VERSION > 0)
++    std::string str;
++    try
++    {
++        m_poStream->fillString(str);
++    }
++    catch (const std::exception &e)
++    {
++        CPLError(CE_Failure, CPLE_OutOfMemory,
++                 "GDALPDFStreamPoppler::GetBytes(): %s", e.what());
++        return nullptr;
++    }
++    m_nLength = static_cast<int64_t>(str.size());
++    return StringToCharStar(str);
++#else
+     GooString gstr;
+     try
+     {
+@@ -1494,7 +1541,8 @@ char *GDALPDFStreamPoppler::GetBytes()
+         return nullptr;
+     }
+     m_nLength = static_cast<int64_t>(gstr.toStr().size());
+-    return GooStringToCharStart(gstr);
++    return GooStringToCharStar(gstr);
++#endif
+ }
+
+ /************************************************************************/
+@@ -1528,8 +1576,26 @@ int64_t GDALPDFStreamPoppler::GetRawLength()
+
+ char *GDALPDFStreamPoppler::GetRawBytes()
+ {
+-    GooString gstr;
+     auto undecodeStream = m_poStream->getUndecodedStream();
++#if POPPLER_MAJOR_VERSION > 26 ||                                              \
++    (POPPLER_MAJOR_VERSION == 26 && POPPLER_MINOR_VERSION > 7) ||              \
++    (POPPLER_MAJOR_VERSION == 26 && POPPLER_MINOR_VERSION == 7 &&              \
++     POPPLER_MICRO_VERSION > 0)
++    std::string str;
++    try
++    {
++        undecodeStream->fillString(str);
++    }
++    catch (const std::exception &e)
++    {
++        CPLError(CE_Failure, CPLE_OutOfMemory,
++                 "GDALPDFStreamPoppler::GetRawBytes(): %s", e.what());
++        return nullptr;
++    }
++    m_nRawLength = str.size();
++    return StringToCharStar(str);
++#else
++    GooString gstr;
+     try
+     {
+         undecodeStream->fillGooString(&gstr);
+@@ -1546,7 +1612,8 @@ char *GDALPDFStreamPoppler::GetRawBytes()
+ #else
+     m_nRawLength = gstr.getLength();
+ #endif
+-    return GooStringToCharStart(gstr);
++    return GooStringToCharStar(gstr);
++#endif
+ }
+
+ #endif  // HAVE_POPPLER
diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index 7a0b90e22c44..d6a98762f26e 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -134,6 +134,10 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-teZ9cv8JQ2ua4tEWl3I8D9DYo8srGIBYIc2NfkgNMe4=";
       includes = [ "autotest/gcore/tiff_read.py" ];
     })
+
+    # Fix build against Poppler >= 26.08
+    # https://github.com/OSGeo/gdal/pull/14953
+    ./0007-pdf-fix-build-against-poppler-26.08.patch
   ];
 
   nativeBuildInputs = [
