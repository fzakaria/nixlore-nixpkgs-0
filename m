From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] opensaml-cpp: 3.0.1 -> 3.3.1
Date: Mon, 03 Nov 2025 14:04:18 +0000
Message-ID: <458110.patch.7016214a3774@nixpkgs.nixlore.dev>
In-Reply-To: <458110@nixpkgs.nixlore.dev>
References: <458110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458110/commits/7016214a3774f4cfafbb45d5bf24540f7b0f99cc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opensaml-cpp/fix-boost-detection.patch | 14 +++++++++
 pkgs/by-name/op/opensaml-cpp/package.nix      | 29 +++++++++++--------
 2 files changed, 31 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/op/opensaml-cpp/fix-boost-detection.patch

diff --git a/pkgs/by-name/op/opensaml-cpp/fix-boost-detection.patch b/pkgs/by-name/op/opensaml-cpp/fix-boost-detection.patch
new file mode 100644
index 000000000000..19566efad2d4
--- /dev/null
+++ b/pkgs/by-name/op/opensaml-cpp/fix-boost-detection.patch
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
diff --git a/pkgs/by-name/op/opensaml-cpp/package.nix b/pkgs/by-name/op/opensaml-cpp/package.nix
index 6bbe4f57d718..aa94eecffc4d 100644
--- a/pkgs/by-name/op/opensaml-cpp/package.nix
+++ b/pkgs/by-name/op/opensaml-cpp/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchurl,
   autoreconfHook,
   pkg-config,
   boost,
@@ -13,16 +13,17 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opensaml-cpp";
-  version = "3.0.1";
+  version = "3.3.1";
 
-  src = fetchgit {
-    url = "https://git.shibboleth.net/git/cpp-opensaml.git";
-    rev = version;
-    sha256 = "0ms3sqmwqkrqb92d7jy2hqwnz5yd7cbrz73n321jik0jilrwl5w8";
+  src = fetchurl {
+    url = "https://shibboleth.net/downloads/c++-opensaml/${finalAttrs.version}/opensaml-${finalAttrs.version}.tar.gz";
+    hash = "sha256-nQcW1S1PFOU7GxneSZOH4iNe+BFej+yhuhKk4v1Q0EY=";
   };
 
+  patches = [ ./fix-boost-detection.patch ]; # Fix Boost include path detection
+
   buildInputs = [
     boost
     openssl
@@ -37,18 +38,22 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  preConfigure = ''
+    export boost="${boost}"
+  '';
+
   configureFlags = [ "--with-xmltooling=${xml-tooling-c}" ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-std=c++14";
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
-    homepage = "https://shibboleth.net/products/opensaml-cpp.html";
+  meta = {
+    homepage = "https://shibboleth.atlassian.net/wiki/spaces/SP3/pages/2067398807/OpenSAML-C";
     description = "Low-level library written in C++ that provides support for producing and consuming SAML messages";
     mainProgram = "samlsign";
-    platforms = platforms.unix;
-    license = licenses.asl20;
+    platforms = lib.platforms.unix;
+    license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
