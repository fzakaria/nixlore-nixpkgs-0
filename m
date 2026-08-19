From: "Dan Paulat" <dpaulat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercell-wx: fix build
Date: Wed, 19 Aug 2026 02:33:53 +0000
Message-ID: <554155.patch.249226c85016@nixpkgs.nixlore.dev>
In-Reply-To: <554155@nixpkgs.nixlore.dev>
References: <554155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554155/commits/249226c8501632085bd7d8cb7de582b3b215fb5d
X-GitHub-Login: dpaulat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dependency changed breaking transitive include resulting in a
build failure. This change patches zip_stream_writer.cpp to explicitly
include <cstring> so std::memcpy is properly resolved.
---
 pkgs/by-name/su/supercell-wx/package.nix             |  1 +
 .../su/supercell-wx/patches/memcpy-cstring.patch     | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/su/supercell-wx/patches/memcpy-cstring.patch

diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 8c530536e06e..e54c68693016 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -92,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/explicit-link-aws-crt.patch # fix missing symbols from aws-crt-cpp
     # }}}
     ./patches/boost-1.89-compat.patch
+    ./patches/memcpy-cstring.patch
   ];
 
   # This also may be submitted upstream to maplibre-native-qt, which is currently vendored
diff --git a/pkgs/by-name/su/supercell-wx/patches/memcpy-cstring.patch b/pkgs/by-name/su/supercell-wx/patches/memcpy-cstring.patch
new file mode 100644
index 000000000000..1804e36f115f
--- /dev/null
+++ b/pkgs/by-name/su/supercell-wx/patches/memcpy-cstring.patch
@@ -0,0 +1,12 @@
+diff --git a/wxdata/source/scwx/zip/zip_stream_writer.cpp b/wxdata/source/scwx/zip/zip_stream_writer.cpp
+index 3822ea20..a455f63b 100644
+--- a/wxdata/source/scwx/zip/zip_stream_writer.cpp
++++ b/wxdata/source/scwx/zip/zip_stream_writer.cpp
+@@ -2,6 +2,7 @@
+ #include <scwx/util/logger.hpp>
+ 
+ #include <cstdlib>
++#include <cstring>
+ #include <fstream>
+ 
+ #include <zip.h>
