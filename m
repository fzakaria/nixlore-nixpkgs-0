From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] [os-freebsd] Until there's a config file, mark it explicitly without
Date: Sun, 03 Aug 2025 13:22:22 +0000
Message-ID: <430636.patch.b131a419801f@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/b131a419801f7f345d4d2fd5029bd7e2b198daa3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/calamares-nixos-extensions/src/CMakeLists.txt        | 6 +++++-
 .../src/modules/os-freebsd/CMakeLists.txt                   | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
index 095a46e0c6d2..a2f30cd50a44 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/CMakeLists.txt
@@ -42,7 +42,11 @@ project(calamares-extensions
     LANGUAGES CXX
 )
 
-find_package(Calamares 3.2.26 REQUIRED)
+# On developer's machine, the user package registry breaks
+# consumers by loading the developer's config from a build
+# directory (which doesn't have the rest of the config
+# installed inside it).
+find_package(Calamares 3.2.26 REQUIRED NO_CMAKE_PACKAGE_REGISTRY)
 if (NOT TARGET Calamares::calamares OR NOT TARGET Calamares::calamaresui)
     message(FATAL_ERROR "Calamares found with missing CMake targets")
 endif()
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt
index c3a6292d95f0..7933ec1f1c0a 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt
@@ -18,4 +18,5 @@ calamares_add_plugin( os-freebsd
     LINK_PRIVATE_LIBRARIES
         calamares
     SHARED_LIB
+    NO_CONFIG
 )
