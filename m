From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openboardview: fix darwin build
Date: Thu, 16 Oct 2025 23:50:48 +0000
Message-ID: <452764.patch.b377d6e314de@nixpkgs.nixlore.dev>
In-Reply-To: <452764@nixpkgs.nixlore.dev>
References: <452764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452764/commits/b377d6e314de34a01f93002780435e842b1cf7c4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openboardview/fix-darwin-build.patch   | 24 +++++++++++++++++++
 pkgs/by-name/op/openboardview/package.nix     |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/op/openboardview/fix-darwin-build.patch

diff --git a/pkgs/by-name/op/openboardview/fix-darwin-build.patch b/pkgs/by-name/op/openboardview/fix-darwin-build.patch
new file mode 100644
index 000000000000..c3b4221149f2
--- /dev/null
+++ b/pkgs/by-name/op/openboardview/fix-darwin-build.patch
@@ -0,0 +1,24 @@
+From 7a7ca124d10b1a3230a8e65da6d0113226b46d89 Mon Sep 17 00:00:00 2001
+From: Mario Hros <966992+k3a@users.noreply.github.com>
+Date: Fri, 17 Oct 2025 17:48:21 +0200
+Subject: [PATCH] Bump MacOS deplyment target to fix compilation error.
+
+This fixes filesystem:path errors on recent MacOS:
+platform.h:26:19: error: 'path' is unavailable: introduced in macOS 10.15
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 147bd4af..563514cc 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,7 +1,7 @@
+ cmake_minimum_required(VERSION 3.11)
+ 
+ # Set OSX target version, before calling project() (inside version.cmake). FORCE is needed when project() is called within an included file
+-set(CMAKE_OSX_DEPLOYMENT_TARGET "10.9" CACHE STRING "Minimum OS X deployment version" FORCE)
++set(CMAKE_OSX_DEPLOYMENT_TARGET "10.15" CACHE STRING "Minimum OS X deployment version" FORCE)
+ 
+ # Set a default build type like suggested in official blog https://www.kitware.com/cmake-and-the-default-build-type/
+ if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
diff --git a/pkgs/by-name/op/openboardview/package.nix b/pkgs/by-name/op/openboardview/package.nix
index 81592c07e439..b35285308557 100644
--- a/pkgs/by-name/op/openboardview/package.nix
+++ b/pkgs/by-name/op/openboardview/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
       url = "https://github.com/OpenBoardView/OpenBoardView/commit/55ba0afca413189e8611b2861fe6653499028e47.patch?full_index=1";
       hash = "sha256-InzfX2aU20oyyImDdmjCS+FGm0aQOMbN//Vwty1VCpI=";
     })
+    # https://github.com/OpenBoardView/OpenBoardView/pull/339
+    ./fix-darwin-build.patch
   ];
 
   nativeBuildInputs = [
