From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] murmur: Add support for PostgreSQL and MySQL / MariaDB databases
Date: Mon, 02 Mar 2026 20:05:50 +0000
Message-ID: <495932.patch.93ea14bb3333@nixpkgs.nixlore.dev>
In-Reply-To: <495932@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932/commits/93ea14bb33334fb99fdf92be4979f806f9fef943
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 5f663f082828..673ed7a1bc3f 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -37,8 +37,11 @@
   nlohmann_json,
   xar,
   makeBinaryWrapper,
+  postgresql,
   spdlog,
   utfcpp,
+  serverMysqlSupport ? false,
+  serverPostgresqlSupport ? true,
   serverSqliteSupport ? true,
 }:
 
@@ -204,8 +207,8 @@ let
       cmakeFlags = [
         "-D client=OFF"
         (lib.cmakeBool "ice" iceSupport)
-        (lib.cmakeBool "enable-mysql" false)
-        (lib.cmakeBool "enable-postgresql" false)
+        (lib.cmakeBool "enable-mysql" serverMysqlSupport)
+        (lib.cmakeBool "enable-postgresql" serverPostgresqlSupport)
         (lib.cmakeBool "enable-sqlite" serverSqliteSupport)
       ]
       ++ lib.optionals iceSupport [
@@ -213,7 +216,11 @@ let
         "-D Ice_SLICE_DIR=${lib.getDev zeroc-ice}/share/ice/slice"
       ];
 
-      buildInputs = [ libcap ] ++ lib.optional iceSupport zeroc-ice;
+      buildInputs = [
+        libcap
+      ]
+      ++ lib.optional iceSupport zeroc-ice
+      ++ lib.optional serverPostgresqlSupport postgresql;
     } source;
 
   overlay =
