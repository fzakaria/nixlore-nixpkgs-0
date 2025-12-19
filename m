From: =?utf-8?q?=D0=A1=D1=83=D1=85=D0=B0=D1=80=D0=B8=D0=BA?= <65870+suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapysdrplay: 0.4.0 -> 0.5.2
Date: Fri, 19 Dec 2025 23:17:09 +0000
Message-ID: <472544.patch.f3c3d35bf2fd@nixpkgs.nixlore.dev>
In-Reply-To: <472544@nixpkgs.nixlore.dev>
References: <472544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472544/commits/f3c3d35bf2fd2b7e0c470e8651ca2d2d87c27630
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapysdrplay/cmake.patch | 13 +++++++++++++
 pkgs/by-name/so/soapysdrplay/package.nix | 12 +++++++-----
 2 files changed, 20 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/so/soapysdrplay/cmake.patch

diff --git a/pkgs/by-name/so/soapysdrplay/cmake.patch b/pkgs/by-name/so/soapysdrplay/cmake.patch
new file mode 100644
index 000000000000..7c23cd898e72
--- /dev/null
+++ b/pkgs/by-name/so/soapysdrplay/cmake.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1ca2171..2928008 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,7 +1,7 @@
+ ########################################################################
+ # Build Soapy SDR support module for SDRplay (API version 3)
+ ########################################################################
+-cmake_minimum_required(VERSION 2.8.12)
++cmake_minimum_required(VERSION 3.10)
+ project(SoapySDRPlay CXX)
+ 
+ find_package(SoapySDR "0.4.0" NO_MODULE REQUIRED)
diff --git a/pkgs/by-name/so/soapysdrplay/package.nix b/pkgs/by-name/so/soapysdrplay/package.nix
index 26613cb26d42..49ab83e807e1 100644
--- a/pkgs/by-name/so/soapysdrplay/package.nix
+++ b/pkgs/by-name/so/soapysdrplay/package.nix
@@ -8,17 +8,19 @@
   sdrplay,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "soapysdr-sdrplay3";
-  version = "0.4.0";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapySDRPlay3";
-    rev = "soapy-sdrplay3-${version}";
-    sha256 = "sha256-WMcAw0uR2o2SrQR4mBtdVEZlJ/ZXRqwo6zMJNsB/5U4=";
+    rev = "soapy-sdrplay3-${finalAttrs.version}";
+    sha256 = "sha256-5XBOUhI/37sMfdVEb19zWU00/j+Nb30wsP5CXjJ+sJY=";
   };
 
+  patches = [ ./cmake.patch ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -40,4 +42,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.pmenke ];
     platforms = lib.platforms.linux;
   };
-}
+})
