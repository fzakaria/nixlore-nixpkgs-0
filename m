From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] qboot: use regular callPackage
Date: Sun, 01 Nov 2026 20:08:02 +0000
Message-ID: <581905.patch.d5426fcdb31b@nixpkgs.nixlore.dev>
In-Reply-To: <581905@nixpkgs.nixlore.dev>
References: <581905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581905/commits/d5426fcdb31b5adb67e4b977b78d5fd0618185b1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qboot/default.nix | 14 +++++---------
 pkgs/top-level/all-packages.nix                    |  2 +-
 2 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/virtualization/qboot/default.nix b/pkgs/applications/virtualization/qboot/default.nix
index 53572437af43..a5e81a056727 100644
--- a/pkgs/applications/virtualization/qboot/default.nix
+++ b/pkgs/applications/virtualization/qboot/default.nix
@@ -1,24 +1,20 @@
 {
   lib,
-  stdenv,
-  meson,
-  ninja,
-  fetchFromGitHub,
-  nixosTests,
+  pkgsi686Linux,
 }:
 
-stdenv.mkDerivation {
+pkgsi686Linux.stdenv.mkDerivation {
   pname = "qboot";
   version = "unstable-2022-09-19";
 
-  src = fetchFromGitHub {
+  src = pkgsi686Linux.fetchFromGitHub {
     owner = "bonzini";
     repo = "qboot";
     rev = "8ca302e86d685fa05b16e2b208888243da319941";
     hash = "sha256-YxVGFiyLdhq7yWaXARh7f0nBZgXfJuYvv1BxfyThupM=";
   };
 
-  nativeBuildInputs = [
+  nativeBuildInputs = with pkgsi686Linux; [
     meson
     ninja
   ];
@@ -33,7 +29,7 @@ stdenv.mkDerivation {
     "pic"
   ];
 
-  passthru.tests.qboot = nixosTests.qboot;
+  passthru.tests.qboot = pkgsi686Linux.nixosTests.qboot;
 
   meta = {
     description = "Simple x86 firmware for booting Linux";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f403a52e7acb..78d3d637cfff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7147,7 +7147,7 @@ with pkgs;
 
   nagiosPlugins = recurseIntoAttrs (callPackages ../servers/monitoring/nagios-plugins { });
 
-  qboot = pkgsi686Linux.callPackage ../applications/virtualization/qboot { };
+  qboot = callPackage ../applications/virtualization/qboot { };
 
   OVMF = callPackage ../applications/virtualization/OVMF {
     inherit (python3Packages) pexpect;
