From: "Minegame YTB" <53137994+minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tagainijisho: fix build with cmake 4
Date: Sun, 12 Oct 2025 12:22:29 +0000
Message-ID: <451323.patch.e3b332a1ab4c@nixpkgs.nixlore.dev>
In-Reply-To: <451323@nixpkgs.nixlore.dev>
References: <451323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451323/commits/e3b332a1ab4c840746d8dcdee46fc4a770048280
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/tagainijisho/0000-fix-cmake-min.patch  | 15 +++++++++++++++
 pkgs/applications/office/tagainijisho/default.nix |  5 +++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/applications/office/tagainijisho/0000-fix-cmake-min.patch

diff --git a/pkgs/applications/office/tagainijisho/0000-fix-cmake-min.patch b/pkgs/applications/office/tagainijisho/0000-fix-cmake-min.patch
new file mode 100644
index 000000000000..2c29318ae69e
--- /dev/null
+++ b/pkgs/applications/office/tagainijisho/0000-fix-cmake-min.patch
@@ -0,0 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a3816f7..81116dd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -19,8 +19,8 @@ set(VERSION 1.2.2)
+ set(QTVERSION 5.12)
+ set(CMAKE_AUTOMOC ON)
+ 
+-cmake_minimum_required(VERSION 2.8.12)
+-cmake_policy(VERSION 2.8.12)
++cmake_minimum_required(VERSION 3.10)
++cmake_policy(VERSION 3.10)
+ 
+ find_package(Qt5 ${QTVERSION} REQUIRED COMPONENTS Core Widgets PrintSupport Network LinguistTools)
+ 
diff --git a/pkgs/applications/office/tagainijisho/default.nix b/pkgs/applications/office/tagainijisho/default.nix
index 6915ded792e5..810b2ece536d 100644
--- a/pkgs/applications/office/tagainijisho/default.nix
+++ b/pkgs/applications/office/tagainijisho/default.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-CTDMoYGbVE4W0SDerW//aAdUVsySWFQycSy0I3a9+94=";
   };
 
+  patches = [
+    ### Fix cmake minimum version
+    ./0000-fix-cmake-min.patch
+  ];
+
   nativeBuildInputs = [
     qttools
     cmake
