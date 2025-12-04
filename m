From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] v4l2loopback: Add nix update script
Date: Thu, 04 Dec 2025 05:36:26 +0000
Message-ID: <467735.patch.d3d628b036be@nixpkgs.nixlore.dev>
In-Reply-To: <467735@nixpkgs.nixlore.dev>
References: <467735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467735/commits/d3d628b036be809d45fd50dbecae88c9018b0714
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
index 6ca2efdfc275..5f15dcbaf049 100644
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
@@ -54,6 +51,8 @@ stdenv.mkDerivation {
     "v4l2loopback.ko"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Kernel module to create V4L2 loopback devices";
     mainProgram = "v4l2loopback-ctl";
