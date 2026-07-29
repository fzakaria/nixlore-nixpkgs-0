From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] soapyuhd: pin to C++20
Date: Wed, 29 Jul 2026 15:22:16 +0000
Message-ID: <547121.patch.8550cbeebd3a@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121/commits/8550cbeebd3ad65a59c28dec7e227dfed7109400
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SoapyUHD originally pinned C++14 as that was required by UHD, but UHD
4.10 now requires C++20. We pin that instead, along with a vendored PR
required to allow it to compile with modern Boost.
---
 .../so/soapyuhd/boost-lexical-cast.patch      | 38 +++++++++++++++++++
 pkgs/by-name/so/soapyuhd/package.nix          | 11 ++++++
 pkgs/by-name/uh/uhd/package.nix               |  4 ++
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/so/soapyuhd/boost-lexical-cast.patch

diff --git a/pkgs/by-name/so/soapyuhd/boost-lexical-cast.patch b/pkgs/by-name/so/soapyuhd/boost-lexical-cast.patch
new file mode 100644
index 000000000000..139ef09f8b1f
--- /dev/null
+++ b/pkgs/by-name/so/soapyuhd/boost-lexical-cast.patch
@@ -0,0 +1,38 @@
+From 8b86a301540566dad533119a4d3fc6ec721e08ab Mon Sep 17 00:00:00 2001
+From: Martin Pluskal <martin@pluskal.org>
+Date: Thu, 18 Jun 2026 19:47:28 +0200
+Subject: [PATCH] Include <boost/lexical_cast.hpp> explicitly
+
+UHDSoapyDevice.cpp and SoapyUHDDevice.cpp use boost::lexical_cast but
+relied on it being pulled in transitively by another boost header.
+Recent Boost no longer does so, breaking the build with
+'lexical_cast is not a member of boost'. Include it directly.
+---
+ SoapyUHDDevice.cpp | 1 +
+ UHDSoapyDevice.cpp | 1 +
+ 2 files changed, 2 insertions(+)
+
+diff --git a/SoapyUHDDevice.cpp b/SoapyUHDDevice.cpp
+index 41140a8..673f06c 100644
+--- a/SoapyUHDDevice.cpp
++++ b/SoapyUHDDevice.cpp
+@@ -22,6 +22,7 @@
+ #include <uhd/version.hpp>
+ #include <cctype>
+ #include <iostream>
++#include <boost/lexical_cast.hpp>
+ 
+ /***********************************************************************
+  * Stream wrapper
+diff --git a/UHDSoapyDevice.cpp b/UHDSoapyDevice.cpp
+index 88641c5..8ed6574 100644
+--- a/UHDSoapyDevice.cpp
++++ b/UHDSoapyDevice.cpp
+@@ -37,6 +37,7 @@
+ #include <boost/bind.hpp>
+ #include <boost/weak_ptr.hpp>
+ #include <boost/algorithm/string.hpp>
++#include <boost/lexical_cast.hpp>
+ 
+ #include <algorithm>
+ #include <cctype>
diff --git a/pkgs/by-name/so/soapyuhd/package.nix b/pkgs/by-name/so/soapyuhd/package.nix
index d104a71165a0..58e39cc6084c 100644
--- a/pkgs/by-name/so/soapyuhd/package.nix
+++ b/pkgs/by-name/so/soapyuhd/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation {
     hash = "sha256-/hJ78dUL477gX3c2kV8kUknIk01PUf+ie1Gl7Ujq1Ac=";
   };
 
+  # Newer versions of Boost do not pull in boost::lexical_cast transitively, so
+  # it must be explicitly specified.
+  # Vendored from https://github.com/pothosware/SoapyUHD/pull/76
+  patches = [ ./boost-lexical-cast.patch ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -33,8 +38,14 @@ stdenv.mkDerivation {
 
   cmakeFlags = [ "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/" ];
 
+  # SoapyUHD was originally pinned to C++14 as that was required by UHD at the
+  # time, but UHD 4.10 upgrades to C++20, so we switch to that here as well.
+  # https://github.com/pothosware/SoapyUHD/commit/1f7b6fa245f782e5d18453f5cbc6d9f27e6b26df
   postPatch = ''
     sed -i "s:DESTINATION .*uhd/modules:DESTINATION $out/lib/uhd/modules:" CMakeLists.txt
+
+    substituteInPlace CMakeLists.txt --replace-fail \
+      "set(CMAKE_CXX_STANDARD 14)" "set(CMAKE_CXX_STANDARD 20)"
   '';
 
   meta = {
diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
index 926622611cf2..190171dc6115 100644
--- a/pkgs/by-name/uh/uhd/package.nix
+++ b/pkgs/by-name/uh/uhd/package.nix
@@ -30,6 +30,8 @@
   enableN320 ? true,
   enableE300 ? true,
   enableE320 ? true,
+  # passthru.tests
+  soapyuhd,
 }:
 
 let
@@ -224,6 +226,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  passthru.tests = { inherit soapyuhd; };
+
   meta = {
     description = "USRP Hardware Driver (for Software Defined Radio)";
     longDescription = ''
