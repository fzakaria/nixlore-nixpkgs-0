From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] laminar: 1.3 -> 1.4
Date: Sun, 30 Aug 2026 18:42:56 +0000
Message-ID: <558130.patch.8337996551f7@nixpkgs.nixlore.dev>
In-Reply-To: <558130@nixpkgs.nixlore.dev>
References: <558130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558130/commits/8337996551f7b110fff58c3244c3c68377fedc02
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix static build while I am at it.
---
 pkgs/by-name/la/laminar/package.nix           | 10 +++---
 .../la/laminar/patches/no-network.patch       | 32 +++++++++++--------
 2 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/la/laminar/package.nix b/pkgs/by-name/la/laminar/package.nix
index 85d7be934fd9..b0b6ca99d91e 100644
--- a/pkgs/by-name/la/laminar/package.nix
+++ b/pkgs/by-name/la/laminar/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchFromGitHub,
   cmake,
+  pkg-config,
   capnproto,
   sqlite,
   boost,
@@ -17,8 +18,8 @@ let
     sha256 = "1hm5kci2g6n5ikrvp1kpkkdzimjgylv1xicg2vnkbvd9rb56qa99";
   };
   js.ansi_up = fetchurl {
-    url = "https://raw.githubusercontent.com/drudru/ansi_up/v4.0.4/ansi_up.js";
-    sha256 = "1dx8wn38ds8d01kkih26fx1yrisg3kpz61qynjr4zil03ap0hrlr";
+    url = "https://raw.githubusercontent.com/drudru/ansi_up/v5.2.1/ansi_up.js";
+    hash = "sha256-n+tjM7z62ovMht6Zud3jfyQvgrO6cL9zdyEBakKuuRs=";
   };
   js.Chart = fetchurl {
     url = "https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js";
@@ -27,7 +28,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "laminar";
-  version = "1.3";
+  version = "1.4";
   outputs = [
     "out"
     "doc"
@@ -36,13 +37,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ohwgiles";
     repo = "laminar";
     rev = finalAttrs.version;
-    hash = "sha256-eo5WzvmjBEe0LAfZdQ/U0XepEE2kdWKKiyE4HOi3RXk=";
+    hash = "sha256-epaiwaQkVohUEDUZNzUxWcOoJ+CxEUlJ8lX2C7e9vWo=";
   };
   patches = [ ./patches/no-network.patch ];
 
   # We need both binary from "capnproto" and library files.
   nativeBuildInputs = [
     cmake
+    pkg-config
     pandoc
     capnproto
   ];
diff --git a/pkgs/by-name/la/laminar/patches/no-network.patch b/pkgs/by-name/la/laminar/patches/no-network.patch
index 7b4d3134d69f..4032d00396ad 100644
--- a/pkgs/by-name/la/laminar/patches/no-network.patch
+++ b/pkgs/by-name/la/laminar/patches/no-network.patch
@@ -4,30 +4,28 @@ does so unconditionally is twice as bad.
 Required files are downloaded as separate fixed-output derivations and
 put into correct location before build phase starts.
 
---- laminar-1.3/CMakeLists.txt
-+++ laminar-1.3-new/CMakeLists.txt
-@@ -82,13 +82,6 @@
+--- laminar-1.4/CMakeLists.txt
++++ laminar-1.4-new/CMakeLists.txt
+@@ -119,13 +119,6 @@
      COMMAND sh -c '( echo -n "\\#define INDEX_HTML_UNCOMPRESSED_SIZE " && wc -c < "${CMAKE_SOURCE_DIR}/src/resources/index.html" ) > index_html_size.h'
      DEPENDS src/resources/index.html)
- 
+
 -# Download 3rd-party frontend JS libs...
 -file(DOWNLOAD https://cdnjs.cloudflare.com/ajax/libs/vue/2.6.12/vue.min.js
--	js/vue.min.js EXPECTED_MD5 fb192338844efe86ec759a40152fcb8e)
--file(DOWNLOAD https://raw.githubusercontent.com/drudru/ansi_up/v4.0.4/ansi_up.js
--        js/ansi_up.js EXPECTED_MD5 b31968e1a8fed0fa82305e978161f7f5)
+-    ${CMAKE_BINARY_DIR}/js/vue.min.js EXPECTED_MD5 fb192338844efe86ec759a40152fcb8e)
+-file(DOWNLOAD https://raw.githubusercontent.com/drudru/ansi_up/v5.2.1/ansi_up.js
+-    ${CMAKE_BINARY_DIR}/js/ansi_up.js EXPECTED_MD5 77202f7815d9d7f7764793d93598ba88)
 -file(DOWNLOAD https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js
--        js/Chart.min.js EXPECTED_MD5 7dd5ea7d2cf22a1c42b43c40093d2669)
+-    ${CMAKE_BINARY_DIR}/js/Chart.min.js EXPECTED_MD5 7dd5ea7d2cf22a1c42b43c40093d2669)
  # ...and compile them
  generate_compressed_bins(${CMAKE_BINARY_DIR} js/vue.min.js
      js/ansi_up.js js/Chart.min.js)
-@@ -139,12 +132,12 @@
-     target_link_libraries(laminar-tests ${GTEST_LIBRARIES} capnp-rpc capnp kj-http kj-async kj pthread sqlite3 z)
+@@ -199,16 +192,16 @@
+                                         Threads::Threads SQLite3::SQLite3 ZLIB::ZLIB)
  endif()
- 
--set(SYSTEMD_UNITDIR /lib/systemd/system CACHE PATH "Path to systemd unit files")
+
 -set(BASH_COMPLETIONS_DIR /usr/share/bash-completion/completions CACHE PATH "Path to bash completions directory")
 -set(ZSH_COMPLETIONS_DIR /usr/share/zsh/site-functions CACHE PATH "Path to zsh completions directory")
-+set(SYSTEMD_UNITDIR lib/systemd/system CACHE PATH "Path to systemd unit files")
 +set(BASH_COMPLETIONS_DIR usr/share/bash-completion/completions CACHE PATH "Path to bash completions directory")
 +set(ZSH_COMPLETIONS_DIR usr/share/zsh/site-functions CACHE PATH "Path to zsh completions directory")
  install(TARGETS laminard RUNTIME DESTINATION sbin)
@@ -36,4 +34,10 @@ put into correct location before build phase starts.
 +install(FILES etc/laminar.conf DESTINATION etc)
  install(FILES etc/laminarc-completion.bash DESTINATION ${BASH_COMPLETIONS_DIR} RENAME laminarc)
  install(FILES etc/laminarc-completion.zsh DESTINATION ${ZSH_COMPLETIONS_DIR} RENAME _laminarc)
- 
+
+ if (${CMAKE_SYSTEM_NAME} STREQUAL "Linux")
+-    set(SYSTEMD_UNITDIR /lib/systemd/system CACHE PATH "Path to systemd unit files")
++    set(SYSTEMD_UNITDIR lib/systemd/system CACHE PATH "Path to systemd unit files")
+     configure_file(etc/laminar.service.in laminar.service @ONLY)
+     install(FILES ${CMAKE_CURRENT_BINARY_DIR}/laminar.service DESTINATION ${SYSTEMD_UNITDIR})
+ endif()
