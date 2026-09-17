From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jami: 20260811.0 -> 20260917.0
Date: Thu, 17 Sep 2026 10:14:26 +0000
Message-ID: <564162.patch.f48d4e7d8557@nixpkgs.nixlore.dev>
In-Reply-To: <564162@nixpkgs.nixlore.dev>
References: <564162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564162/commits/f48d4e7d8557f3002d6e1340a30d8a1424adccec
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jami/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ja/jami/package.nix b/pkgs/by-name/ja/jami/package.nix
index fb89a3267759..e12b5809061e 100644
--- a/pkgs/by-name/ja/jami/package.nix
+++ b/pkgs/by-name/ja/jami/package.nix
@@ -33,6 +33,7 @@
   udev,
   webrtc-audio-processing_0_3,
   yaml-cpp,
+  yffi,
   zlib,
 
   # for dhtnet
@@ -63,14 +64,14 @@
 
 stdenv.mkDerivation rec {
   pname = "jami";
-  version = "20260811.0";
+  version = "20260917.0";
 
   src = fetchFromGitLab {
     domain = "git.jami.net";
     owner = "savoirfairelinux";
     repo = "jami-client-qt";
     rev = "stable/${version}";
-    hash = "sha256-6MywBm2kT1VJmgHEGKifcrHxG08s53fqfPYSfsFxgFk=";
+    hash = "sha256-UkI289nCYfqkSmKwoaFBTvx29gw/nkh3Zt0hOd629Dk=";
     fetchSubmodules = true;
   };
 
@@ -204,6 +205,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     echo 'const char VERSION_STRING[] = "${version}";' > src/app/version.h
+    rm -rf daemon/contrib
   '';
 
   dontWrapGApps = true;
@@ -254,6 +256,7 @@ stdenv.mkDerivation rec {
     udev
     webrtc-audio-processing_0_3
     yaml-cpp
+    yffi
     zlib
     zxing-cpp
   ]
@@ -274,16 +277,13 @@ stdenv.mkDerivation rec {
   );
 
   cmakeFlags = [
+    "-DYRS_INCLUDE_DIR=${yffi}/include"
+    "-DYRS_LIBRARY=${yffi}/lib"
     (lib.cmakeBool "DWITH_WEBENGINE" withWebengine)
   ];
 
   env.NIX_LDFLAGS = "-lz";
 
-  qtWrapperArgs = [
-    # With wayland the titlebar is not themed and the wmclass is wrong.
-    "--set-default QT_QPA_PLATFORM xcb"
-  ];
-
   preFixup = ''
     qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
