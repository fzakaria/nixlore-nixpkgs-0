From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kgraphviewer: fix build with CMake 4
Date: Mon, 27 Oct 2025 15:36:26 +0000
Message-ID: <456230.patch.2f5b43c1c203@nixpkgs.nixlore.dev>
In-Reply-To: <456230@nixpkgs.nixlore.dev>
References: <456230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456230/commits/2f5b43c1c203d165c5b13a18cea20fb08d7eab5b
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/445447
---
 .../kg/kgraphviewer/cmake-minimum-required.patch       | 10 ++++++++++
 pkgs/by-name/kg/kgraphviewer/package.nix               |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/kg/kgraphviewer/cmake-minimum-required.patch

diff --git a/pkgs/by-name/kg/kgraphviewer/cmake-minimum-required.patch b/pkgs/by-name/kg/kgraphviewer/cmake-minimum-required.patch
new file mode 100644
index 000000000000..19ca4a46ec88
--- /dev/null
+++ b/pkgs/by-name/kg/kgraphviewer/cmake-minimum-required.patch
@@ -0,0 +1,10 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 03dfe43..33553f8 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 3.0)
++cmake_minimum_required(VERSION 3.10)
+ cmake_policy(SET CMP0048 NEW)
+ project(kgraphviewer VERSION "2.4.3")
+ set(KGRAPHVIEWERLIB_SOVERION 3)
diff --git a/pkgs/by-name/kg/kgraphviewer/package.nix b/pkgs/by-name/kg/kgraphviewer/package.nix
index 27320c563890..797ed6c7fb30 100644
--- a/pkgs/by-name/kg/kgraphviewer/package.nix
+++ b/pkgs/by-name/kg/kgraphviewer/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     sha256 = "1h6pgg89gvxl8gw7wmkabyqqrzad5pxyv5lsmn1fl4ir8lcc5q2l";
   };
 
+  patches = [ ./cmake-minimum-required.patch ];
+
   buildInputs = [
     libsForQt5.qtbase
     libsForQt5.qtsvg
