From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julius: fix build with cmake4
Date: Tue, 07 Oct 2025 07:16:12 +0000
Message-ID: <449389.patch.03cc24fc29ba@nixpkgs.nixlore.dev>
In-Reply-To: <449389@nixpkgs.nixlore.dev>
References: <449389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449389/commits/03cc24fc29ba1a3f51257a584630b70cef9e2ce6
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/julius/cmake4.patch | 10 ++++++++++
 pkgs/by-name/ju/julius/package.nix  |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/ju/julius/cmake4.patch

diff --git a/pkgs/by-name/ju/julius/cmake4.patch b/pkgs/by-name/ju/julius/cmake4.patch
new file mode 100644
index 000000000000..40d58f3514fc
--- /dev/null
+++ b/pkgs/by-name/ju/julius/cmake4.patch
@@ -0,0 +1,10 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b725e9a..f5ffa5f 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 3.1)
++cmake_minimum_required(VERSION 3.10)
+ include(CMakeDependentOption)
+ 
+ set(TARGET_PLATFORM "default" CACHE STRING "Platform to cross-compile for. Options: vita switch android ios emscripten. Leave blank for no cross compilation")
diff --git a/pkgs/by-name/ju/julius/package.nix b/pkgs/by-name/ju/julius/package.nix
index 9a9147c04f78..be56dc23ea97 100644
--- a/pkgs/by-name/ju/julius/package.nix
+++ b/pkgs/by-name/ju/julius/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # This fixes the build with cmake 4
+    ./cmake4.patch
     # This fixes the darwin bundle generation, sets min. deployment version
     # and patches SDL2_mixer include
     ./darwin-fixes.patch
