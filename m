From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eternal-terminal: fix broken build due to C++ standard setting
Date: Fri, 02 Oct 2026 11:06:13 +0000
Message-ID: <569401.patch.89260a66561c@nixpkgs.nixlore.dev>
In-Reply-To: <569401@nixpkgs.nixlore.dev>
References: <569401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569401/commits/89260a66561cbd6fdaee2561faadddf70fcfb07f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer abseil-cpp versions used by Protobuf default to C++20, but
EternalTerminal sets a fixed default of C++17 upstream.
Patch it to default to C++20.
---
 .../et/eternal-terminal/cmake-cxx-version.patch       | 11 +++++++++++
 pkgs/by-name/et/eternal-terminal/package.nix          |  8 ++++----
 2 files changed, 15 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/et/eternal-terminal/cmake-cxx-version.patch

diff --git a/pkgs/by-name/et/eternal-terminal/cmake-cxx-version.patch b/pkgs/by-name/et/eternal-terminal/cmake-cxx-version.patch
new file mode 100644
index 000000000000..5f8d69219f40
--- /dev/null
+++ b/pkgs/by-name/et/eternal-terminal/cmake-cxx-version.patch
@@ -0,0 +1,11 @@
+--- result/CMakeLists.txt	1970-01-01 01:00:01.000000000 +0100
++++ ./CMakeLists.txt	2026-10-02 01:44:39.238936270 +0200
+@@ -249,7 +250,7 @@
+ endif()
+ 
+ # Enable C++-17
+-set(CMAKE_CXX_STANDARD 17)
++set(CMAKE_CXX_STANDARD 20)
+ set(CMAKE_CXX_STANDARD_REQUIRED ON)
+ 
+ # Enable compile commands export for vscode
diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index 399a1d539608..c9efa3e98e8b 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-uZnjtSubTljFlbIZEznfEmNRaUWsuZotRapn0wexkow=";
   };
 
+  patches = [
+    ./cmake-cxx-version.patch
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
@@ -47,10 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DDISABLE_CRASH_LOG=TRUE"
   ];
 
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    CXXFLAGS = toString [ "-std=c++17" ];
-  };
-
   doCheck = true;
   doInstallCheck = true;
 
