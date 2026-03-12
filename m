From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] mvfst: 2026.01.19.00 -> 2026.03.16.00
Date: Thu, 12 Mar 2026 15:29:10 +0000
Message-ID: <499286.patch.d08149fc6292@nixpkgs.nixlore.dev>
In-Reply-To: <499286@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286/commits/d08149fc62920c14ada4b72d1a7a3fb81ad475b9
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvfst/glog-0.7.patch | 26 --------------------------
 pkgs/by-name/mv/mvfst/package.nix    | 12 +++++-------
 2 files changed, 5 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/mv/mvfst/glog-0.7.patch

diff --git a/pkgs/by-name/mv/mvfst/glog-0.7.patch b/pkgs/by-name/mv/mvfst/glog-0.7.patch
deleted file mode 100644
index 0f72a615b98e..000000000000
--- a/pkgs/by-name/mv/mvfst/glog-0.7.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a878c7c473..c76c989f91 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -52,7 +52,7 @@
- find_package(fmt REQUIRED)
- find_package(folly REQUIRED)
- find_package(Fizz REQUIRED)
--find_package(Glog REQUIRED)
-+find_package(Glog CONFIG REQUIRED)
- find_package(Threads)
- 
- SET(GFLAG_DEPENDENCIES "")
-diff --git a/cmake/QuicTest.cmake b/cmake/QuicTest.cmake
-index e7d9f0c0c3..5f4525189c 100644
---- a/cmake/QuicTest.cmake
-+++ b/cmake/QuicTest.cmake
-@@ -50,7 +50,7 @@
-   target_link_libraries(${QUIC_TEST_TARGET} PUBLIC
-     "${QUIC_TEST_DEPENDS}"
-     ${LIBGMOCK_LIBRARIES}
--    ${GLOG_LIBRARY}
-+    glog::glog
-   )
- 
-   # Per https://github.com/facebook/mvfst/pull/9, disable some warnings
diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index faf37a234d90..d62a10ee9bec 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -16,16 +16,17 @@
   ctestCheckHook,
 
   gtest,
+  openssl,
 
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvfst";
-  version = "2026.01.19.00";
+  version = "2026.03.16.00";
 
   outputs = [
-    "bin"
+    # "bin"
     "out"
     "dev"
   ];
@@ -34,13 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "mvfst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K4rskeF66EHchsBj8wIP3BYBa7SvQ1ohnOV0HPu+y80=";
+    hash = "sha256-OaV9ClCsH9Iis5jiY1yfRy7yqCTnY87aaP3XK4Qr6b4=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -50,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     folly
     gflags
     glog
+    openssl
   ];
 
   propagatedBuildInputs = [
