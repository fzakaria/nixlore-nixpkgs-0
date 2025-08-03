From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] CMake: bail out on broken CMake folders
Date: Sun, 03 Aug 2025 13:22:21 +0000
Message-ID: <430636.patch.8423fba440f0@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/8423fba440f07a0f7614bc8a91b809fbc22088b5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a developer's system, the CMake configuration from the **build**
can be found in cache, and that means that <srcdir>/build/CalamaresConfig.cmake
is read instead of an installed version; that doesn't work, so
bail out early (after a half-dozen errors from CalamaresConfig internals).
---
 pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
index fb4c63769a6a..095a46e0c6d2 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
@@ -43,6 +43,9 @@ project(calamares-extensions
 )
 
 find_package(Calamares 3.2.26 REQUIRED)
+if (NOT TARGET Calamares::calamares OR NOT TARGET Calamares::calamaresui)
+    message(FATAL_ERROR "Calamares found with missing CMake targets")
+endif()
 
 find_package(YAMLCPP REQUIRED)  # Needed to untangle some dependencies before Calamares 3.2.36
 
