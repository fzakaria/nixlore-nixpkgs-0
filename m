From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fb303: 2026.01.19.00 -> 2026.03.16.00
Date: Thu, 12 Mar 2026 15:29:13 +0000
Message-ID: <499286.patch.8a846866cc6b@nixpkgs.nixlore.dev>
In-Reply-To: <499286@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286/commits/8a846866cc6ba3e085457fddd1cb1ca709da678d
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fb303/glog-0.7.patch | 29 ----------------------------
 pkgs/by-name/fb/fb303/package.nix    |  8 ++------
 2 files changed, 2 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/fb/fb303/glog-0.7.patch

diff --git a/pkgs/by-name/fb/fb303/glog-0.7.patch b/pkgs/by-name/fb/fb303/glog-0.7.patch
deleted file mode 100644
index ef95f550f121..000000000000
--- a/pkgs/by-name/fb/fb303/glog-0.7.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 477b8d6a55..cfeae9ab3f 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -56,7 +56,7 @@
- 
- find_package(Gflags REQUIRED)
- 
--find_package(Glog MODULE REQUIRED)
-+find_package(Glog CONFIG REQUIRED)
- 
- find_package(folly CONFIG REQUIRED)
- 
-@@ -88,7 +88,6 @@
- 
- target_include_directories(fb303 PUBLIC
-   ${GFLAGS_INCLUDE_DIR}
--  ${GLOG_INCLUDE_DIR}
-   ${DOUBLE_CONVERSION_INCLUDE_DIR}
-   $<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}>
-   $<INSTALL_INTERFACE:${INCLUDE_INSTALL_DIR}>
-@@ -98,6 +97,7 @@
-   fb303_thrift_cpp
-   Folly::folly
-   FBThrift::thrift
-+  glog::glog
- )
- 
- install(
diff --git a/pkgs/by-name/fb/fb303/package.nix b/pkgs/by-name/fb/fb303/package.nix
index 44321d906e42..fddb932aec34 100644
--- a/pkgs/by-name/fb/fb303/package.nix
+++ b/pkgs/by-name/fb/fb303/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fb303";
-  version = "2026.01.19.00";
+  version = "2026.03.16.00";
 
   outputs = [
     "out"
@@ -30,13 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "fb303";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mQuTvjaBTbbLG8fmtM19MU1yIbq1O8TjaQ2TLQXpwkQ=";
+    hash = "sha256-oXHEtvP6r6gzaXhxzkhqOaBbubUZpJodbTScsqKhgdM=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
