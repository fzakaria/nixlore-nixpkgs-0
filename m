From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] mariadb.{client,server}: enable strictDeps, structuredAttrs, use gitMinimal
Date: Thu, 05 Feb 2026 16:51:36 +0000
Message-ID: <487343.patch.44f3ff5242d3@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/44f3ff5242d307f0b24dd7e2877a3ed6eb5f8d97
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git had to be moved to nativeBuildInputs but gitMinimal seems to be enough.

bashNonInteractive is needed to patch various shebangs.
---
 pkgs/servers/sql/mariadb/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 126a521dee83..f3837cb54eed 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -18,6 +18,7 @@ let
       makeWrapper,
       pkg-config,
       # Common components
+      bashNonInteractive,
       curl,
       libiconv,
       ncurses,
@@ -52,7 +53,7 @@ let
       libsodium,
       msgpack-cxx,
       zeromq,
-      git,
+      gitMinimal,
       withStorageRocks ? true,
       withEmbedded ? false,
       withNuma ? false,
@@ -80,6 +81,9 @@ let
           inherit hash;
         };
 
+        strictDeps = true;
+        __structuredAttrs = true;
+
         outputs = [
           "out"
           "man"
@@ -112,7 +116,12 @@ let
           perl
           libedit
         ]
-        ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ jemalloc ];
+        ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+          jemalloc
+        ]
+        ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
+          bashNonInteractive
+        ];
 
         prePatch = ''
           sed -i 's,[^"]*/var/log,/var/log,g' storage/mroonga/vendor/groonga/CMakeLists.txt
@@ -279,6 +288,7 @@ let
           bison
           boost.dev
           flex
+          gitMinimal
         ];
 
         buildInputs =
@@ -294,7 +304,6 @@ let
             judy
             libevent
             libxml2
-            git
           ]
           ++ lib.optional withNuma numactl
           ++ lib.optionals stdenv.hostPlatform.isLinux [ linux-pam ]
