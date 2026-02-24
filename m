From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] heaptrack: fix build with CMake 4
Date: Tue, 24 Feb 2026 23:44:38 +0000
Message-ID: <493847.patch.60050a1c3ed8@nixpkgs.nixlore.dev>
In-Reply-To: <493847@nixpkgs.nixlore.dev>
References: <493847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493847/commits/60050a1c3ed896612d1366c779f3db26d02067ec
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/445447
---
 pkgs/by-name/he/heaptrack/cmake-minimum-required.patch | 10 ++++++++++
 pkgs/by-name/he/heaptrack/package.nix                  |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/he/heaptrack/cmake-minimum-required.patch

diff --git a/pkgs/by-name/he/heaptrack/cmake-minimum-required.patch b/pkgs/by-name/he/heaptrack/cmake-minimum-required.patch
new file mode 100644
index 000000000000..5e055fa6ba53
--- /dev/null
+++ b/pkgs/by-name/he/heaptrack/cmake-minimum-required.patch
@@ -0,0 +1,10 @@
+diff --git a/3rdparty/robin-map/CMakeLists.txt b/3rdparty/robin-map/CMakeLists.txt
+index fab865a..6cbd8c9 100644
+--- a/3rdparty/robin-map/CMakeLists.txt
++++ b/3rdparty/robin-map/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 3.5)
++cmake_minimum_required(VERSION 3.10)
+
+ project(tsl-robin-map VERSION 1.3.0 LANGUAGES CXX)
+
diff --git a/pkgs/by-name/he/heaptrack/package.nix b/pkgs/by-name/he/heaptrack/package.nix
index f19cbeeaf608..a080189e4f68 100644
--- a/pkgs/by-name/he/heaptrack/package.nix
+++ b/pkgs/by-name/he/heaptrack/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation {
     hash = "sha256-8NLpp/+PK3wIB5Sx0Z1185DCDQ18zsGj9Wp5YNKgX8E=";
   };
 
+  patches = [ ./cmake-minimum-required.patch ];
+
   nativeBuildInputs = [
     cmake
     kdePackages.extra-cmake-modules
