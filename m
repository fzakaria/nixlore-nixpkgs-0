From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.raygeo: fix build
Date: Thu, 12 Nov 2026 16:29:39 +0000
Message-ID: <587263.patch.a7e2bccc7f7f@nixpkgs.nixlore.dev>
In-Reply-To: <587263@nixpkgs.nixlore.dev>
References: <587263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587263/commits/a7e2bccc7f7f1b8ec9d8acf985ce27ba121db721
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.68.0 the zstd-sys crate links against the system libzstd via
pkg-config. Pass the C library from pkgs, since zstd in the Python scope
is the Python binding.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/raygeo/default.nix | 5 +++++
 pkgs/top-level/python-packages.nix                 | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/raygeo/default.nix b/pkgs/development/python-modules/raygeo/default.nix
index 10fdfff275e1..11618a685418 100644
--- a/pkgs/development/python-modules/raygeo/default.nix
+++ b/pkgs/development/python-modules/raygeo/default.nix
@@ -10,6 +10,8 @@
   dejavu_fonts,
   makeFontsConf,
   pycairo,
+  pkg-config,
+  zstd,
   pytestCheckHook,
 }:
 
@@ -33,8 +35,11 @@ buildPythonPackage rec {
     rustPlatform.maturinBuildHook
     cargo
     rustc
+    pkg-config
   ];
 
+  buildInputs = [ zstd ];
+
   dependencies = [
     msgpack
     numpy
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e32779af736d..d0f289977cf6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18074,7 +18074,7 @@ self: super: with self; {
 
   raydriver = callPackage ../development/python-modules/raydriver { };
 
-  raygeo = callPackage ../development/python-modules/raygeo { };
+  raygeo = callPackage ../development/python-modules/raygeo { inherit (pkgs) zstd; };
 
   raylib = callPackage ../development/python-modules/raylib { inherit (pkgs) raylib; };
 
