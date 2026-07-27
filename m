From: "MuntasirSZN" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbangla-keyboard: fix build caused by cmake update
Date: Mon, 27 Jul 2026 15:56:34 +0000
Message-ID: <546345.patch.25bffce9dfb7@nixpkgs.nixlore.dev>
In-Reply-To: <546345@nixpkgs.nixlore.dev>
References: <546345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546345/commits/25bffce9dfb7ad8e33f6b805296d890bb337f05c
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-skip-enable-language-rust.patch           | 14 ++++++++++++++
 pkgs/by-name/op/openbangla-keyboard/package.nix    |  4 ++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/op/openbangla-keyboard/0001-skip-enable-language-rust.patch

diff --git a/pkgs/by-name/op/openbangla-keyboard/0001-skip-enable-language-rust.patch b/pkgs/by-name/op/openbangla-keyboard/0001-skip-enable-language-rust.patch
new file mode 100644
index 000000000000..c3558f04836a
--- /dev/null
+++ b/pkgs/by-name/op/openbangla-keyboard/0001-skip-enable-language-rust.patch
@@ -0,0 +1,14 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -12,8 +12,9 @@ add_definitions(-DPROJECT_VERSION="${PROJECT_VERSION}")
+ set(CMAKE_CXX_STANDARD 17)
+
+ if(NOT WIN32)
+-    enable_language(Rust)
+-    include(CMakeCargo)
++    find_program(CARGO_EXECUTABLE cargo REQUIRED)
++    find_program(RUSTC_EXECUTABLE rustc REQUIRED)
++    include(CMakeCargo)
+ endif()
+
+ find_package(Qt5 COMPONENTS Widgets Network REQUIRED)
diff --git a/pkgs/by-name/op/openbangla-keyboard/package.nix b/pkgs/by-name/op/openbangla-keyboard/package.nix
index 167fc76cc8b7..7830bab1fe4c 100644
--- a/pkgs/by-name/op/openbangla-keyboard/package.nix
+++ b/pkgs/by-name/op/openbangla-keyboard/package.nix
@@ -64,6 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
       "-DENABLE_IBUS=YES"
     ];
 
+  patches = [
+    ./0001-skip-enable-language-rust.patch
+  ];
+
   cargoRoot = "src/engine/riti";
   postPatch = ''
     cp ${./Cargo.lock} ${finalAttrs.cargoRoot}/Cargo.lock
