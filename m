From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x2t: 9.1.0 -> 9.2.1
Date: Sat, 20 Dec 2025 15:34:53 +0000
Message-ID: <472732.patch.655248df50fb@nixpkgs.nixlore.dev>
In-Reply-To: <472732@nixpkgs.nixlore.dev>
References: <472732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472732/commits/655248df50fb1383dc8b13776bf472f7da0cc436
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x2t/package.nix | 40 +++++++++++++++++++--------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
index 098ebb24eaaf..3519c6886459 100644
--- a/pkgs/by-name/x2/x2t/package.nix
+++ b/pkgs/by-name/x2/x2t/package.nix
@@ -8,12 +8,14 @@
   glibc,
   harfbuzz,
   libheif,
+  nixosTests,
   x265,
   libde265,
   icu,
   jdk,
   lib,
-  nodejs,
+  # workaround https://github.com/NixOS/nixpkgs/issues/477805
+  nodejs_22,
   # needs to be static and built with MD2 support!
   openssl,
   pkg-config,
@@ -27,7 +29,7 @@
 
 let
   qmake = qt5.qmake;
-  libv8 = nodejs.libv8;
+  libv8 = nodejs_22.libv8;
   fixIcu = writeScript "fix-icu.sh" ''
     substituteInPlace \
       $BUILDRT/Common/3dParty/icu/icu.pri \
@@ -42,13 +44,6 @@ let
     "QMAKE_LFLAGS+=-licudata"
     "QMAKE_LFLAGS+=-L${icu}/lib"
   ];
-  # see core/Common/3dParty/html/fetch.sh
-  katana-parser-src = fetchFromGitHub {
-    owner = "jasenhuang";
-    repo = "katana-parser";
-    rev = "be6df458d4540eee375c513958dcb862a391cdd1";
-    hash = "sha256-SYJFLtrg8raGyr3zQIEzZDjHDmMmt+K0po3viipZW5c=";
-  };
   # see core/Common/3dParty/html/fetch.py
   gumbo-parser-src = fetchFromGitHub {
     owner = "google";
@@ -56,6 +51,13 @@ let
     rev = "aa91b27b02c0c80c482e24348a457ed7c3c088e0";
     hash = "sha256-+607iXJxeWKoCwb490pp3mqRZ1fWzxec0tJOEFeHoCs=";
   };
+  # see core/Common/3dParty/html/fetch.sh
+  katana-parser-src = fetchFromGitHub {
+    owner = "jasenhuang";
+    repo = "katana-parser";
+    rev = "be6df458d4540eee375c513958dcb862a391cdd1";
+    hash = "sha256-SYJFLtrg8raGyr3zQIEzZDjHDmMmt+K0po3viipZW5c=";
+  };
   # see build_tools scripts/core_common/modules/googletest.py
   googletest-src = fetchFromGitHub {
     owner = "google";
@@ -117,26 +119,29 @@ let
   qmakeFlags = [ ];
   dontStrip = false;
 
-  # Revisions that correspond to onlyoffice-documentserver 9.1.0
-  core-rev = "82e281cf6bf89498e4de6018423b36576706c2b6";
+  # Revisions that correspond to onlyoffice-documentserver 9.2.1
+  core-rev = "a22f0bfb6032e91f218951ef1c0fc29f6d1ceb36";
   core = fetchFromGitHub {
     owner = "ONLYOFFICE";
     repo = "core";
     # rev that the 'core' submodule in documentserver points at
     rev = core-rev;
-    hash = "sha256-LzbO2A29WxM0XTAO2LGTtg9omL0Pvoh+6+q3ux4i7do=";
+    hash = "sha256-RSoCRcUGnavcNdZEfmBdtxJbEXhiOvbA8IwSeGBkWcs=";
   };
   web-apps = buildNpmPackage (finalAttrs: {
     name = "onlyoffice-core-webapps";
 
+    # workaround for https://github.com/NixOS/nixpkgs/issues/477803
+    nodejs = nodejs_22;
+
     #src = /home/aengelen/d/onlyoffice/documentserver/web-apps;
     #sourceRoot = "/build/web-apps/build";
     src = fetchFromGitHub {
       owner = "ONLYOFFICE";
       repo = "web-apps";
       # rev that the 'web-apps' submodule in documentserver points at
-      rev = "f63e9674a5d2d2e5a660ab726ec00a359fc3c750";
-      hash = "sha256-kKm6+phd6a7kP/kv6/v/FFgh96Kbs6h6jIjpFtRJgps=";
+      rev = "c2074bbff69902490d49fa7fb511801a11c581f4";
+      hash = "sha256-i+m8a1b8RaVmyUAC+FiEdSyXmPWse9XaJaaLL7iq73o=";
     };
     sourceRoot = "${finalAttrs.src.name}/build";
 
@@ -175,8 +180,8 @@ let
       owner = "ONLYOFFICE";
       repo = "sdkjs";
       # rev that the 'sdkjs' submodule in documentserver points at
-      rev = "d169f841a7e9e46368c36236dd5820e3e10d4a98";
-      hash = "sha256-GQwzz3P49sWjCxh41zyuUs5MyMjBQXaMKzxUUTHq0UE=";
+      rev = "1e81e7e844fcc602c639067cce7d7726749dc11b";
+      hash = "sha256-9vDGU8paLUAk3GtLbawhog2EDtCVHzNPBjkryxyg6Gs=";
     };
     sourceRoot = "${finalAttrs.src.name}/build";
 
@@ -738,7 +743,7 @@ buildCoreComponent "X2tConverter/build/Qt" {
   pname = "x2t";
   # x2t is not 'directly' versioned, so we version it after the version
   # of documentserver it's pulled into as a submodule
-  version = "9.1.0";
+  version = "9.2.1";
 
   buildInputs = [
     unicodeConverter
@@ -814,6 +819,7 @@ buildCoreComponent "X2tConverter/build/Qt" {
     x2t = runCommand "x2t-test" { } ''
       (${x2t}/bin/x2t || true) | grep "OOX/binary file converter." && mkdir -p $out
     '';
+    nixos-module = nixosTests.onlyoffice;
   };
   passthru.components = {
     inherit
