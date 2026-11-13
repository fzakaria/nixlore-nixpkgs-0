From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.temporalio: fix build with system zstd
Date: Fri, 13 Nov 2026 17:58:33 +0000
Message-ID: <587784.patch.140091ac377d@nixpkgs.nixlore.dev>
In-Reply-To: <587784@nixpkgs.nixlore.dev>
References: <587784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587784/commits/140091ac377d0d08be0e321c98741c01f79197c5
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: zstd-sys needs a system libzstd since #537108 made cargoSetupHook force system libraries, and the package did not provide one. Inside the Python package set `zstd` is the Python binding, so `pkgs.zstd` has to be passed explicitly.

Fix: add zstd to buildInputs and pkg-config to nativeBuildInputs, and pass pkgs.zstd in python-packages.nix.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/temporalio/default.nix | 5 +++++
 pkgs/top-level/python-packages.nix                     | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
index 4809f540ee0c..5c4b5b1de64b 100644
--- a/pkgs/development/python-modules/temporalio/default.nix
+++ b/pkgs/development/python-modules/temporalio/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   rustPlatform,
   buildPackages,
+  pkg-config,
+  zstd,
 
   # build-system
   maturin,
@@ -63,11 +65,14 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cargo
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
     rustc
   ];
 
+  buildInputs = [ zstd ];
+
   pythonRelaxDeps = [
     "protobuf"
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73e60d86e18f..f63a0adda4e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20720,7 +20720,7 @@ self: super: with self; {
 
   tempora = callPackage ../development/python-modules/tempora { };
 
-  temporalio = callPackage ../development/python-modules/temporalio { };
+  temporalio = callPackage ../development/python-modules/temporalio { inherit (pkgs) zstd; };
 
   tenacity = callPackage ../development/python-modules/tenacity { };
 
