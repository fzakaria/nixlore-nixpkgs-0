From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] osrm-backend: 26.4.1 -> 26.6.0
Date: Sat, 18 Apr 2026 14:41:53 +0000
Message-ID: <511163.patch.8d68f682a0ed@nixpkgs.nixlore.dev>
In-Reply-To: <511163@nixpkgs.nixlore.dev>
References: <511163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511163/commits/8d68f682a0ed080ab686881d3628f4a3e51a4c0f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Project-OSRM/osrm-backend/compare/v26.4.1...v26.6.0

Changelog: https://github.com/Project-OSRM/osrm-backend/releases/tag/v26.6.0
---
 pkgs/by-name/os/osrm-backend/package.nix | 37 +++++++++++++++++++-----
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/os/osrm-backend/package.nix b/pkgs/by-name/os/osrm-backend/package.nix
index 1fb7911daf5c..5e4eb0f807b9 100644
--- a/pkgs/by-name/os/osrm-backend/package.nix
+++ b/pkgs/by-name/os/osrm-backend/package.nix
@@ -4,34 +4,47 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
+  ninja,
   bzip2,
   libxml2,
   libzip,
   boost,
-  lua5_2_compat,
+  lua5_4,
   luabind,
   onetbb,
   expat,
+  libarchive,
+  fmt,
+  rapidjson,
+  sol2,
+  flatbuffers,
+  protozero,
+  vtzero,
+  libosmium,
   nixosTests,
 }:
 let
   lua = lua5_2_compat;
 in
 
+let
+  lua = lua5_4;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "osrm-backend";
-  version = "26.4.1";
+  version = "26.6.4";
 
   src = fetchFromGitHub {
     owner = "Project-OSRM";
     repo = "osrm-backend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/oJ+vhx1nQ0YVxOzQ9hMDVcXTPraCQ6q0KVjUYtpCLw=";
+    hash = "sha256-13Qwi/RNChWHoL4bbY2O3O73jYQZpzRJW4Omtp6t1SI=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    ninja
   ];
 
   buildInputs = [
@@ -40,16 +53,24 @@ stdenv.mkDerivation (finalAttrs: {
     libzip
     boost
     lua
-    luabind
+    (luabind.override { inherit lua; })
     onetbb
     expat
+    libarchive
+    fmt
+    rapidjson
+    sol2
+    flatbuffers
+    protozero
+    vtzero
+    libosmium
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
-    # Needed with GCC 12
-    "-Wno-error=uninitialized"
-    # Needed with GCC 14
-    "-Wno-error=maybe-uninitialized"
+    # # Needed with GCC 12
+    # "-Wno-error=uninitialized"
+    # # Needed with GCC 14
+    # "-Wno-error=maybe-uninitialized"
   ];
 
   postInstall = ''
