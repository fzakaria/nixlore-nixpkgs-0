From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpp-netlib: drop
Date: Tue, 25 Aug 2026 00:03:10 +0000
Message-ID: <556256.patch.969d76611b81@nixpkgs.nixlore.dev>
In-Reply-To: <556256@nixpkgs.nixlore.dev>
References: <556256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556256/commits/969d76611b81be00aed5d6d4ef9c382f54fc91d6
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cpp-netlib is unmaintained in both nixpkgs and upstream (last commit
september 2023). it requires us to pin several old versions, such as
llvm/clang 18 and boost 1.86. most of the changes in nixpkgs in recent
years have been treewides and zhf-style changes. this is not likely to
be sustainable going forward, and since it's a leaf, let's simply drop
this and avoid the trouble.
---
 .../0001-Compatibility-with-boost-1.83.patch  | 33 ----------
 pkgs/by-name/cp/cpp-netlib/package.nix        | 62 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 95 deletions(-)
 delete mode 100644 pkgs/by-name/cp/cpp-netlib/0001-Compatibility-with-boost-1.83.patch
 delete mode 100644 pkgs/by-name/cp/cpp-netlib/package.nix

diff --git a/pkgs/by-name/cp/cpp-netlib/0001-Compatibility-with-boost-1.83.patch b/pkgs/by-name/cp/cpp-netlib/0001-Compatibility-with-boost-1.83.patch
deleted file mode 100644
index 2c860aaba4f7..000000000000
--- a/pkgs/by-name/cp/cpp-netlib/0001-Compatibility-with-boost-1.83.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 8be99f5972826c25378bccb9fbd7291623c7b2a7 Mon Sep 17 00:00:00 2001
-From: Moraxyc <i@qaq.li>
-Date: Fri, 9 May 2025 13:39:17 +0800
-Subject: [PATCH] Compatibility with boost 1.83
-
----
- boost/network/protocol/http/server/impl/parsers.ipp | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/boost/network/protocol/http/server/impl/parsers.ipp b/boost/network/protocol/http/server/impl/parsers.ipp
-index c31e60e..3272c2f 100755
---- a/boost/network/protocol/http/server/impl/parsers.ipp
-+++ b/boost/network/protocol/http/server/impl/parsers.ipp
-@@ -13,6 +13,7 @@
- #include <tuple>
- #include <boost/fusion/include/std_tuple.hpp>
- #include <boost/network/protocol/http/message/header.hpp>
-+#include <boost/regex/pending/unicode_iterator.hpp>
- 
- #ifdef BOOST_NETWORK_NO_LIB
- #ifndef BOOST_NETWORK_INLINE
-@@ -32,7 +33,7 @@ typedef std::basic_string<uint32_t> u32_string;
- template <>  // <typename Attrib, typename T, typename Enable>
- struct assign_to_container_from_value<std::string, u32_string, void> {
-   static void call(u32_string const& val, std::string& attr) {
--    u32_to_u8_iterator<u32_string::const_iterator> begin = val.begin(),
-+    boost::u32_to_u8_iterator<u32_string::const_iterator> begin = val.begin(),
-                                                    end = val.end();
-     for (; begin != end; ++begin) attr += *begin;
-   }
--- 
-2.48.1
-
diff --git a/pkgs/by-name/cp/cpp-netlib/package.nix b/pkgs/by-name/cp/cpp-netlib/package.nix
deleted file mode 100644
index 665f240c54cd..000000000000
--- a/pkgs/by-name/cp/cpp-netlib/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  boost186,
-  openssl,
-  llvmPackages_18,
-}:
-let
-  # std::char_traits has been removed
-  stdenvForCppNetlib = if stdenv.hostPlatform.isDarwin then llvmPackages_18.stdenv else stdenv;
-in
-stdenvForCppNetlib.mkDerivation rec {
-  pname = "cpp-netlib";
-  version = "0.13.0-final";
-
-  src = fetchFromGitHub {
-    owner = "cpp-netlib";
-    repo = "cpp-netlib";
-    tag = "cpp-netlib-${version}";
-    sha256 = "18782sz7aggsl66b4mmi1i0ijwa76iww337fi9sygnplz2hs03a3";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    # 'u32_to_u8_iterator' was not declared
-    ./0001-Compatibility-with-boost-1.83.patch
-  ];
-
-  # CMake 2.8 is deprecated and is no longer supported by CMake > 4
-  # https://github.com/NixOS/nixpkgs/issues/445447
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "cmake_minimum_required(VERSION 2.8)" \
-      "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    # io_service.hpp has been removed in boost 1.87+
-    boost186
-    openssl
-  ];
-
-  cmakeFlags = [
-    "-DCPP-NETLIB_BUILD_SHARED_LIBS=ON"
-    # fatal error: 'boost/asio/stream_socket_service.hpp' file not found
-    "-DCPP-NETLIB_BUILD_EXAMPLES=OFF"
-    "-DCPP-NETLIB_BUILD_TESTS=OFF"
-  ];
-
-  # Most tests make network GET requests to various websites
-  doCheck = false;
-
-  meta = {
-    description = "Collection of open-source libraries for high level network programming";
-    homepage = "https://cpp-netlib.org";
-    license = lib.licenses.boost;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d39835dec229..092e2f61a55e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -610,6 +610,7 @@ mapAliases {
   cotton = throw "'cotton' has been removed since it is vulnerable to CVE-2025-62518 and upstream is unmaintained"; # Added 2025-10-26
   cpp2a-kernel = cpp20-kernel; # Added 2026-06-30, xeus-cling removed in favour of xeus-cpp
   cpp-ipfs-api = throw "'cpp-ipfs-api' has been renamed to/replaced by 'cpp-ipfs-http-client'"; # Converted to throw 2025-10-27
+  cpp-netlib = throw "'cpp-netlib' has been removed as it was unmaintained uptream and relied on several outdated versions of dependencies."; # Added 2026-08-25
   cpr = warnAlias "'cpr' has been renamed to/replaced by 'libcpr'" libcpr; # Added 2025-11-17
   cqrlog = throw "'cqrlog' was removed due to lack of maintenance and relying on gtk2"; # Added 2025-12-02
   crabfit-api = throw "'crabfit-api' has been removed because it is unmaintained upstream and insecure."; # Added 2025-11-29
