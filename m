From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] treewide: add passthru.saneBackendNames to SANE backend packages
Date: Tue, 03 Nov 2026 15:15:46 +0000
Message-ID: <582714.patch.6cd12581e718@nixpkgs.nixlore.dev>
In-Reply-To: <582714@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714/commits/6cd12581e718111fb2e4842e484fbc79196ec0b8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a little tool that is going to help us later.
---
 pkgs/by-name/ep/epkowa/package.nix       | 6 ++++--
 pkgs/by-name/ep/epsonscan2/package.nix   | 2 ++
 pkgs/by-name/hp/hplip/package.nix        | 2 ++
 pkgs/by-name/sa/sane-airscan/package.nix | 2 ++
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
index 7d6a59a9f96c..719e8a89fa8c 100644
--- a/pkgs/by-name/ep/epkowa/package.nix
+++ b/pkgs/by-name/ep/epkowa/package.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -p $out/etc/sane.d
     cp backend/epkowa.conf $out/etc/sane.d
-    echo "epkowa" > $out/etc/sane.d/dll.conf
     ln -s ${iscan-data}/share/iscan-data $out/share/iscan-data
     mkdir -p $out/lib/iscan
   ''
@@ -135,7 +134,10 @@ stdenv.mkDerivation rec {
     '') plugins'
   );
 
-  passthru.plugins = callPackages ./plugins.nix { inherit common_meta; };
+  passthru = {
+    plugins = callPackages ./plugins.nix { inherit common_meta; };
+    saneBackendNames = [ "epkowa" ];
+  };
 
   meta = common_meta // {
     description = "sane-epkowa backend for some epson scanners";
diff --git a/pkgs/by-name/ep/epsonscan2/package.nix b/pkgs/by-name/ep/epsonscan2/package.nix
index 7883377b5e94..1c5f261fe337 100644
--- a/pkgs/by-name/ep/epsonscan2/package.nix
+++ b/pkgs/by-name/ep/epsonscan2/package.nix
@@ -149,6 +149,8 @@ stdenv.mkDerivation {
     })
   ];
 
+  passthru.saneBackendNames = [ "epsonscan2" ];
+
   meta = {
     inherit description;
     mainProgram = "epsonscan2";
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 55c276844511..a1ba05bc6115 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -359,6 +359,8 @@ python3Packages.buildPythonApplication {
     "lib/sane"
   ];
 
+  passthru.saneBackendNames = [ "hpaio" ];
+
   meta = {
     description = "Print, scan and fax HP drivers for Linux";
     homepage = "https://developers.hp.com/hp-linux-imaging-and-printing";
diff --git a/pkgs/by-name/sa/sane-airscan/package.nix b/pkgs/by-name/sa/sane-airscan/package.nix
index c0313017e23d..a7513a643b14 100644
--- a/pkgs/by-name/sa/sane-airscan/package.nix
+++ b/pkgs/by-name/sa/sane-airscan/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-LgheG67QVH9gcXLCgrmpXvE39n3H6ub1k4PYTpcGDxM=";
   };
 
+  passthru.saneBackendNames = [ "airscan" ];
+
   meta = {
     homepage = "https://github.com/alexpevzner/sane-airscan";
     description = "Scanner Access Now Easy - Apple AirScan (eSCL) driver";
