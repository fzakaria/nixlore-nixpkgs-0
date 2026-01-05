From: "An Nguyen" <dephiros@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakoune: fix emoji display on darwin
Date: Mon, 05 Jan 2026 14:06:44 +0000
Message-ID: <477162.patch.fb30e60e5f86@nixpkgs.nixlore.dev>
In-Reply-To: <477162@nixpkgs.nixlore.dev>
References: <477162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477162/commits/fb30e60e5f864f5ad8c7a3cbbf2de3053c22b80a
X-GitHub-Login: dephiros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS libc has outdated Unicode tables (pre-2017) causing:
- wcwidth() to return -1 for modern emoji (should return 2)
- iswprint() to return false for newer emoji (should return true)

This results in display corruption when editing files with emoji.

Bundle termux/wcwidth (Unicode 15) on Darwin only. The wcwidth.o object
file is compiled separately and linked into the final binary, avoiding
symbol collision by renaming wcwidth to mk_wcwidth.

Upstream has declined to bundle a Unicode database:
https://github.com/mawww/kakoune/issues/3059#issuecomment-632669848

Fixes: https://github.com/mawww/kakoune/issues/3059
Fixes: https://github.com/mawww/kakoune/issues/4257
---
 .../editors/kakoune/darwin-wcwidth.patch      | 59 +++++++++++++++++++
 pkgs/applications/editors/kakoune/default.nix | 21 +++++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/applications/editors/kakoune/darwin-wcwidth.patch

diff --git a/pkgs/applications/editors/kakoune/darwin-wcwidth.patch b/pkgs/applications/editors/kakoune/darwin-wcwidth.patch
new file mode 100644
index 000000000000..2a383cc10b21
--- /dev/null
+++ b/pkgs/applications/editors/kakoune/darwin-wcwidth.patch
@@ -0,0 +1,59 @@
+diff --git a/src/highlighters.cc b/src/highlighters.cc
+--- a/src/highlighters.cc
++++ b/src/highlighters.cc
+@@ -1318,7 +1318,7 @@ void expand_unprintable(HighlightContext context, DisplayBuffer& display_buffer,
+             {
+                 auto next = it;
+                 Codepoint cp = utf8::read_codepoint(next, end);
+-                if (cp != '\n' and (cp < ' ' or cp > '~') and not iswprint((wchar_t)cp))
++                if (cp != '\n' and (cp < ' ' or cp > '~') and not kak_iswprint((wchar_t)cp))
+                 {
+                     if (ByteCount pos(it - line_data); pos != begin.column)
+                         atom_it = ++line.split(atom_it, {begin.line, pos});
+diff --git a/src/unicode.hh b/src/unicode.hh
+--- a/src/unicode.hh
++++ b/src/unicode.hh
+@@ -7,6 +7,34 @@
+ #include "array_view.hh"
+ #include "units.hh"
+
++#ifdef __APPLE__
++// macOS libc has outdated Unicode tables causing wcwidth() to return -1
++// for modern emoji. Use termux/wcwidth (Unicode 15) instead.
++// See: https://github.com/mawww/kakoune/issues/3059
++extern "C" int mk_wcwidth(wchar_t ucs);
++#define kak_wcwidth mk_wcwidth
++
++// musl-style iswprint - more permissive than macOS libc.
++// Considers all legal Unicode codepoints as printable except for:
++// - C0 and C1 control characters
++// - U+2028 and U+2029 (line/para break)
++// - U+FFF9 through U+FFFB (interlinear annotation controls)
++inline int kak_iswprint(wint_t wc) noexcept
++{
++    if (wc < 0xffU)
++        return (wc + 1 & 0x7f) >= 0x21;
++    if (wc < 0x2028U || wc - 0x202aU < 0xd800 - 0x202a || wc - 0xe000U < 0xfff9 - 0xe000)
++        return 1;
++    if (wc - 0xfffcU > 0x10ffff - 0xfffc || (wc & 0xfffe) == 0xfffe)
++        return 0;
++    return 1;
++}
++#else
++// On other platforms, use system functions
++#define kak_wcwidth wcwidth
++#define kak_iswprint iswprint
++#endif
++
+ namespace Kakoune
+ {
+
+@@ -103,7 +131,7 @@ inline bool is_identifier(Codepoint c) noexcept
+ {
+     if (c == '\n')
+         return 1;
+-    const auto width = wcwidth((wchar_t)c);
++    const auto width = kak_wcwidth((wchar_t)c);
+     return width >= 0 ? width : 1;
+ }
+
diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
index edf2820fadda..5724e2b71cba 100644
--- a/pkgs/applications/editors/kakoune/default.nix
+++ b/pkgs/applications/editors/kakoune/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,6 +15,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AJvh6NVFpbPsyzfeii/5muE+i4TwfxhwhDVgMLYOJCM=";
   };
 
+  # On Darwin, bundle termux/wcwidth for proper Unicode 15 emoji support.
+  # macOS libc has outdated Unicode tables causing wcwidth() to return -1
+  # for modern emoji, resulting in display corruption.
+  # See: https://github.com/mawww/kakoune/issues/3059
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin-wcwidth.patch ];
+
+  wcwidth = fetchurl {
+    url = "https://raw.githubusercontent.com/termux/wcwidth/911263c514237997c9c590517672c6ea729388dc/wcwidth.c";
+    hash = "sha256-AMo/+xE6Kju6tK8OK5RaLT44/GFH/YfnGTcK6mqybCU=";
+  };
+
   makeFlags = [
     "debug=no"
     "PREFIX=${placeholder "out"}"
@@ -21,11 +33,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     echo "v${finalAttrs.version}" >.version
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Add termux wcwidth for Unicode 15 emoji support
+    cp ${finalAttrs.wcwidth} src/wcwidth.c
   '';
 
   enableParallelBuilding = true;
   preBuild = ''
     appendToVar makeFlags "CXX=$CXX"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Compile wcwidth.c with function renamed to mk_wcwidth
+    $CC -c -o src/wcwidth.o src/wcwidth.c -Dwcwidth=mk_wcwidth
+    appendToVar makeFlags "LDFLAGS=src/wcwidth.o"
   '';
 
   doInstallCheck = true;
