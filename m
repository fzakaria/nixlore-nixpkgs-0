From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tslib: add tslib-1.23-cmake4.patch
Date: Sat, 30 Aug 2025 14:45:22 +0000
Message-ID: <438633.patch.c54604e28644@nixpkgs.nixlore.dev>
In-Reply-To: <438633@nixpkgs.nixlore.dev>
References: <438633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438633/commits/c54604e28644719c3bccf943ea59ec0938851dd1
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tslib/package.nix             |  5 +++++
 pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch | 11 +++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch

diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
index b4e4a575dd01..ec21279b1272 100644
--- a/pkgs/by-name/ts/tslib/package.nix
+++ b/pkgs/by-name/ts/tslib/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2YJDADh/WCksAEIjngAdji98YGmwjpvxSBZkxAwFc7k=";
   };
 
+  patches = [
+    # CMake 4 dropped support of versions lower than 3.5
+    ./tslib-1.23-cmake4.patch
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch b/pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch
new file mode 100644
index 000000000000..d9f6b3ce0c5d
--- /dev/null
+++ b/pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch
@@ -0,0 +1,11 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -8,7 +8,7 @@
+ #
+ #
+ 
+-cmake_minimum_required(VERSION 3.3)
++cmake_minimum_required(VERSION 3.10)
+ 
+ project(tslib LANGUAGES C)
+ 
\ No newline at end of file
