From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nix: override pkgs.nixl with the proper python interpreter
Date: Mon, 27 Apr 2026 16:58:43 +0000
Message-ID: <514103.patch.2b317803e92f@nixpkgs.nixlore.dev>
In-Reply-To: <514103@nixpkgs.nixlore.dev>
References: <514103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514103/commits/2b317803e92f5d3fcbd68b3c1f67fa49e0ae26da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixl/package.nix   | 5 ++---
 pkgs/top-level/python-packages.nix | 4 +++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixl/package.nix b/pkgs/by-name/ni/nixl/package.nix
index a0101488ffc3..9df2e2b9990c 100644
--- a/pkgs/by-name/ni/nixl/package.nix
+++ b/pkgs/by-name/ni/nixl/package.nix
@@ -9,7 +9,7 @@
   meson,
   ninja,
   pkg-config,
-  python3,
+  python3Packages,
 
   # buildInputs
   abseil-cpp,
@@ -20,7 +20,6 @@
   libfabric,
   liburing,
   numactl,
-  python3Packages,
   taskflow,
   ucx,
 
@@ -87,7 +86,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    python3
+    python3Packages.python
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ffee3531420..3654dcc28fec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11136,7 +11136,9 @@ self: super: with self; {
 
   nix-prefetch-github = callPackage ../development/python-modules/nix-prefetch-github { };
 
-  nixl = callPackage ../development/python-modules/nixl { inherit (pkgs) nixl; };
+  nixl = callPackage ../development/python-modules/nixl {
+    nixl = pkgs.nixl.override { python3Packages = self; };
+  };
 
   nixpkgs-plugin-update = callPackage ../development/python-modules/nixpkgs-plugin-update { };
 
