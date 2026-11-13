From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.rocksdict: fix build with system zstd
Date: Fri, 13 Nov 2026 17:58:30 +0000
Message-ID: <587784.patch.c556cf01c343@nixpkgs.nixlore.dev>
In-Reply-To: <587784@nixpkgs.nixlore.dev>
References: <587784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587784/commits/c556cf01c343f03c47ed611c9408a1408bf63d44
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: zstd-sys needs a system libzstd since #537108 made cargoSetupHook force system libraries, and the package did not provide one. Inside the Python package set `zstd` is the Python binding, so `pkgs.zstd` has to be passed explicitly.

Fix: add zstd to buildInputs and pkg-config to nativeBuildInputs, and pass pkgs.zstd in python-packages.nix.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/rocksdict/default.nix | 5 +++++
 pkgs/top-level/python-packages.nix                    | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rocksdict/default.nix b/pkgs/development/python-modules/rocksdict/default.nix
index 894930838754..277d78073c0d 100644
--- a/pkgs/development/python-modules/rocksdict/default.nix
+++ b/pkgs/development/python-modules/rocksdict/default.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
   rustPlatform,
   pkgs,
+  pkg-config,
+  zstd,
 
   # tests
   pytestCheckHook,
@@ -29,10 +31,13 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    pkg-config
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [ zstd ];
+
   env = {
     # libclang.so
     LIBCLANG_PATH = "${lib.getLib pkgs.libclang}/lib";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bfb11fdda41b..73e60d86e18f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18546,7 +18546,7 @@ self: super: with self; {
 
   rocketchat-api = callPackage ../development/python-modules/rocketchat-api { };
 
-  rocksdict = callPackage ../development/python-modules/rocksdict { };
+  rocksdict = callPackage ../development/python-modules/rocksdict { inherit (pkgs) zstd; };
 
   roku = callPackage ../development/python-modules/roku { };
 
