From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] shibboleth-sp: 3.0.4.1 -> 3.5.1
Date: Mon, 03 Nov 2025 14:04:20 +0000
Message-ID: <458110.patch.50d40f7b820f@nixpkgs.nixlore.dev>
In-Reply-To: <458110@nixpkgs.nixlore.dev>
References: <458110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458110/commits/50d40f7b820f6f2a715c4d8f2d7211f85417aee6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../shibboleth-sp/fix-boost-detection.patch   | 14 ++++++
 pkgs/by-name/sh/shibboleth-sp/package.nix     | 48 +++++++------------
 2 files changed, 30 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/sh/shibboleth-sp/fix-boost-detection.patch

diff --git a/pkgs/by-name/sh/shibboleth-sp/fix-boost-detection.patch b/pkgs/by-name/sh/shibboleth-sp/fix-boost-detection.patch
new file mode 100644
index 000000000000..19566efad2d4
--- /dev/null
+++ b/pkgs/by-name/sh/shibboleth-sp/fix-boost-detection.patch
@@ -0,0 +1,14 @@
+--- a/m4/boost.m4
++++ b/m4/boost.m4
+@@ -203,6 +203,11 @@
+       fi
+     done
+     done
++
++if test "x$boost" != x && test x"$boost_cv_inc_path" = xno ; then
++  boost_cv_inc_path="$boost/include"
++fi
++
+ AC_LANG_POP([C++])dnl
+     ])
+     case $boost_cv_inc_path in #(
diff --git a/pkgs/by-name/sh/shibboleth-sp/package.nix b/pkgs/by-name/sh/shibboleth-sp/package.nix
index f591d69d726d..a7a9f78caf07 100644
--- a/pkgs/by-name/sh/shibboleth-sp/package.nix
+++ b/pkgs/by-name/sh/shibboleth-sp/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   stdenv,
-  fetchgit,
-  fetchpatch,
+  fetchurl,
   autoreconfHook,
   boost,
   fcgi,
@@ -15,35 +14,16 @@
   xml-tooling-c,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "shibboleth-sp";
-  version = "3.0.4.1";
+  version = "3.5.1";
 
-  src = fetchgit {
-    url = "https://git.shibboleth.net/git/cpp-sp.git";
-    rev = version;
-    sha256 = "1qb4dbz5gk10b9w1rf6f4vv7c2wb3a8bfzif6yiaq96ilqad7gdr";
+  src = fetchurl {
+    url = "https://shibboleth.net/downloads/service-provider/${finalAttrs.version}/shibboleth-sp-${finalAttrs.version}.tar.gz";
+    hash = "sha256-KOm+X4jlAPCfH2CkRj7PUh56skByShJzhze4h8lJPKs=";
   };
 
-  # Upgrade to Clang 19 (and thereby LLVM19) causes `std::char_traits` to now be present,
-  # making `char_traits` references ambiguous due to both `std` and `xmltooling` exporting this symbol,
-  # and the file in question uses both `using namespace std;` and `using namespace xmltooling;`
-  # The patches below result in `xmltooling` being removed.
-  # As `char_traits` is a compile time construct, no runtime repercussions can stem from this.
-  # See https://shibboleth.atlassian.net/browse/SSPCPP-998 for a related discussion.
-  patches = lib.optionals (stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "19") [
-    (fetchpatch {
-      name = "char-traits-ambig-1";
-      url = "https://git.shibboleth.net/view/?p=cpp-sp.git;a=blobdiff_plain;f=shibsp/util/IPRange.cpp;h=532cf9e94c915667c091d127c696979f63939eb5;hp=d6f00bc36ea25997817a2308314bcdbea572936f;hb=49cd05fa6d9935a45069fa555db7a26ca77d23db;hpb=293ff2ab6454b0946b3b03719efa132bff461f1f";
-      hash = "sha256-ZF0jsZJoHaxaPPjVbT6Wlq+wjyPQLTnEKcUxONji/hE=";
-    })
-
-    (fetchpatch {
-      name = "char-traits-ambig-2";
-      url = "https://git.shibboleth.net/view/?p=cpp-sp.git;a=blobdiff_plain;f=shibsp/util/IPRange.cpp;h=da954870eb03c7cd054ecc5c52a6c1f011787760;hp=354010d5f5e533262cb385ea16756df53fe0c241;hb=793663a67aaa4e9a4aa9172728d924f8cec45cf6;hpb=a43814935030930c49b7a08f5515b861906525c7";
-      hash = "sha256-4iGwCGpGwAkriOwQmh5AgvHLX1o39NuQ2l4sAJbD2bc=";
-    })
-  ];
+  patches = [ ./fix-boost-detection.patch ]; # Fix Boost include path detection
 
   nativeBuildInputs = [
     autoreconfHook
@@ -60,6 +40,10 @@ stdenv.mkDerivation rec {
     xml-tooling-c
   ];
 
+  preConfigure = ''
+    export boost="${boost}"
+  '';
+
   configureFlags = [
     "--without-apxs"
     "--with-xmltooling=${xml-tooling-c}"
@@ -70,11 +54,11 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
-    homepage = "https://shibboleth.net/products/service-provider.html";
+  meta = {
+    homepage = "https://shibboleth.atlassian.net/wiki/spaces/SP3/overview";
     description = "Enables SSO and Federation web applications written with any programming language or framework";
-    platforms = platforms.unix;
-    license = licenses.asl20;
+    platforms = lib.platforms.unix;
+    license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
