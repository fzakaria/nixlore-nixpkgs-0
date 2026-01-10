From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] treewide: rename all references to xorg.xhost to xhost
Date: Sat, 10 Jan 2026 21:51:38 +0000
Message-ID: <478832.patch.cf72475ac1bb@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/cf72475ac1bb94b70ad4e1fe95f519cef15982bd
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/eg/ego/package.nix       | 4 ++--
 pkgs/by-name/ex/exegol/package.nix    | 4 ++--
 pkgs/by-name/ex/exegol4/package.nix   | 4 ++--
 pkgs/by-name/x1/x11docker/package.nix | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix   | 3 ++-
 5 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/eg/ego/package.nix b/pkgs/by-name/eg/ego/package.nix
index cdf162f1f23a..73eeae6cbb6c 100644
--- a/pkgs/by-name/eg/ego/package.nix
+++ b/pkgs/by-name/eg/ego/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   acl,
-  xorg,
+  xhost,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    wrapProgram $out/bin/ego --prefix PATH : ${lib.makeBinPath [ xorg.xhost ]}
+    wrapProgram $out/bin/ego --prefix PATH : ${lib.makeBinPath [ xhost ]}
   '';
 
   meta = {
diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 8d4937f0fa31..602b12276abf 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  xorg,
+  xhost,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "exegol";
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication rec {
       supabase
     ]
     ++ pyjwt.optional-dependencies.crypto
-    ++ [ xorg.xhost ]
+    ++ [ xhost ]
     ++ lib.optional (!stdenv.hostPlatform.isLinux) tzlocal;
 
   doCheck = true;
diff --git a/pkgs/by-name/ex/exegol4/package.nix b/pkgs/by-name/ex/exegol4/package.nix
index fd0b774384bd..9a3bfaed5d9e 100644
--- a/pkgs/by-name/ex/exegol4/package.nix
+++ b/pkgs/by-name/ex/exegol4/package.nix
@@ -2,7 +2,7 @@
   fetchPypi,
   lib,
   python3Packages,
-  xorg,
+  xhost,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "exegol";
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
       argcomplete
       tzlocal
     ]
-    ++ [ xorg.xhost ];
+    ++ [ xhost ];
 
   doCheck = true;
 
diff --git a/pkgs/by-name/x1/x11docker/package.nix b/pkgs/by-name/x1/x11docker/package.nix
index 1860b1ad91a7..2b7490db1b0f 100644
--- a/pkgs/by-name/x1/x11docker/package.nix
+++ b/pkgs/by-name/x1/x11docker/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nx-libs,
   xorg,
+  xhost,
   xdpyinfo,
   xauth,
   libxcvt,
@@ -50,7 +51,7 @@ stdenv.mkDerivation {
           iproute2
           nx-libs
           xdpyinfo
-          xorg.xhost
+          xhost
           xorg.xinit
           python3
           jq
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 52ca9ab004cf..811cd8a626c6 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xhost,
   xgamma,
   xfs,
   xeyes,
@@ -163,7 +164,7 @@ let
     xeyes
     xfs
     xgamma
-    xorg.xhost
+    xhost
     xorg.xinput
     xorg.xkbcomp
     xorg.xkbevd
