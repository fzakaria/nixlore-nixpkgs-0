From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] mvfst: 2026.01.19.00 -> 2026.07.27.00
Date: Fri, 31 Jul 2026 20:51:02 +0000
Message-ID: <547897.patch.e8ca289a6cdb@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897/commits/e8ca289a6cdbc3dd113016354f690803f56b866c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/mvfst/compare/v2026.01.19.00...v2026.07.27.00
---
 pkgs/by-name/mv/mvfst/glog-0.7.patch | 26 --------------------------
 pkgs/by-name/mv/mvfst/package.nix    | 11 ++++-------
 2 files changed, 4 insertions(+), 33 deletions(-)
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
index faf37a234d90..ceea48d8cbba 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -10,6 +10,7 @@
   folly,
   gflags,
   glog,
+  openssl,
 
   fizz,
 
@@ -22,10 +23,9 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvfst";
-  version = "2026.01.19.00";
+  version = "2026.07.27.00";
 
   outputs = [
-    "bin"
     "out"
     "dev"
   ];
@@ -34,13 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "mvfst";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K4rskeF66EHchsBj8wIP3BYBa7SvQ1ohnOV0HPu+y80=";
+    hash = "sha256-H5T039YtYWP01UFtg7Y/7uGt9jhYEa7Q7j/9JhhSDfw=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -50,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     folly
     gflags
     glog
+    openssl
   ];
 
   propagatedBuildInputs = [
