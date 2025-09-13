From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capnproto: add patch to fix powerpc-linux build
Date: Sat, 13 Sep 2025 22:25:42 +0000
Message-ID: <442751.patch.6717c331a5b6@nixpkgs.nixlore.dev>
In-Reply-To: <442751@nixpkgs.nixlore.dev>
References: <442751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442751/commits/6717c331a5b69a9f0cf3022ff619342e45f6e934
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capnproto/fix-libatomic.patch | 35 +++++++++++++++++++
 pkgs/by-name/ca/capnproto/package.nix         |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ca/capnproto/fix-libatomic.patch

diff --git a/pkgs/by-name/ca/capnproto/fix-libatomic.patch b/pkgs/by-name/ca/capnproto/fix-libatomic.patch
new file mode 100644
index 000000000000..a72036c463d8
--- /dev/null
+++ b/pkgs/by-name/ca/capnproto/fix-libatomic.patch
@@ -0,0 +1,35 @@
+From dfbbc505817bd0c3e01af5865196629c2a2a2b5e Mon Sep 17 00:00:00 2001
+From: Marie Ramlow <me@nycode.dev>
+Date: Wed, 10 Sep 2025 20:12:39 +0200
+Subject: [PATCH] Check if libatomic is needed
+
+---
+ c++/src/kj/CMakeLists.txt | 15 +++++++++++++++
+ 1 file changed, 15 insertions(+)
+
+diff --git a/c++/src/kj/CMakeLists.txt b/c++/src/kj/CMakeLists.txt
+index 7114ddb80e..8ce355b8b0 100644
+--- a/c++/src/kj/CMakeLists.txt
++++ b/c++/src/kj/CMakeLists.txt
+@@ -84,6 +84,21 @@ target_compile_features(kj PUBLIC cxx_std_20)
+ if(UNIX AND NOT ANDROID)
+   target_link_libraries(kj PUBLIC pthread)
+ endif()
++
++include(CheckCXXSourceCompiles)
++check_cxx_source_compiles("#include <atomic>
++int main() {
++  std::atomic<uint8_t> w1;
++  std::atomic<uint16_t> w2;
++  std::atomic<uint32_t> w4;
++  std::atomic<uint64_t> w8;
++  return ++w1 + ++w2 + ++w4 + ++w8;
++}" CAPNP_BUILDS_WITHOUT_LIBATOMIC)
++
++if(NOT CAPNP_BUILDS_WITHOUT_LIBATOMIC)
++  target_link_libraries(kj PUBLIC atomic)
++endif()
++
+ #make sure the lite flag propagates to all users (internal + external) of this library
+ target_compile_definitions(kj PUBLIC ${CAPNP_LITE_FLAG})
+ #make sure external consumers don't need to manually set the include dirs
diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
index 10e758fcfa39..5dce43d12f35 100644
--- a/pkgs/by-name/ca/capnproto/package.nix
+++ b/pkgs/by-name/ca/capnproto/package.nix
@@ -46,6 +46,8 @@ clangStdenv.mkDerivation rec {
   patches = [
     # https://github.com/capnproto/capnproto/pull/2377
     ./fix-libucontext.patch
+    # https://github.com/capnproto/capnproto/pull/2410
+    ./fix-libatomic.patch
   ];
 
   nativeBuildInputs = [
