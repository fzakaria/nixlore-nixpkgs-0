From: "Guilherme Espada" <gjespada@fc.ul.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ptouch-print: 1.5-unstable-2024-02-11 -> 1.7
Date: Mon, 20 Oct 2025 10:30:17 +0000
Message-ID: <453813.patch.ef1f17de6857@nixpkgs.nixlore.dev>
In-Reply-To: <453813@nixpkgs.nixlore.dev>
References: <453813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453813/commits/ef1f17de68571f2bb56cc0ae2bb9da0c2b706bf9
X-GitHub-Login: GUIpsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/ptouch-print/argp.patch  | 24 ++++++++++++++++++++++++
 pkgs/by-name/pt/ptouch-print/package.nix | 14 +++++++++++---
 2 files changed, 35 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/pt/ptouch-print/argp.patch

diff --git a/pkgs/by-name/pt/ptouch-print/argp.patch b/pkgs/by-name/pt/ptouch-print/argp.patch
new file mode 100644
index 000000000000..ee4c35f1a3fe
--- /dev/null
+++ b/pkgs/by-name/pt/ptouch-print/argp.patch
@@ -0,0 +1,24 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 61f7c40..2740d3d 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -28,11 +28,18 @@ target_include_directories(${PROJECT_NAME} PUBLIC
+ 	${Intl_INCLUDE_DIRS}
+ )
+ 
++set(EXTRA_LIBS "")
++find_library(ARGP argp)
++if(ARGP)
++	list(APPEND EXTRA_LIBS argp)
++endif()
++
+ target_link_libraries(${PROJECT_NAME} PRIVATE
+ 	${GD_LIBRARIES}
+ 	${LIBUSB_LIBRARIES}
+ 	${LIBUSB_LINK_LIBRARIES}
+ 	${Intl_LIBRARIES}
++	${EXTRA_LIBS}
+ )
+ 
+ target_sources(${PROJECT_NAME} PRIVATE
+
diff --git a/pkgs/by-name/pt/ptouch-print/package.nix b/pkgs/by-name/pt/ptouch-print/package.nix
index be7a5665491c..fe3775c79569 100644
--- a/pkgs/by-name/pt/ptouch-print/package.nix
+++ b/pkgs/by-name/pt/ptouch-print/package.nix
@@ -1,4 +1,5 @@
 {
+  argp-standalone,
   cmake,
   fetchgit,
   gd,
@@ -15,12 +16,12 @@
 
 stdenv.mkDerivation {
   pname = "ptouch-print";
-  version = "1.5-unstable-2024-02-11";
+  version = "1.7";
 
   src = fetchgit {
     url = "https://git.familie-radermacher.ch/linux/ptouch-print.git";
-    rev = "8aaeecd84b619587dc3885dd4fea4b7310c82fd4";
-    hash = "sha256-IIq3SmMfsgwSYbgG1w/wrBnFtb6xdFK2lkK27Qqk6mw=";
+    rev = "v1.7";
+    hash = "sha256-OdWdDjgA0Jltho9IB9btZW3UsU+EDm21iltQ1McgiqU=";
   };
 
   nativeBuildInputs = [
@@ -36,6 +37,13 @@ stdenv.mkDerivation {
     libpng
     zlib
     libusb1
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isGnu) [
+    argp-standalone
+  ];
+
+  patches = [
+    ./argp.patch
   ];
 
   installPhase = ''
