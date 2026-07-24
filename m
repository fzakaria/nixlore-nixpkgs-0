From: "Bet4" <0xbet4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-video-*: disable bindnow hardening
Date: Fri, 24 Jul 2026 18:53:36 +0000
Message-ID: <545344.patch.506ca1055868@nixpkgs.nixlore.dev>
In-Reply-To: <545344@nixpkgs.nixlore.dev>
References: <545344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545344/commits/506ca1055868ff03218c48644abd9709a276d502
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-video-apm/package.nix           | 4 ++++
 pkgs/by-name/xf/xf86-video-ark/package.nix           | 4 ++++
 pkgs/by-name/xf/xf86-video-ast/package.nix           | 4 ++++
 pkgs/by-name/xf/xf86-video-ati/package.nix           | 4 ++++
 pkgs/by-name/xf/xf86-video-chips/package.nix         | 4 ++++
 pkgs/by-name/xf/xf86-video-cirrus/package.nix        | 4 ++++
 pkgs/by-name/xf/xf86-video-fbdev/package.nix         | 4 ++++
 pkgs/by-name/xf/xf86-video-geode/package.nix         | 4 ++++
 pkgs/by-name/xf/xf86-video-i128/package.nix          | 4 ++++
 pkgs/by-name/xf/xf86-video-i740/package.nix          | 4 ++++
 pkgs/by-name/xf/xf86-video-intel/package.nix         | 4 ++++
 pkgs/by-name/xf/xf86-video-mga/package.nix           | 4 ++++
 pkgs/by-name/xf/xf86-video-neomagic/package.nix      | 4 ++++
 pkgs/by-name/xf/xf86-video-nested/package.nix        | 4 ++++
 pkgs/by-name/xf/xf86-video-nouveau/package.nix       | 4 ++++
 pkgs/by-name/xf/xf86-video-nv/package.nix            | 4 ++++
 pkgs/by-name/xf/xf86-video-omap/package.nix          | 4 ++++
 pkgs/by-name/xf/xf86-video-openchrome/package.nix    | 4 ++++
 pkgs/by-name/xf/xf86-video-qxl/package.nix           | 4 ++++
 pkgs/by-name/xf/xf86-video-r128/package.nix          | 4 ++++
 pkgs/by-name/xf/xf86-video-s3virge/package.nix       | 4 ++++
 pkgs/by-name/xf/xf86-video-savage/package.nix        | 4 ++++
 pkgs/by-name/xf/xf86-video-siliconmotion/package.nix | 4 ++++
 pkgs/by-name/xf/xf86-video-sis/package.nix           | 4 ++++
 pkgs/by-name/xf/xf86-video-sisusb/package.nix        | 4 ++++
 pkgs/by-name/xf/xf86-video-suncg6/package.nix        | 4 ++++
 pkgs/by-name/xf/xf86-video-sunffb/package.nix        | 4 ++++
 pkgs/by-name/xf/xf86-video-sunleo/package.nix        | 4 ++++
 pkgs/by-name/xf/xf86-video-tdfx/package.nix          | 4 ++++
 pkgs/by-name/xf/xf86-video-trident/package.nix       | 4 ++++
 pkgs/by-name/xf/xf86-video-vbox/package.nix          | 4 ++++
 pkgs/by-name/xf/xf86-video-vesa/package.nix          | 4 ++++
 pkgs/by-name/xf/xf86-video-vmware/package.nix        | 4 ++++
 pkgs/by-name/xf/xf86-video-voodoo/package.nix        | 4 ++++
 34 files changed, 136 insertions(+)

diff --git a/pkgs/by-name/xf/xf86-video-apm/package.nix b/pkgs/by-name/xf/xf86-video-apm/package.nix
index 8b7b8eb05028..909740eae556 100644
--- a/pkgs/by-name/xf/xf86-video-apm/package.nix
+++ b/pkgs/by-name/xf/xf86-video-apm/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Q10YmtxgWiFvMqvS0RKBhWPVqyFoWNjTe1RLvt7Kxlg=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-ark/package.nix b/pkgs/by-name/xf/xf86-video-ark/package.nix
index 8b3d6db048c4..122dc92db76e 100644
--- a/pkgs/by-name/xf/xf86-video-ark/package.nix
+++ b/pkgs/by-name/xf/xf86-video-ark/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-IE35hEZVsfxjwrNxV/xtw8bdox9pwlO/Ra8vkcK19pM=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-ast/package.nix b/pkgs/by-name/xf/xf86-video-ast/package.nix
index 541cc6da00bd..28b98991d749 100644
--- a/pkgs/by-name/xf/xf86-video-ast/package.nix
+++ b/pkgs/by-name/xf/xf86-video-ast/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Xz9ZvngAsEb/9+YOGOkJQIbFzofKw+2V6sST8Ry2tvo=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-ati/package.nix b/pkgs/by-name/xf/xf86-video-ati/package.nix
index 891d5ad53547..af1430205311 100644
--- a/pkgs/by-name/xf/xf86-video-ati/package.nix
+++ b/pkgs/by-name/xf/xf86-video-ati/package.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-q8+lMYS9tfO64xT7t6PYIqsARX8Dv/8uMTMeP1JCt08=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-chips/package.nix b/pkgs/by-name/xf/xf86-video-chips/package.nix
index fa91a6cfa777..9e6d71f4235b 100644
--- a/pkgs/by-name/xf/xf86-video-chips/package.nix
+++ b/pkgs/by-name/xf/xf86-video-chips/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MQ6aT+fWKFtpdzV40LzMrr046h0ZRmHi2sgWjuYUMq8=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-cirrus/package.nix b/pkgs/by-name/xf/xf86-video-cirrus/package.nix
index 12b80bd14a5e..fcd170a0fb8d 100644
--- a/pkgs/by-name/xf/xf86-video-cirrus/package.nix
+++ b/pkgs/by-name/xf/xf86-video-cirrus/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-7V3czOujUIKFe9UqNX4FwpDWq9XsZeaLRu9ALnZyRMw=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-fbdev/package.nix b/pkgs/by-name/xf/xf86-video-fbdev/package.nix
index b060c14cabb9..11501ded8676 100644
--- a/pkgs/by-name/xf/xf86-video-fbdev/package.nix
+++ b/pkgs/by-name/xf/xf86-video-fbdev/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JlSTosvQCiNeWbveYdj4+Ulgd/guc37xYUMaAhyS7K8=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-geode/package.nix b/pkgs/by-name/xf/xf86-video-geode/package.nix
index 12e7a188392b..d12e204faca4 100644
--- a/pkgs/by-name/xf/xf86-video-geode/package.nix
+++ b/pkgs/by-name/xf/xf86-video-geode/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-G0w6Ft172ar5dwR3NAu+8vuvJqWKaknmpbdThpPR+kY=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-i128/package.nix b/pkgs/by-name/xf/xf86-video-i128/package.nix
index 9210b92e9fb3..1779100e2d02 100644
--- a/pkgs/by-name/xf/xf86-video-i128/package.nix
+++ b/pkgs/by-name/xf/xf86-video-i128/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2yjzaJV5DIATEmByIZJXZyZ781lTUNzfafCmIlBSBRg=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-i740/package.nix b/pkgs/by-name/xf/xf86-video-i740/package.nix
index 1163bdf60e59..f6324ff3dbaa 100644
--- a/pkgs/by-name/xf/xf86-video-i740/package.nix
+++ b/pkgs/by-name/xf/xf86-video-i740/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wEpTkmzMjEebkPf6/69gjmDdJ0OQ3MrnosIXFIQor8A=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-intel/package.nix b/pkgs/by-name/xf/xf86-video-intel/package.nix
index 6ba5f0a24873..121f36cc60a7 100644
--- a/pkgs/by-name/xf/xf86-video-intel/package.nix
+++ b/pkgs/by-name/xf/xf86-video-intel/package.nix
@@ -56,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./use_crocus_and_iris.patch
   ];
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-mga/package.nix b/pkgs/by-name/xf/xf86-video-mga/package.nix
index ff0444ecfa53..4807816633a9 100644
--- a/pkgs/by-name/xf/xf86-video-mga/package.nix
+++ b/pkgs/by-name/xf/xf86-video-mga/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9DpqSyGTu4jOttZlF95/rpi2oEu+JPU3sniuHTatoRo=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-neomagic/package.nix b/pkgs/by-name/xf/xf86-video-neomagic/package.nix
index b7f6c97dd963..1d1ddefe37ed 100644
--- a/pkgs/by-name/xf/xf86-video-neomagic/package.nix
+++ b/pkgs/by-name/xf/xf86-video-neomagic/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-j1zhKGYmKADZ/6WuCQTca7l+rTgqlLhGoQvYhWxWAAE=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-nested/package.nix b/pkgs/by-name/xf/xf86-video-nested/package.nix
index 59e712a32050..fbba15e09958 100644
--- a/pkgs/by-name/xf/xf86-video-nested/package.nix
+++ b/pkgs/by-name/xf/xf86-video-nested/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation {
     hash = "sha256-EPQOcE23m6RSG05txjBjREBz9JlwZrmK4Rn6Fg2IyT4=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-nouveau/package.nix b/pkgs/by-name/xf/xf86-video-nouveau/package.nix
index 7763c58ed1bb..4e60a60812f4 100644
--- a/pkgs/by-name/xf/xf86-video-nouveau/package.nix
+++ b/pkgs/by-name/xf/xf86-video-nouveau/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-gsrq32h0EKesivMoNbe1Thlc7FfubmS6zdwQmMxHsOk=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-nv/package.nix b/pkgs/by-name/xf/xf86-video-nv/package.nix
index f06b600aab25..794f7d0d2b75 100644
--- a/pkgs/by-name/xf/xf86-video-nv/package.nix
+++ b/pkgs/by-name/xf/xf86-video-nv/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8I7PnxOPXrUv0Ezj1H2qgUQdRDE99znSqUaieP6Pu8s=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-omap/package.nix b/pkgs/by-name/xf/xf86-video-omap/package.nix
index 5c501140d302..a93c5fe741f5 100644
--- a/pkgs/by-name/xf/xf86-video-omap/package.nix
+++ b/pkgs/by-name/xf/xf86-video-omap/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5IffoBuSqSs0bQVCJHva/465KK0njrJyvG51dZX/rnM=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-openchrome/package.nix b/pkgs/by-name/xf/xf86-video-openchrome/package.nix
index 9e227ff23d34..9fdfe63fbf5c 100644
--- a/pkgs/by-name/xf/xf86-video-openchrome/package.nix
+++ b/pkgs/by-name/xf/xf86-video-openchrome/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Aa0Mhb6miSakAEZKCZ5/+n9oyCp4y4srq9ljRNqP7F4=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-qxl/package.nix b/pkgs/by-name/xf/xf86-video-qxl/package.nix
index 54c6d3865e18..6196486fc3c5 100644
--- a/pkgs/by-name/xf/xf86-video-qxl/package.nix
+++ b/pkgs/by-name/xf/xf86-video-qxl/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-g7NvAjmvPjyqUTXnZREDDs18O2e9Zl5hZeAza2a/1Jw=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-r128/package.nix b/pkgs/by-name/xf/xf86-video-r128/package.nix
index 7f3bf884eb03..92ce73d85fff 100644
--- a/pkgs/by-name/xf/xf86-video-r128/package.nix
+++ b/pkgs/by-name/xf/xf86-video-r128/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-f75PQ3pmWtyqeEfrMQpO31U0QOydlmQ49gJuvneRoso=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-s3virge/package.nix b/pkgs/by-name/xf/xf86-video-s3virge/package.nix
index c36de3ad4838..13ef1209a1b3 100644
--- a/pkgs/by-name/xf/xf86-video-s3virge/package.nix
+++ b/pkgs/by-name/xf/xf86-video-s3virge/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-UxAzsevKIMA3p6Q5cKjRPOku4cfbXiLmcJQWNEjpu7s=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-savage/package.nix b/pkgs/by-name/xf/xf86-video-savage/package.nix
index de223b0f77af..8054bf1146d5 100644
--- a/pkgs/by-name/xf/xf86-video-savage/package.nix
+++ b/pkgs/by-name/xf/xf86-video-savage/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MimTtOPSVQ0uEREYNJDqwDOF2RaNxv/pWmhxcqVfSqA=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-siliconmotion/package.nix b/pkgs/by-name/xf/xf86-video-siliconmotion/package.nix
index ad3a3ac6d169..5d0a9f948cc2 100644
--- a/pkgs/by-name/xf/xf86-video-siliconmotion/package.nix
+++ b/pkgs/by-name/xf/xf86-video-siliconmotion/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CRuzdxlES6TFMDGIKk5sBAXF2Pa781jmTzlVT+A2Muk=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-sis/package.nix b/pkgs/by-name/xf/xf86-video-sis/package.nix
index 69d5dcb15006..61f59c417ed8 100644
--- a/pkgs/by-name/xf/xf86-video-sis/package.nix
+++ b/pkgs/by-name/xf/xf86-video-sis/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-C9OG/vWFIVXgRRAzn3AqE2ApABZOKT94CuIxgnOapjs=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-sisusb/package.nix b/pkgs/by-name/xf/xf86-video-sisusb/package.nix
index ca3decf26136..cb610816403d 100644
--- a/pkgs/by-name/xf/xf86-video-sisusb/package.nix
+++ b/pkgs/by-name/xf/xf86-video-sisusb/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Z4q1ChH+u5u+NOsrwTnBVF2iJbvkd/stffdCRK73DS8=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-suncg6/package.nix b/pkgs/by-name/xf/xf86-video-suncg6/package.nix
index 920e4e98813a..bb917985b4d1 100644
--- a/pkgs/by-name/xf/xf86-video-suncg6/package.nix
+++ b/pkgs/by-name/xf/xf86-video-suncg6/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-M9O0BNrKAFdiEgpZstH8KHRVIMEy5dI3y8rP+MSzLCY=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-sunffb/package.nix b/pkgs/by-name/xf/xf86-video-sunffb/package.nix
index e67f7a277c1e..0813308d8705 100644
--- a/pkgs/by-name/xf/xf86-video-sunffb/package.nix
+++ b/pkgs/by-name/xf/xf86-video-sunffb/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wuzODH7iRBxWHzVE8v/npy1/BwS3r08GduMEDdtJd9E=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-sunleo/package.nix b/pkgs/by-name/xf/xf86-video-sunleo/package.nix
index 9be9f6662ed7..112c63f8cf45 100644
--- a/pkgs/by-name/xf/xf86-video-sunleo/package.nix
+++ b/pkgs/by-name/xf/xf86-video-sunleo/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YAm1KpPpY+jJ+uBTxzi9bju1XNVnKy28IofP57MzQmk=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-tdfx/package.nix b/pkgs/by-name/xf/xf86-video-tdfx/package.nix
index 8de423475147..743c77d379cb 100644
--- a/pkgs/by-name/xf/xf86-video-tdfx/package.nix
+++ b/pkgs/by-name/xf/xf86-video-tdfx/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-95LFAPBT4nTuTLx83wsdOCwLOLed39WtP5FXPqiO/LI=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-trident/package.nix b/pkgs/by-name/xf/xf86-video-trident/package.nix
index 6b1c6ea28317..67f7b4e79775 100644
--- a/pkgs/by-name/xf/xf86-video-trident/package.nix
+++ b/pkgs/by-name/xf/xf86-video-trident/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xTBktn813s8Dy3gPScEHVlWMzSRx7oIymbFUpkvYAhE=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-vbox/package.nix b/pkgs/by-name/xf/xf86-video-vbox/package.nix
index c658c40d623a..12fefa2c52a6 100644
--- a/pkgs/by-name/xf/xf86-video-vbox/package.nix
+++ b/pkgs/by-name/xf/xf86-video-vbox/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-C+5spc9EABu3p5Ck7R4bWedLDm8h0DrbYic2AwIUAqU=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-vesa/package.nix b/pkgs/by-name/xf/xf86-video-vesa/package.nix
index 5bf451dd2d62..c5e72bba9d7e 100644
--- a/pkgs/by-name/xf/xf86-video-vesa/package.nix
+++ b/pkgs/by-name/xf/xf86-video-vesa/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-M8/mSgD398wBswOp0oEXvlcgVsYdWcTIw3ah5e1uHV8=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-vmware/package.nix b/pkgs/by-name/xf/xf86-video-vmware/package.nix
index 1cb6008d1eb3..c83a79ca3fcb 100644
--- a/pkgs/by-name/xf/xf86-video-vmware/package.nix
+++ b/pkgs/by-name/xf/xf86-video-vmware/package.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-aC/LsAvrVtG+2SrMaB7ROJTUIleZTcLydmt5cQf0dHc=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xf/xf86-video-voodoo/package.nix b/pkgs/by-name/xf/xf86-video-voodoo/package.nix
index 3b067f3ec227..169c40a198a7 100644
--- a/pkgs/by-name/xf/xf86-video-voodoo/package.nix
+++ b/pkgs/by-name/xf/xf86-video-voodoo/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OuKGgrdGIIUF6CHD1BwO7ZQgvcbhGHQETExv+Ra0X2E=";
   };
 
+  # Xorg loads helper modules after loading this driver, so their symbols must
+  # be resolved lazily.
+  hardeningDisable = [ "bindnow" ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
