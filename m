From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pamix: fix cmake 4 compatibility
Date: Thu, 09 Oct 2025 21:21:29 +0000
Message-ID: <450449.patch.eb6f70f2a9d6@nixpkgs.nixlore.dev>
In-Reply-To: <450449@nixpkgs.nixlore.dev>
References: <450449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450449/commits/eb6f70f2a9d681687ab38a3722996a8c26123775
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pamix/cmake-v4.patch | 19 +++++++++++++++++++
 pkgs/by-name/pa/pamix/package.nix    |  6 ++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/pa/pamix/cmake-v4.patch

diff --git a/pkgs/by-name/pa/pamix/cmake-v4.patch b/pkgs/by-name/pa/pamix/cmake-v4.patch
new file mode 100644
index 000000000000..60449298108d
--- /dev/null
+++ b/pkgs/by-name/pa/pamix/cmake-v4.patch
@@ -0,0 +1,19 @@
+From 00dc4f44c60e364ad898311677e4d1c8b026e1e0 Mon Sep 17 00:00:00 2001
+From: Skoh <101289702+SkohTV@users.noreply.github.com>
+Date: Thu, 9 Oct 2025 16:54:07 -0400
+Subject: [PATCH] Increase cmake_minimum_required: 2.8 -> 3.10
+
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ca6c3f8..edaf584 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 2.8)
++cmake_minimum_required(VERSION 2.8...3.10)
+ project(pamix C)
+ 
+ set(CMAKE_C_STANDARD 99)
diff --git a/pkgs/by-name/pa/pamix/package.nix b/pkgs/by-name/pa/pamix/package.nix
index 84398e33a790..b00acd585f27 100644
--- a/pkgs/by-name/pa/pamix/package.nix
+++ b/pkgs/by-name/pa/pamix/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace CMakeLists.txt --replace-fail "/etc" "$out/etc/xdg"
   '';
 
+  patches = [
+    # fix for CMake v4
+    # https://github.com/patroclos/PAmix/pull/83
+    ./cmake-v4.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
