From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.omnigres: fix build with cmake4
Date: Sat, 03 Jan 2026 18:38:44 +0000
Message-ID: <476671.patch.738a650ff524@nixpkgs.nixlore.dev>
In-Reply-To: <476671@nixpkgs.nixlore.dev>
References: <476671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476671/commits/738a650ff5247cfbc090df97e64a0b5c70ccd885
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/omnigres.nix | 33 ++++++++++++++------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
index f622001c4d18..5564d58afe0e 100644
--- a/pkgs/servers/sql/postgresql/ext/omnigres.nix
+++ b/pkgs/servers/sql/postgresql/ext/omnigres.nix
@@ -30,15 +30,30 @@ postgresqlBuildExtension (finalAttrs: {
     hash = "sha256-RrdtUtrs0Mh1VyMbF89qJhr2fnCVcQy2l1/85/mJ/4Y=";
   };
 
-  # This matches postInstall of PostgreSQL's generic.nix, which does this for the PGXS Makefile.
-  # Since omnigres uses a CMake file, which tries to replicate the things that PGXS does, we need
-  # to apply the same fix for darwin.
-  # The reason we need to do this is, because PG_BINARY will point at the postgres wrapper of
-  # postgresql.withPackages, which does not contain the same symbols as the original file, ofc.
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace "cmake/PostgreSQLExtension.cmake" \
-      --replace-fail '-bundle_loader ''${PG_BINARY}' "-bundle_loader ${postgresql}/bin/postgres"
-  '';
+  postPatch = ''
+    substituteInPlace deps/libfyaml/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace deps/STC/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace deps/wslay/{,lib/}CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace deps/h2o/CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace deps/uriparser/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.3)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace deps/metalang99/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0.2)" "cmake_minimum_required(VERSION 3.10)"
+  ''
+  +
+    # This matches postInstall of PostgreSQL's generic.nix, which does this for the PGXS Makefile.
+    # Since omnigres uses a CMake file, which tries to replicate the things that PGXS does, we need
+    # to apply the same fix for darwin.
+    # The reason we need to do this is, because PG_BINARY will point at the postgres wrapper of
+    # postgresql.withPackages, which does not contain the same symbols as the original file, ofc.
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace "cmake/PostgreSQLExtension.cmake" \
+        --replace-fail '-bundle_loader ''${PG_BINARY}' "-bundle_loader ${postgresql}/bin/postgres"
+    '';
 
   strictDeps = true;
 
