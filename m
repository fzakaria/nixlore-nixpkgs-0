From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmake: 4.4.4 -> 4.5.0
Date: Fri, 13 Nov 2026 23:54:43 +0000
Message-ID: <587897.patch.50300cba7d50@nixpkgs.nixlore.dev>
In-Reply-To: <587897@nixpkgs.nixlore.dev>
References: <587897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587897/commits/50300cba7d509d14d356e48ee5f3514d59d251aa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://cmake.org/cmake/help/v4.5/release/4.5.html
---
 pkgs/by-name/cm/cmake/package.nix                      | 4 ++--
 pkgs/by-name/cm/cmake/remove-impure-search-paths.patch | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index a1c9d0035368..46755212435f 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -52,11 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString isMinimalBuild "-minimal"
     + lib.optionalString cursesUI "-cursesUI"
     + lib.optionalString qt5UI "-qt5UI";
-  version = "4.4.4";
+  version = "4.5.0";
 
   src = fetchurl {
     url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
-    hash = "sha256-vSTDDYCndEroS4Rf8IDMhFOwbGIu8BBmVkEI6c78RM8=";
+    hash = "sha256-QkNS1hM+hFXgINp4cAjo3GersYggrzUyVyqzVlfkkhM=";
   };
 
   patches = [
diff --git a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
index 89d12e93aab1..eb257fd8a602 100644
--- a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
+++ b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
@@ -30,8 +30,8 @@ index 10b18675b0..3f9b62f02f 100644
  
  # find out on which system cmake runs
  if(CMAKE_HOST_UNIX)
--  find_program(CMAKE_UNAME NAMES uname PATHS /bin /usr/bin /usr/local/bin)
-+  find_program(CMAKE_UNAME NAMES uname)
+-  find_program(CMAKE_UNAME NAMES uname PATHS /bin /usr/bin /usr/local/bin NO_CMAKE_FIND_ROOT_PATH)
++  find_program(CMAKE_UNAME NAMES uname NO_CMAKE_FIND_ROOT_PATH)
    if(CMAKE_UNAME)
      if(CMAKE_HOST_SYSTEM_NAME STREQUAL "AIX")
        execute_process(COMMAND ${CMAKE_UNAME} -v
