From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cpython: allow overriding all optional deps independent of withMinimalDeps
Date: Tue, 29 Sep 2026 03:55:17 +0000
Message-ID: <568107.patch.634097b9af5b@nixpkgs.nixlore.dev>
In-Reply-To: <568107@nixpkgs.nixlore.dev>
References: <568107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568107/commits/634097b9af5b2bcfa34cb69de2cbb1f79cf4c2fa
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10bf4604cfac7bfcc18f68b319bf1bb0597ecdb1)
---
 .../interpreters/python/cpython/default.nix   | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index d237da1b5a65..7847d83ec827 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -16,20 +16,26 @@
   withMinimalDeps ? false,
 
   # runtime dependencies
+  withBzip2 ? !withMinimalDeps,
   bzip2,
   withExpat ? !withMinimalDeps,
   expat,
+  withLibffi ? !withMinimalDeps,
   libffi,
+  withLibuuid ? !withMinimalDeps,
   libuuid,
   libxcrypt,
   withMpdecimal ? !withMinimalDeps,
   mpdecimal,
+  withNcurses ? !withMinimalDeps,
   ncurses,
   withOpenssl ? !withMinimalDeps,
   openssl,
   withSqlite ? !withMinimalDeps,
   sqlite,
+  withLzma ? !withMinimalDeps,
   xz,
+  withZlib ? !withMinimalDeps,
   zlib,
   withZstd ? !withMinimalDeps,
   zstd,
@@ -269,13 +275,23 @@ let
       ];
 
   buildInputs = lib.filter (p: p != null) (
-    optionals (!withMinimalDeps) [
+    optionals withZlib [
+      zlib
+    ]
+    ++ optionals withBzip2 [
       bzip2
+    ]
+    ++ optionals withLzma [
+      xz
+    ]
+    ++ optionals withLibffi [
       libffi
+    ]
+    ++ optionals withLibuuid [
       libuuid
+    ]
+    ++ optionals withNcurses [
       ncurses
-      xz
-      zlib
     ]
     ++ optionals withLibxcrypt [
       libxcrypt
