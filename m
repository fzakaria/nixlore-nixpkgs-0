From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] v4l2loopback: Add nix update script
Date: Wed, 17 Dec 2025 12:52:34 +0000
Message-ID: <471654.patch.d8f74f88963c@nixpkgs.nixlore.dev>
In-Reply-To: <471654@nixpkgs.nixlore.dev>
References: <471654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471654/commits/d8f74f88963cdfec0d7e1cd9f2e1ff2279f8b411
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should allow automatic version bumps and avoid getting stuck into older
broken versions.

- https://github.com/NixOS/nixpkgs/issues/453831

(cherry picked from commit 69bc5f54332563ebe9122343aa99891a642499c8)
---
 pkgs/os-specific/linux/v4l2loopback/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
index a43048ea1c49..f1a119568517 100644
--- a/pkgs/os-specific/linux/v4l2loopback/default.nix
+++ b/pkgs/os-specific/linux/v4l2loopback/default.nix
@@ -5,15 +5,12 @@
   kernel,
   kmod,
   kernelModuleMakeFlags,
+  nix-update-script,
 }:
 
-let
-  version = "0.15.1";
-
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "v4l2loopback";
-  version = "${version}-${kernel.version}";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "umlaeute";
@@ -48,6 +45,8 @@ stdenv.mkDerivation {
     "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Kernel module to create V4L2 loopback devices";
     mainProgram = "v4l2loopback-ctl";
