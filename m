From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixODBCDrivers.mariadb: fix build with gcc15
Date: Tue, 02 Dec 2025 06:11:19 +0000
Message-ID: <467031.patch.257a65e31ca0@nixpkgs.nixlore.dev>
In-Reply-To: <467031@nixpkgs.nixlore.dev>
References: <467031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467031/commits/257a65e31ca01e160b44d896ce700dc010a05a36
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from merged upstream PR that adds missing `#include <cstdint>`
https://www.github.com/mariadb-corporation/mariadb-connector-odbc/pull/63
https://github.com/mariadb-corporation/mariadb-connector-odbc/commit/a3ced654db2ef93de0a818f2d66171f6084e5f2d

Fixes build failure with gcc15:
```
/build/source/driver/class/ColumnDefinition.h:55:10: error: 'uint8_t'
does not name a type
   55 |   static uint8_t maxCharlen[];
      |          ^~~~~~~
/build/source/driver/class/ColumnDefinition.h:30:1: note: 'uint8_t' is
defined in header '<cstdint>'; this is probably fixable by adding
'#include <cstdint>'
   29 | #include "SQLString.h"
  +++ |+#include <cstdint>
   30 |
/build/source/driver/interface/CmdInformation.h:35:15: error: 'int64_t'
was not declared in this scope
   35 |   std::vector<int64_t> batchRes;
      |               ^~~~~~~
/build/source/driver/interface/CmdInformation.h:26:1: note: 'int64_t' is
defined in header '<cstdint>'; this is probably fixable by adding
'#include <cstdint>'
   25 | #include <memory>
  +++ |+#include <cstdint>
   26 |
```
---
 pkgs/development/libraries/unixODBCDrivers/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 9c6b657d0ee2..1cc6d281895d 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -61,6 +61,14 @@
       ./mariadb-connector-odbc-unistd.patch
 
       ./mariadb-connector-odbc-musl.patch
+
+      # Fix build with gcc15
+      # https://github.com/mariadb-corporation/mariadb-connector-odbc/pull/63
+      (fetchpatch {
+        name = "mariadb-connector-odbc-add-include-cstdint-gcc15.patch";
+        url = "https://github.com/mariadb-corporation/mariadb-connector-odbc/commit/a3ced654db2ef93de0a818f2d66171f6084e5f2d.patch";
+        hash = "sha256-GZITSryfRdAgNxZehasoBModGNZo575Dd5aokwNWzpY=";
+      })
     ];
 
     nativeBuildInputs = [ cmake ];
