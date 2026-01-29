From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] dynarmic: 6.7.0-unstable-2025-03-16 -> 6.7.0-unstable-2026-01-04
Date: Thu, 29 Jan 2026 17:50:13 +0000
Message-ID: <485097.patch.d17ed43c21cb@nixpkgs.nixlore.dev>
In-Reply-To: <485097@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097/commits/d17ed43c21cb49928025855ffced587ddea87e70
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 ...keLists-update-mcl-version-to-0.1.13.patch | 29 -------------------
 pkgs/by-name/dy/dynarmic/package.nix          |  8 ++---
 2 files changed, 3 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/dy/dynarmic/0001-CMakeLists-update-mcl-version-to-0.1.13.patch

diff --git a/pkgs/by-name/dy/dynarmic/0001-CMakeLists-update-mcl-version-to-0.1.13.patch b/pkgs/by-name/dy/dynarmic/0001-CMakeLists-update-mcl-version-to-0.1.13.patch
deleted file mode 100644
index 8f28e58bff85..000000000000
--- a/pkgs/by-name/dy/dynarmic/0001-CMakeLists-update-mcl-version-to-0.1.13.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From cdbf3ba41ddce41d8ae375464e514f72d158ec0b Mon Sep 17 00:00:00 2001
-From: Marcin Serwin <marcin@serwin.dev>
-Date: Sat, 5 Jul 2025 22:26:49 +0200
-Subject: [PATCH] CMakeLists: update mcl version to 0.1.13
-
-The mcl in externals is already at this version, but it wasn't bumped
-here which makes it impossible to use prebuilt mcl.
-
-Signed-off-by: Marcin Serwin <marcin@serwin.dev>
----
- CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e95050da..edd153d0 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -145,7 +145,7 @@ set(TSL_ROBIN_MAP_ENABLE_INSTALL ON)
- 
- find_package(Boost 1.57 REQUIRED)
- find_package(fmt 9 CONFIG)
--find_package(mcl 0.1.12 EXACT CONFIG)
-+find_package(mcl 0.1.13 EXACT CONFIG)
- find_package(tsl-robin-map CONFIG)
- 
- if ("arm64" IN_LIST ARCHITECTURE OR DYNARMIC_TESTS)
--- 
-2.49.0
-
diff --git a/pkgs/by-name/dy/dynarmic/package.nix b/pkgs/by-name/dy/dynarmic/package.nix
index 29594ac450db..5e927b4ae056 100644
--- a/pkgs/by-name/dy/dynarmic/package.nix
+++ b/pkgs/by-name/dy/dynarmic/package.nix
@@ -18,18 +18,16 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dynarmic";
-  version = "6.7.0-unstable-2025-03-16";
+  version = "6.7.0-unstable-2026-01-04";
 
   src = fetchFromGitHub {
     owner = "azahar-emu";
     repo = "dynarmic";
-    rev = "278405bd71999ed3f3c77c5f78344a06fef798b9";
-    hash = "sha256-D7nXn5y0h8FV0V8Tc8uBlRoeEU+gcpt44afujZvG+1A=";
+    rev = "526227eebe1efff3fb14dbf494b9c5b44c2e9c1f";
+    hash = "sha256-WG9mUFUnhEEF0+qsQzslTAj1nox3jaz6rVKs245EtV4=";
   };
 
   patches = [
-    # https://github.com/azahar-emu/dynarmic/pull/2
-    ./0001-CMakeLists-update-mcl-version-to-0.1.13.patch
     # https://github.com/azahar-emu/dynarmic/pull/3
     ./0001-xbyak-Fix-tests-when-using-newer-versions.patch
   ];
