From: "Dawoox" <git@dawoox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bonsai-tui: init at 2.2.1
Date: Thu, 19 Nov 2026 20:46:27 +0000
Message-ID: <590588.patch.c7e5061ecbd2@nixpkgs.nixlore.dev>
In-Reply-To: <590588@nixpkgs.nixlore.dev>
References: <590588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590588/commits/c7e5061ecbd2e33b336de3de6054881f4f01d352
X-GitHub-Login: Dawoox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: missing attributes on new package

fix: set version according to author feedback

fix: meta description starting with package name
---
 .../bo/bonsai-tui/add-install-phase.patch     | 10 ++++
 .../bo/bonsai-tui/no-fetchcontent.patch       | 18 +++++++
 pkgs/by-name/bo/bonsai-tui/package.nix        | 49 +++++++++++++++++++
 3 files changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/bo/bonsai-tui/add-install-phase.patch
 create mode 100644 pkgs/by-name/bo/bonsai-tui/no-fetchcontent.patch
 create mode 100644 pkgs/by-name/bo/bonsai-tui/package.nix

diff --git a/pkgs/by-name/bo/bonsai-tui/add-install-phase.patch b/pkgs/by-name/bo/bonsai-tui/add-install-phase.patch
new file mode 100644
index 000000000000..27516cdb464a
--- /dev/null
+++ b/pkgs/by-name/bo/bonsai-tui/add-install-phase.patch
@@ -0,0 +1,10 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1ae10ee..b185150 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -60,3 +60,5 @@ target_link_libraries(bonsai
+     ftxui::dom
+     ftxui::component
+ )
++
++install(TARGETS bonsai DESTINATION bin)
diff --git a/pkgs/by-name/bo/bonsai-tui/no-fetchcontent.patch b/pkgs/by-name/bo/bonsai-tui/no-fetchcontent.patch
new file mode 100644
index 000000000000..d5c0f544abe7
--- /dev/null
+++ b/pkgs/by-name/bo/bonsai-tui/no-fetchcontent.patch
@@ -0,0 +1,18 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1ae10ee..5b952c9 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -6,12 +6,7 @@ set(CMAKE_CXX_STANDARD_REQUIRED ON)
+ 
+ include(FetchContent)
+ 
+-FetchContent_Declare(
+-  ftxui
+-  GIT_REPOSITORY https://github.com/ArthurSonzogni/ftxui.git
+-  GIT_TAG v7.0.3
+-)
+-FetchContent_MakeAvailable(ftxui)
++find_package(FTXUI REQUIRED)
+ 
+ set(SRC
+     src/main.cpp
diff --git a/pkgs/by-name/bo/bonsai-tui/package.nix b/pkgs/by-name/bo/bonsai-tui/package.nix
new file mode 100644
index 000000000000..dd4c00efcb11
--- /dev/null
+++ b/pkgs/by-name/bo/bonsai-tui/package.nix
@@ -0,0 +1,49 @@
+{
+  stdenv,
+  lib,
+  cmake,
+  fetchFromGitHub,
+  ftxui,
+  xxd,
+}:
+stdenv.mkDerivation {
+  pname = "bonsai-tui";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "orrnithogalum";
+    repo = "bonsai";
+    rev = "512d124a81c81420424ea34f72d076499f3b840e";
+    hash = "sha256-C9G5phL5nLSFL4eYcuJcM3gv2fUAzgx8IfRy60UAboM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    ftxui
+    xxd
+  ];
+
+  patches = [
+    # Remove FetchContent from CMake
+    ./no-fetchcontent.patch
+    # Add install phase to CMake
+    ./add-install-phase.patch
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Terminal user interface (TUI) remake of the GNOME Baobab disk usage analyzer";
+    homepage = "https://github.com/orrnithogalum/bonsai/tree/main";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      dawoox
+    ];
+    mainProgram = "bonsai";
+    platforms = lib.platforms.linux;
+  };
+}
