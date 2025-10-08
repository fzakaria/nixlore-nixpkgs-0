From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmakerc: fix cmake_minimum_required to support modern CMake
Date: Wed, 08 Oct 2025 23:40:01 +0000
Message-ID: <450116.patch.ea2810ac29b0@nixpkgs.nixlore.dev>
In-Reply-To: <450116@nixpkgs.nixlore.dev>
References: <450116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450116/commits/ea2810ac29b09e81f7fb6e0c3eb36e67ae897e08
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ired-CMake-version-to-be-compatible-.patch | 25 +++++++++++++++++++
 pkgs/by-name/cm/cmakerc/package.nix           |  5 ++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/cm/cmakerc/0001-Fix-minimum-required-CMake-version-to-be-compatible-.patch

diff --git a/pkgs/by-name/cm/cmakerc/0001-Fix-minimum-required-CMake-version-to-be-compatible-.patch b/pkgs/by-name/cm/cmakerc/0001-Fix-minimum-required-CMake-version-to-be-compatible-.patch
new file mode 100644
index 000000000000..099b641246ee
--- /dev/null
+++ b/pkgs/by-name/cm/cmakerc/0001-Fix-minimum-required-CMake-version-to-be-compatible-.patch
@@ -0,0 +1,25 @@
+From edba7fcb38457932337e442aac7d50528d2a5d71 Mon Sep 17 00:00:00 2001
+From: loner <2788892716@qq.com>
+Date: Thu, 9 Oct 2025 07:19:53 +0800
+Subject: [PATCH] Fix minimum required CMake version to be compatible with
+ modern CMake
+
+---
+ CMakeRC.cmake | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeRC.cmake b/CMakeRC.cmake
+index 6a5147a..5d48bbc 100644
+--- a/CMakeRC.cmake
++++ b/CMakeRC.cmake
+@@ -34,7 +34,7 @@ endif()
+
+ set(_version 2.0.0)
+
+-cmake_minimum_required(VERSION 3.3)
++cmake_minimum_required(VERSION 3.5...3.30)
+ include(CMakeParseArguments)
+
+ if(COMMAND cmrc_add_resource_library)
+--
+2.51.0
diff --git a/pkgs/by-name/cm/cmakerc/package.nix b/pkgs/by-name/cm/cmakerc/package.nix
index d7635c735f14..90d58afc4555 100644
--- a/pkgs/by-name/cm/cmakerc/package.nix
+++ b/pkgs/by-name/cm/cmakerc/package.nix
@@ -15,6 +15,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-++16WAs2K9BKk8384yaSI/YD1CdtdyXVBIjGhqi4JIk=";
   };
 
+  # Fix the cmake_minimum_required version constraint in CMakeRC.cmake.
+  patches = [
+    ./0001-Fix-minimum-required-CMake-version-to-be-compatible-.patch
+  ];
+
   installPhase = ''
     runHook preInstall
 
