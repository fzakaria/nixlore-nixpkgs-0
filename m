From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mspds: drop
Date: Sun, 15 Nov 2026 12:30:11 +0000
Message-ID: <588579.patch.ac683fe3dfb0@nixpkgs.nixlore.dev>
In-Reply-To: <588579@nixpkgs.nixlore.dev>
References: <588579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588579/commits/ac683fe3dfb0a625bd5b0fd31aaacde469114cf2
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its broken and has been broken since 2024
x86_64-linux: https://hydra.nixos.org/job/nixpkgs/unstable/mspds.x86_64-linux
aarch64-linux: https://hydra.nixos.org/job/nixpkgs/unstable/mspds.aarch64-linux
aarch64-darwin: https://hydra.nixos.org/job/nixpkgs/unstable/mspds.aarch64-darwin
---
 pkgs/by-name/ms/mspds/bsl430.patch | 51 -------------------
 pkgs/by-name/ms/mspds/package.nix  | 78 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 3 files changed, 1 insertion(+), 129 deletions(-)
 delete mode 100644 pkgs/by-name/ms/mspds/bsl430.patch
 delete mode 100644 pkgs/by-name/ms/mspds/package.nix

diff --git a/pkgs/by-name/ms/mspds/bsl430.patch b/pkgs/by-name/ms/mspds/bsl430.patch
deleted file mode 100644
index 6c57fb040e26..000000000000
--- a/pkgs/by-name/ms/mspds/bsl430.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-diff -ruN a/Makefile b/Makefile
---- a/Makefile	2020-06-03 16:10:18.000000000 -0700
-+++ b/Makefile	2020-07-21 18:03:12.464121056 -0700
-@@ -42,7 +42,7 @@
- 
- PLATFORM := $(shell uname -s)
- ifeq ($(PLATFORM),Linux)
--	CXX:= g++
-+	CXX?= g++
- 	
- 	STATICOUTPUT := linux64
- 
-@@ -68,7 +68,7 @@
- 
- 	HIDOBJ := $(LIBTHIRD)/hid-libusb.o
- else
--	CXX:= clang++
-+	CXX?= clang++
- 
- 	OUTPUT := libmsp430.dylib
- 	STATICOUTPUT := mac64
-@@ -134,7 +134,7 @@
- 	$(CXX) -c -o $@ $< $(USE_PCH) $(CXXFLAGS) $(INCLUDES) $(DEFINES)
- 
- $(BSLLIB):
--	$(MAKE) -C ./ThirdParty/BSL430_DLL
-+	$(MAKE) -C ./ThirdParty/BSL430_DLL OUTPUT=../../$(BSLLIB)
- 
- install:
- 	cp $(OUTPUT) /usr/local/lib/
-diff -ruN a/ThirdParty/BSL430_DLL/Makefile b/ThirdParty/BSL430_DLL/Makefile
---- a/ThirdParty/BSL430_DLL/Makefile	2019-11-18 13:16:00.000000000 -0800
-+++ b/ThirdParty/BSL430_DLL/Makefile	2020-07-21 18:02:55.987782494 -0700
-@@ -36,7 +36,7 @@
- 
- PLATFORM := $(shell uname -s)
- ifeq ($(PLATFORM),Linux)
--	CXX:= g++
-+	CXX?= g++
- 
- 	ifdef BIT32
- 	CXXFLAGS += -m32
-@@ -47,7 +47,7 @@
- 	INCLUDES += -I$(BOOST_DIR)
- 	endif
- else
--	CXX:= clang++
-+	CXX?= clang++
- 
- 	ifdef BOOST_DIR
- 	INCLUDES += -I$(BOOST_DIR)/include
diff --git a/pkgs/by-name/ms/mspds/package.nix b/pkgs/by-name/ms/mspds/package.nix
deleted file mode 100644
index 3d87128b1cbb..000000000000
--- a/pkgs/by-name/ms/mspds/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  unzip,
-  boost,
-  pugixml,
-  hidapi,
-  libusb1 ? null,
-}:
-
-assert stdenv.hostPlatform.isLinux -> libusb1 != null;
-
-let
-  hidapiDriver = lib.optionalString stdenv.hostPlatform.isLinux "-libusb";
-
-in
-stdenv.mkDerivation {
-  pname = "msp-debug-stack";
-  version = "3.15.1.1";
-
-  src = fetchurl {
-    url = "https://software-dl.ti.com/msp430/msp430_public_sw/mcu/msp430/MSPDS/3_15_1_001/export/MSPDebugStack_OS_Package_3_15_1_1.zip";
-    sha256 = "1j5sljqwc20zrb50mrji4mnmw5i680qc7n0lb0pakrrxqjc9m9g3";
-  };
-  sourceRoot = ".";
-
-  enableParallelBuilding = true;
-  libName = "libmsp430${stdenv.hostPlatform.extensions.sharedLibrary}";
-  makeFlags = [
-    "OUTPUT=$(libName)"
-    "HIDOBJ="
-  ];
-
-  env = {
-    NIX_LDFLAGS = toString [
-      "-lpugixml"
-      "-lhidapi${hidapiDriver}"
-    ];
-    NIX_CFLAGS_COMPILE = toString [
-      "-I${hidapi}/include/hidapi"
-    ];
-  };
-
-  patches = [ ./bsl430.patch ];
-
-  preBuild = ''
-    rm ThirdParty/src/pugixml.cpp
-    rm ThirdParty/include/pugi{config,xml}.hpp
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    makeFlagsArray+=(OUTNAME="-install_name ")
-  '';
-
-  installPhase = ''
-    install -Dm0755 -t $out/lib $libName
-    install -Dm0644 -t $out/include DLL430_v3/include/*.h
-  '';
-
-  nativeBuildInputs = [ unzip ];
-  buildInputs = [
-    boost
-    hidapi
-    pugixml
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux libusb1;
-
-  meta = {
-    # last successful hydra build on darwin and aarch64-linux were in 2024
-    broken =
-      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    description = "TI MSP430 FET debug driver";
-    homepage = "https://www.ti.com/tool/MSPDS";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ aerialx ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 557ba67644c5..38aceb62cf69 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1888,6 +1888,7 @@ mapAliases {
   msalsdk-dbusclient = throw "'msalsdk-dbusclient' has been removed, as it is no longer needed by 'intune-portal'"; # Added 2026-02-11
   msgpack = throw "msgpack has been split into msgpack-c and msgpack-cxx"; # Added 2025-09-14
   msp430NewlibCross = throw "'msp430NewlibCross' has been renamed to/replaced by 'msp430Newlib'"; # Converted to throw 2025-10-27
+  mspds = throw "'mspds' has been removed because it hasn't been building in 2 years. 'mspds-bin' is still available"; # Added 2026-11-15
   mtpfs = throw "'mtpfs' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # Added 2026-08-05
   mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
   multipass = throw "multipass was dropped since it was unmaintained."; # Added 2025-11-29
