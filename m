From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tslib: 1.23 -> 1.24
Date: Sun, 09 Nov 2025 21:28:59 +0000
Message-ID: <460163.patch.fd8857715ae8@nixpkgs.nixlore.dev>
In-Reply-To: <460163@nixpkgs.nixlore.dev>
References: <460163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460163/commits/fd8857715ae8d0fa963b62deeb91a9bd3d1e9afb
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tslib/package.nix             |  9 ++-------
 pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch | 11 -----------
 2 files changed, 2 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch

diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
index ec21279b1272..58a3c1ff0112 100644
--- a/pkgs/by-name/ts/tslib/package.nix
+++ b/pkgs/by-name/ts/tslib/package.nix
@@ -8,20 +8,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tslib";
-  version = "1.23";
+  version = "1.24";
 
   src = fetchFromGitHub {
     owner = "libts";
     repo = "tslib";
     tag = finalAttrs.version;
-    hash = "sha256-2YJDADh/WCksAEIjngAdji98YGmwjpvxSBZkxAwFc7k=";
+    hash = "sha256-WrzOTZlceYnFXi5AI5vb+ZDSRoqUDk/yyCdBUWKn0sM=";
   };
 
-  patches = [
-    # CMake 4 dropped support of versions lower than 3.5
-    ./tslib-1.23-cmake4.patch
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch b/pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch
deleted file mode 100644
index d9f6b3ce0c5d..000000000000
--- a/pkgs/by-name/ts/tslib/tslib-1.23-cmake4.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -8,7 +8,7 @@
- #
- #
- 
--cmake_minimum_required(VERSION 3.3)
-+cmake_minimum_required(VERSION 3.10)
- 
- project(tslib LANGUAGES C)
- 
\ No newline at end of file
