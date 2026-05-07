From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dragmap: drop
Date: Thu, 07 May 2026 07:57:24 +0000
Message-ID: <517580.patch.da9b25ffb517@nixpkgs.nixlore.dev>
In-Reply-To: <517580@nixpkgs.nixlore.dev>
References: <517580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517580/commits/da9b25ffb5176e0167e9095b1a3e99d58eb59a26
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dr/dragmap/boost-iterator-range.patch     | 12 ---
 pkgs/by-name/dr/dragmap/cstdint.patch         | 60 ---------------
 pkgs/by-name/dr/dragmap/package.nix           | 74 -------------------
 pkgs/by-name/dr/dragmap/stdio-pclose.patch    | 12 ---
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 1 insertion(+), 158 deletions(-)
 delete mode 100644 pkgs/by-name/dr/dragmap/boost-iterator-range.patch
 delete mode 100644 pkgs/by-name/dr/dragmap/cstdint.patch
 delete mode 100644 pkgs/by-name/dr/dragmap/package.nix
 delete mode 100644 pkgs/by-name/dr/dragmap/stdio-pclose.patch

diff --git a/pkgs/by-name/dr/dragmap/boost-iterator-range.patch b/pkgs/by-name/dr/dragmap/boost-iterator-range.patch
deleted file mode 100644
index bd70eab43f49..000000000000
--- a/pkgs/by-name/dr/dragmap/boost-iterator-range.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/lib/map/Mapper.cpp b/src/lib/map/Mapper.cpp
-index 6eaa2c5..781988c 100644
---- a/src/lib/map/Mapper.cpp
-+++ b/src/lib/map/Mapper.cpp
-@@ -22,6 +22,7 @@
- //#include "common/Crc32Hw.hpp"
- #include "common/DragenLogger.hpp"
- #include "map/Mapper.hpp"
-+#include <boost/range/iterator_range.hpp>
- 
- namespace dragenos {
- namespace map {
diff --git a/pkgs/by-name/dr/dragmap/cstdint.patch b/pkgs/by-name/dr/dragmap/cstdint.patch
deleted file mode 100644
index b9b0721173d7..000000000000
--- a/pkgs/by-name/dr/dragmap/cstdint.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-diff --git a/src/include/map/SeedPosition.hpp b/src/include/map/SeedPosition.hpp
-index 30a7d47..c05af16 100644
---- a/src/include/map/SeedPosition.hpp
-+++ b/src/include/map/SeedPosition.hpp
-@@ -16,6 +16,7 @@
- #define MAP_SEED_POSITION_HPP
- 
- #include <ostream>
-+#include <cstdint>
- 
- #include "sequences/Seed.hpp"
- 
-diff --git a/src/include/sequences/Read.hpp b/src/include/sequences/Read.hpp
-index 460c1cb..c7ff619 100644
---- a/src/include/sequences/Read.hpp
-+++ b/src/include/sequences/Read.hpp
-@@ -16,6 +16,7 @@
- #define SEQUENCES_READ_HPP
- 
- #include <iostream>
-+#include <cstdint>
- #include <string>
- #include <vector>
- 
-diff --git a/src/include/sequences/Seed.hpp b/src/include/sequences/Seed.hpp
-index a242153..dd4d23b 100644
---- a/src/include/sequences/Seed.hpp
-+++ b/src/include/sequences/Seed.hpp
-@@ -16,6 +16,7 @@
- #define SEQUENCES_SEED_HPP
- 
- #include <ostream>
-+#include <cstdint>
- #include <vector>
- 
- #include "sequences/Read.hpp"
-diff --git a/src/lib/sequences/tests/unit/CrcHasherMocks.hpp b/src/lib/sequences/tests/unit/CrcHasherMocks.hpp
-index 1866be7..5d9b7d7 100644
---- a/src/lib/sequences/tests/unit/CrcHasherMocks.hpp
-+++ b/src/lib/sequences/tests/unit/CrcHasherMocks.hpp
-@@ -2,6 +2,7 @@
- 
- #include <array>
- #include <cassert>
-+#include <cstdint>
- #include <cstdlib>
- #include <string>
- 
-diff --git a/stubs/dragen/src/host/dragen_api/read_group_list.hpp b/stubs/dragen/src/host/dragen_api/read_group_list.hpp
-index eefb9ae..623a77f 100644
---- a/stubs/dragen/src/host/dragen_api/read_group_list.hpp
-+++ b/stubs/dragen/src/host/dragen_api/read_group_list.hpp
-@@ -14,6 +14,7 @@
- #define __READ_GROUP_LIST_HPP__
- 
- #include "dragen_exception.hpp"
-+#include <cstdint>
- class ReadGroupList {
- public:
-   const std::string &getReadGroupName(const uint16_t idx) const {
diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
deleted file mode 100644
index 08d2654119a1..000000000000
--- a/pkgs/by-name/dr/dragmap/package.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  boost,
-  gtest,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dragmap";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "Illumina";
-    repo = "DRAGMAP";
-    tag = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-f1jsOErriS1I/iUS4CzJ3+Dz8SMUve/ccb3KaE+L7U8=";
-  };
-
-  nativebuildInputs = [ boost ];
-  buildInputs = [
-    gtest
-    zlib
-  ];
-
-  patches = [
-    # pclose is called on a NULL value. This is no longer allowed since
-    #  https://github.com/bminor/glibc/commit/64b1a44183a3094672ed304532bedb9acc707554
-    ./stdio-pclose.patch
-
-    # Add missing include cstdint.  Upstream does not accept PR. Issue opened at
-    # https://github.com/Illumina/DRAGMAP/issues/63
-    ./cstdint.patch
-
-    # Missing import in Mapper.cpp
-    # Issue opened upstream https://github.com/Illumina/DRAGMAP/pull/66
-    ./boost-iterator-range.patch
-  ];
-
-  env = {
-    GTEST_INCLUDEDIR = "${gtest.dev}/include";
-    CPPFLAGS = "-I ${boost.dev}/include";
-    LDFLAGS = "-L ${boost.out}/lib";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp build/release/dragen-os $out/bin/
-
-    runHook postInstall
-  '';
-
-  # Tests are launched by default from makefile
-  doCheck = false;
-
-  meta = {
-    description = "Open Source version of Dragen mapper for genomics";
-    mainProgram = "dragen-os";
-    longDescription = ''
-      DRAGMAP is an open-source software implementation of the DRAGEN mapper,
-      which the Illumina team created to procude the same results as their
-      proprietary DRAGEN hardware.
-    '';
-    homepage = "https://github.com/Illumina/DRAGMAP";
-    changelog = "https://github.com/Illumina/DRAGMAP/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl3;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ apraga ];
-  };
-})
diff --git a/pkgs/by-name/dr/dragmap/stdio-pclose.patch b/pkgs/by-name/dr/dragmap/stdio-pclose.patch
deleted file mode 100644
index 74e8d57e9fa5..000000000000
--- a/pkgs/by-name/dr/dragmap/stdio-pclose.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/stubs/dragen/src/host/infra/linux/infra_linux_utils.cpp b/stubs/dragen/src/host/infra/linux/infra_linux_utils.cpp
-index cd02cd4..c26e9cf 100644
---- a/stubs/dragen/src/host/infra/linux/infra_linux_utils.cpp
-+++ b/stubs/dragen/src/host/infra/linux/infra_linux_utils.cpp
-@@ -57,7 +57,6 @@ int GetDmiValue(const std::string& label, std::string& value)
-   FILE* dmiOutput = popen("sudo /usr/sbin/dmidecode -t 2", "r");
-   if (dmiOutput == NULL) {
-     perror("dmidecode popen");
--    pclose(dmiOutput);
-     return -1;
-   }
- 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b99ec6ad47d5..ef5ac89fdce6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -631,6 +631,7 @@ mapAliases {
   dotnetfx40 = throw "'dotnetfx40' has been removed because it was unmaintained in Nixpkgs"; # Added 2026-01-27
   dotty = throw "'dotty' has been renamed to/replaced by 'scala_3'"; # Converted to throw 2025-10-27
   dovecot_fts_xapian = throw "'dovecot_fts_xapian' has been removed because it was unmaintained in Nixpkgs. Consider using dovecot-fts-flatcurve instead"; # Added 2025-08-16
+  dragmap = throw "'dragmap' has been removed as it is archived upstream"; # Added 2026-05-07
   dsd = throw "dsd has been removed, as it was broken and lack of upstream maintenance"; # Added 2025-08-25
   dtv-scan-tables_linuxtv = throw "'dtv-scan-tables_linuxtv' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   dtv-scan-tables_tvheadend = throw "'dtv-scan-tables_tvheadend' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
