From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schroot: adapt to boost 1.89
Date: Thu, 09 Apr 2026 21:25:47 +0000
Message-ID: <508442.patch.1456493aa836@nixpkgs.nixlore.dev>
In-Reply-To: <508442@nixpkgs.nixlore.dev>
References: <508442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508442/commits/1456493aa83668fe7bfd2a791058985afb602dba
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schroot/boost-1.89.patch | 11 +++++++++++
 pkgs/by-name/sc/schroot/package.nix      |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/by-name/sc/schroot/boost-1.89.patch

diff --git a/pkgs/by-name/sc/schroot/boost-1.89.patch b/pkgs/by-name/sc/schroot/boost-1.89.patch
new file mode 100644
index 000000000000..323537190e7c
--- /dev/null
+++ b/pkgs/by-name/sc/schroot/boost-1.89.patch
@@ -0,0 +1,11 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -59,7 +59,7 @@
+ 
+ include(FindBoost)
+ find_package(Boost REQUIRED
+-             COMPONENTS filesystem system iostreams program_options regex)
++             COMPONENTS filesystem iostreams program_options regex)
+ 
+ # HEADER CHECKS
+ include(CheckIncludeFileCXX)
diff --git a/pkgs/by-name/sc/schroot/package.nix b/pkgs/by-name/sc/schroot/package.nix
index 7046d2344fbf..4938ac049910 100644
--- a/pkgs/by-name/sc/schroot/package.nix
+++ b/pkgs/by-name/sc/schroot/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation {
     ./fix-absolute-paths.patch
     ./fix-boost-includes.patch
     ./bump-cmake-minimum.patch
+    ./boost-1.89.patch
   ];
 
   nativeBuildInputs = [
