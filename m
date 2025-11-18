From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rkdeveloptool-pine64: unstable-2022-12-01 -> 1.1.8-unstable-2022-12-01
Date: Tue, 18 Nov 2025 20:29:04 +0000
Message-ID: <462998.patch.5bc5f034e4d0@nixpkgs.nixlore.dev>
In-Reply-To: <462998@nixpkgs.nixlore.dev>
References: <462998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462998/commits/5bc5f034e4d0e506704fb7eb7717a48e3f07ba11
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkdeveloptool-pine64/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix b/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
index 19cb218444fe..5196577da04f 100644
--- a/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
+++ b/pkgs/by-name/rk/rkdeveloptool-pine64/package.nix
@@ -8,6 +8,8 @@
   scdoc,
   ninja,
   cmake,
+  nix-update-script,
+  udev,
 }:
 
 let
@@ -15,7 +17,7 @@ let
 in
 stdenv.mkDerivation {
   pname = "rkdeveloptool";
-  version = "unstable-2021-09-04";
+  version = "1.1.8-unstable-2021-09-04";
 
   src = fetchurl {
     url = "https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/-/archive/${rev}/rkdeveloptool-${rev}.tar.gz";
@@ -36,10 +38,17 @@ stdenv.mkDerivation {
     scdoc
   ];
 
-  buildInputs = [ libusb1 ];
+  buildInputs = [
+    libusb1
+    udev
+  ];
 
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     homepage = "https://gitlab.com/pine64-org/quartz-bsp/rkdeveloptool/";
     description = "Tool from Rockchip to communicate with Rockusb devices (pine64 fork)";
