From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzbget: 25.2 -> 25.3
Date: Wed, 03 Sep 2025 06:50:36 +0000
Message-ID: <439769.patch.1f58bf841cc6@nixpkgs.nixlore.dev>
In-Reply-To: <439769@nixpkgs.nixlore.dev>
References: <439769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439769/commits/1f58bf841cc69b806e206deeecef6cceb0fd2d58
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzbget/package.nix            |  8 ++++----
 pkgs/by-name/nz/nzbget/remove-git-usage.patch | 20 +++++++++----------
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/nz/nzbget/package.nix b/pkgs/by-name/nz/nzbget/package.nix
index ea5cd7be3753..fc14d4964e83 100644
--- a/pkgs/by-name/nz/nzbget/package.nix
+++ b/pkgs/by-name/nz/nzbget/package.nix
@@ -22,19 +22,19 @@ let
   par2TurboSrc = fetchFromGitHub {
     owner = "nzbgetcom";
     repo = "par2cmdline-turbo";
-    rev = "v1.3.0"; # from cmake/par2-turbo.cmake
-    hash = "sha256-tNzf//StwE1A5XcmYlKapoaq/dFqMikHsQg3lsyKFj4=";
+    rev = "v1.3.0-20250808"; # from cmake/par2-turbo.cmake
+    hash = "sha256-ZP8AI5htmEcxQQtvgShcQ8qNoRL+jBR1BdKS6yyuB/E=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nzbget";
-  version = "25.2";
+  version = "25.3";
 
   src = fetchFromGitHub {
     owner = "nzbgetcom";
     repo = "nzbget";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eFI4zFTMHlAdqsYyg0scrko0mWhlGPDqMPXTH45GHvY=";
+    hash = "sha256-ecTz+axqPOlRe0wi7IRiESn2JjLbalI+sQVKqrvrAoU=";
   };
 
   patches = [
diff --git a/pkgs/by-name/nz/nzbget/remove-git-usage.patch b/pkgs/by-name/nz/nzbget/remove-git-usage.patch
index 2ddf4eca14af..226b52cb9fe7 100644
--- a/pkgs/by-name/nz/nzbget/remove-git-usage.patch
+++ b/pkgs/by-name/nz/nzbget/remove-git-usage.patch
@@ -1,4 +1,4 @@
-From de94ddc6fa6ce4f84b658470842ed0450e932eb1 Mon Sep 17 00:00:00 2001
+From 15dc4c64531845b64b574647fc7218170b100533 Mon Sep 17 00:00:00 2001
 From: Morgan Helton <mhelton@gmail.com>
 Date: Tue, 25 Feb 2025 20:36:19 -0600
 Subject: [PATCH] feat: use pre-fetched par2-turbo
@@ -8,7 +8,7 @@ Subject: [PATCH] feat: use pre-fetched par2-turbo
  1 file changed, 7 insertions(+), 12 deletions(-)
 
 diff --git a/cmake/par2-turbo.cmake b/cmake/par2-turbo.cmake
-index bb200067..e2d12f10 100644
+index 0062b4d3..c0dd56ea 100644
 --- a/cmake/par2-turbo.cmake
 +++ b/cmake/par2-turbo.cmake
 @@ -48,18 +48,13 @@ if(CMAKE_SYSROOT)
@@ -19,7 +19,7 @@ index bb200067..e2d12f10 100644
 -	par2-turbo
 -	PREFIX			par2-turbo
 -	GIT_REPOSITORY	https://github.com/nzbgetcom/par2cmdline-turbo.git
--	GIT_TAG			v1.3.0
+-	GIT_TAG			v1.3.0-20250808
 -	TLS_VERIFY		TRUE
 -	GIT_SHALLOW		TRUE
 -	GIT_PROGRESS	TRUE
@@ -28,15 +28,15 @@ index bb200067..e2d12f10 100644
 -	CMAKE_ARGS		 ${CMAKE_ARGS}
 -	INSTALL_COMMAND	""
 +ExternalProject_Add(
-+    par2-turbo
-+    PREFIX par2-turbo 
-+    SOURCE_DIR ${CMAKE_BINARY_DIR}/par2-turbo/src/par2-turbo
-+    BUILD_BYPRODUCTS ${PAR2_LIBS}
-+    CMAKE_ARGS ${CMAKE_ARGS}
-+    INSTALL_COMMAND ""
++    	par2-turbo
++    	PREFIX par2-turbo 
++    	SOURCE_DIR ${CMAKE_BINARY_DIR}/par2-turbo/src/par2-turbo
++    	BUILD_BYPRODUCTS ${PAR2_LIBS}
++    	CMAKE_ARGS ${CMAKE_ARGS}
++    	INSTALL_COMMAND ""
  )
  
  set(LIBS ${LIBS} ${PAR2_LIBS})
 -- 
-2.49.0
+2.50.1
 
