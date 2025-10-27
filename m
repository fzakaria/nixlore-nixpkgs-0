From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] massif-visualizer: fix build with CMake 4
Date: Mon, 27 Oct 2025 15:38:18 +0000
Message-ID: <456231.patch.9bd62b38f02f@nixpkgs.nixlore.dev>
In-Reply-To: <456231@nixpkgs.nixlore.dev>
References: <456231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456231/commits/9bd62b38f02f4030d06b720339f02593ce20be13
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/445447
---
 .../massif-visualizer/cmake-minimum-required.patch     | 10 ++++++++++
 .../tools/analysis/massif-visualizer/default.nix       |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/massif-visualizer/cmake-minimum-required.patch

diff --git a/pkgs/development/tools/analysis/massif-visualizer/cmake-minimum-required.patch b/pkgs/development/tools/analysis/massif-visualizer/cmake-minimum-required.patch
new file mode 100644
index 000000000000..0f7d6e87b040
--- /dev/null
+++ b/pkgs/development/tools/analysis/massif-visualizer/cmake-minimum-required.patch
@@ -0,0 +1,10 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index d7067dc..337c4ea 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 2.8.12 FATAL_ERROR)
++cmake_minimum_required(VERSION 3.10)
+ project(massif-visualizer)
+ 
+ set(QT_MIN_VERSION "5.2.0")
diff --git a/pkgs/development/tools/analysis/massif-visualizer/default.nix b/pkgs/development/tools/analysis/massif-visualizer/default.nix
index d459bd320ac1..e20b252ae02d 100644
--- a/pkgs/development/tools/analysis/massif-visualizer/default.nix
+++ b/pkgs/development/tools/analysis/massif-visualizer/default.nix
@@ -25,6 +25,8 @@ mkDerivation rec {
     sha256 = "0v8z6r9gngzckvqyxjm9kp7hilwfqibyk2f9vag9l98ar0iwr97q";
   };
 
+  patches = [ ./cmake-minimum-required.patch ];
+
   nativeBuildInputs = [
     extra-cmake-modules
     shared-mime-info
