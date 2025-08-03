From: "Adriaan de Groot" <groot@kde.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] [os-freebsd] Remove superfluous linking
Date: Sun, 03 Aug 2025 13:22:23 +0000
Message-ID: <430636.patch.3705c1285b59@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/3705c1285b59146a0f85c8d8a4f38be061125d2d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For external modules, calamares_add_plugin() does the right thing,
and links to Calamares::calamares; don't use the internal name
from the Calamares repository, and don't link redundantly
to it anyway.
---
 .../src/modules/os-freebsd/CMakeLists.txt                       | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt
index 7933ec1f1c0a..d6667009cfd4 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/os-freebsd/CMakeLists.txt
@@ -15,8 +15,6 @@ calamares_add_plugin( os-freebsd
     EXPORT_MACRO PLUGINDLLEXPORT_PRO
     SOURCES
         FreeBSDJob.cpp
-    LINK_PRIVATE_LIBRARIES
-        calamares
     SHARED_LIB
     NO_CONFIG
 )
