From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.geoarrow-rust-io: fix build with system zstd
Date: Fri, 13 Nov 2026 17:58:31 +0000
Message-ID: <587784.patch.b9954b408973@nixpkgs.nixlore.dev>
In-Reply-To: <587784@nixpkgs.nixlore.dev>
References: <587784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587784/commits/b9954b4089734704fa2d83215524db9a600bf496
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: zstd-sys needs a system libzstd since #537108 made cargoSetupHook force system libraries, and the package did not provide one. Inside the Python package set `zstd` is the Python binding, so the package takes `pkgs.zstd`.

Fix: add pkgs.zstd to buildInputs and pkg-config to nativeBuildInputs of the shared geoarrow-rust builder (affects geoarrow-rust-core as well).

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../python-modules/geoarrow-rust/default.nix          | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-rust/default.nix b/pkgs/development/python-modules/geoarrow-rust/default.nix
index 711af3e1d30a..82f568d4a263 100644
--- a/pkgs/development/python-modules/geoarrow-rust/default.nix
+++ b/pkgs/development/python-modules/geoarrow-rust/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  pkgs,
   pytestCheckHook,
   arro3-core,
   obstore,
@@ -70,11 +72,14 @@ let
       sourceRoot = "${src.name}/python/${subdir}";
       cargoRoot = "..";
 
-      nativeBuildInputs = with rustPlatform; [
-        cargoSetupHook
-        maturinBuildHook
+      nativeBuildInputs = [
+        pkg-config
+        rustPlatform.cargoSetupHook
+        rustPlatform.maturinBuildHook
       ];
 
+      buildInputs = [ pkgs.zstd ];
+
       postPatch = ''
         chmod -R +w ../..
       '';
