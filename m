From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.daft: fix rust build
Date: Sat, 14 Nov 2026 19:46:39 +0000
Message-ID: <588315.patch.485890973118@nixpkgs.nixlore.dev>
In-Reply-To: <588315@nixpkgs.nixlore.dev>
References: <588315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588315/commits/485890973118a2a40d7d95d36de46847d3ab3d3d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daft/default.nix | 12 ++++++++++++
 pkgs/top-level/python-packages.nix               |  2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index 323d2f73ca0f..71b8fbaef017 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -13,6 +13,9 @@
   rustc,
   nasm,
 
+  # buildInputs
+  zstd,
+
   # dependencies
   packaging,
   pyarrow,
@@ -131,8 +134,17 @@ buildPythonPackage (finalAttrs: {
     nasm
   ];
 
+  buildInputs = [
+    zstd
+  ];
+
   dontUseCmakeConfigure = true;
 
+  # keeps tikv-jemalloc-sys on its vendored static jemalloc
+  postConfigure = ''
+    unset JEMALLOC_OVERRIDE
+  '';
+
   env = {
     DAFT_RUNNER = "native";
     NIX_CFLAGS_COMPILE = "-Wno-error";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a40ecf765742..6dd72a81a523 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4061,7 +4061,7 @@ self: super: with self; {
 
   daff = callPackage ../development/python-modules/daff { };
 
-  daft = callPackage ../development/python-modules/daft { };
+  daft = callPackage ../development/python-modules/daft { inherit (pkgs) zstd; };
 
   dahlia = callPackage ../development/python-modules/dahlia { };
 
