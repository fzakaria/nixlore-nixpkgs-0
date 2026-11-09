From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pstoedit: fix build on darwin
Date: Mon, 09 Nov 2026 07:18:03 +0000
Message-ID: <585289.patch.6412a0674fe4@nixpkgs.nixlore.dev>
In-Reply-To: <585289@nixpkgs.nixlore.dev>
References: <585289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585289/commits/6412a0674fe4dac47be4d80411d2008763a539ba
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SVG driver added in 4.3 guards its POSIX includes with
unix/__unix__/NetBSD only, so Darwin falls through to the Windows
branch and fails on '#include <io.h>'. Add __APPLE__ to that guard.
---
 pkgs/by-name/ps/pstoedit/drvsvg-darwin.patch | 17 +++++++++++++++++
 pkgs/by-name/ps/pstoedit/package.nix         |  3 +++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/ps/pstoedit/drvsvg-darwin.patch

diff --git a/pkgs/by-name/ps/pstoedit/drvsvg-darwin.patch b/pkgs/by-name/ps/pstoedit/drvsvg-darwin.patch
new file mode 100644
index 000000000000..31cf2b5ea9ad
--- /dev/null
+++ b/pkgs/by-name/ps/pstoedit/drvsvg-darwin.patch
@@ -0,0 +1,17 @@
+Treat Darwin as POSIX in the SVG driver
+
+drvsvg.cpp only checks unix/__unix__/NetBSD, none of which Apple clang
+defines, so Darwin falls through to the Windows branch and fails on
+'#include <io.h>'.
+
+--- a/src/drvsvg.cpp
++++ b/src/drvsvg.cpp
+@@ -36,7 +36,7 @@
+ #include I_stdio
+ #include I_stdlib
+ 
+-#if (defined(unix) || defined(__unix__) || defined(_unix) || defined(__unix) || defined (NetBSD) ) && !defined(DJGPP)
++#if (defined(unix) || defined(__unix__) || defined(_unix) || defined(__unix) || defined (NetBSD) || defined(__APPLE__) ) && !defined(DJGPP)
+ #include <unistd.h>
+ #include <sys/types.h>
+ #include <sys/stat.h>
diff --git a/pkgs/by-name/ps/pstoedit/package.nix b/pkgs/by-name/ps/pstoedit/package.nix
index e0699a942f96..19194bd7aec6 100644
--- a/pkgs/by-name/ps/pstoedit/package.nix
+++ b/pkgs/by-name/ps/pstoedit/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wodTvVbsouSjH5JDJ2ELlq5p7HRfNwN457gb6tRAkBg=";
   };
 
+  # drvsvg.cpp's POSIX guard misses Darwin, so it falls through to the Windows-only <io.h>
+  patches = [ ./drvsvg-darwin.patch ];
+
   outputs = [
     "out"
     "dev"
