From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] tre: enable MinGW builds
Date: Sat, 03 Jan 2026 16:07:35 +0000
Message-ID: <476638.patch.3baf0f9e37ed@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/3baf0f9e37edfe8325215d44bd367ab9dcdb43ae
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MSYS2 ships mingw-w64-libtre, so allow Windows/MinGW evaluation and build.

Apply the MSYS2 MinGW patch stack to fix autotools/bootstrap and a MinGW pointer cast issue.

Reference: MSYS2 mingw-w64-libtre packaging.
---
 pkgs/by-name/tr/tre/mingw/001-autotools.patch | 20 +++++++++++++++++++
 .../tr/tre/mingw/002-pointer-cast.patch       | 14 +++++++++++++
 pkgs/by-name/tr/tre/package.nix               | 10 +++++++++-
 3 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/tr/tre/mingw/001-autotools.patch
 create mode 100644 pkgs/by-name/tr/tre/mingw/002-pointer-cast.patch

diff --git a/pkgs/by-name/tr/tre/mingw/001-autotools.patch b/pkgs/by-name/tr/tre/mingw/001-autotools.patch
new file mode 100644
index 000000000000..c878d8e2a0e2
--- /dev/null
+++ b/pkgs/by-name/tr/tre/mingw/001-autotools.patch
@@ -0,0 +1,20 @@
+--- a/configure.ac
++++ b/configure.ac
+@@ -435,16 +435,6 @@
+   fi
+ fi
+ 
+-case $host in
+-  *-mingw*)
+-    dnl wcsrtombs and wcstombs don't seem to work at all on MinGW.
+-    if test "$tre_libutf8" != "yes"; then
+-      tre_wchar_reason="Not supported on MinGW"
+-      tre_wchar="no ($tre_wchar_reason)"
+-    fi
+-    ;;
+-esac
+-
+ # Fail if wide character support was specifically requested but is
+ # not supported on this system.
+ if test "$tre_enable_wchar" = "yes"; then
+
diff --git a/pkgs/by-name/tr/tre/mingw/002-pointer-cast.patch b/pkgs/by-name/tr/tre/mingw/002-pointer-cast.patch
new file mode 100644
index 000000000000..8df3ece73377
--- /dev/null
+++ b/pkgs/by-name/tr/tre/mingw/002-pointer-cast.patch
@@ -0,0 +1,14 @@
+--- a/lib/tre-internal.h
++++ b/lib/tre-internal.h
+@@ -127,8 +127,8 @@
+ /* Returns number of bytes to add to (char *)ptr to make it
+    properly aligned for the type. */
+ #define ALIGN(ptr, type) \
+-  ((((long)ptr) % sizeof(type)) \
+-   ? (sizeof(type) - (((long)ptr) % sizeof(type))) \
++  ((((intptr_t)ptr) % sizeof(type)) \
++   ? (sizeof(type) - (((intptr_t)ptr) % sizeof(type))) \
+    : 0)
+ 
+ #undef MAX
+
diff --git a/pkgs/by-name/tr/tre/package.nix b/pkgs/by-name/tr/tre/package.nix
index 268f561fbaf5..c071b2fb4977 100644
--- a/pkgs/by-name/tr/tre/package.nix
+++ b/pkgs/by-name/tr/tre/package.nix
@@ -36,6 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
     libiconv
   ];
 
+  patches = lib.optionals stdenv.hostPlatform.isMinGW [
+    # MSYS2 mingw-w64-libtre patch stack:
+    # fix-nixpkgs/MINGW-packages/mingw-w64-libtre/{001-autotools.patch,002-pointer-cast.patch}
+    ./mingw/001-autotools.patch
+    ./mingw/002-pointer-cast.patch
+  ];
+
   preConfigure = ''
     ./utils/autogen.sh
   '';
@@ -46,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/laurikari/tre/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
     mainProgram = "agrep";
-    platforms = lib.platforms.unix;
+    # MSYS2 provides libtre for MinGW (mingw-w64-libtre).
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
