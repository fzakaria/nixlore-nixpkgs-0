From: "pmenke" <info@pmenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soapysdr-sdrplay3: fix cmake minimum version
Date: Thu, 25 Sep 2025 13:48:28 +0000
Message-ID: <446040.patch.e2db5663aeda@nixpkgs.nixlore.dev>
In-Reply-To: <446040@nixpkgs.nixlore.dev>
References: <446040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446040/commits/e2db5663aeda2bd61af8383181db1ca4359493ec
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

taken from #472544
---
 pkgs/by-name/so/soapysdrplay/cmake.patch | 13 +++++++++++++
 pkgs/by-name/so/soapysdrplay/package.nix |  8 +++++---
 2 files changed, 18 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/so/soapysdrplay/cmake.patch

diff --git a/pkgs/by-name/so/soapysdrplay/cmake.patch b/pkgs/by-name/so/soapysdrplay/cmake.patch
new file mode 100644
index 000000000000..eebd4d7ec1ee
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
\ No newline at end of file
diff --git a/pkgs/by-name/so/soapysdrplay/package.nix b/pkgs/by-name/so/soapysdrplay/package.nix
index b1ad4251e632..e30f18451336 100644
--- a/pkgs/by-name/so/soapysdrplay/package.nix
+++ b/pkgs/by-name/so/soapysdrplay/package.nix
@@ -8,17 +8,19 @@
   sdrplay,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "soapysdr-sdrplay3";
   version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapySDRPlay3";
-    rev = "soapy-sdrplay3-${version}";
+    rev = "soapy-sdrplay3-${finalAttrs.version}";
     hash = "sha256-5XBOUhI/37sMfdVEb19zWU00/j+Nb30wsP5CXjJ+sJY=";
   };
 
+  patches = [ ./cmake.patch ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -45,4 +47,4 @@ stdenv.mkDerivation rec {
       "aarch64-darwin"
     ];
   };
-}
+})
