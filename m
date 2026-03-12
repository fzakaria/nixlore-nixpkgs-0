From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpu-burn: 0-unstable-2024-04-09 -> 0-unstable-2025-11-04
Date: Thu, 12 Mar 2026 17:32:10 +0000
Message-ID: <499323.patch.7b5b2849ad27@nixpkgs.nixlore.dev>
In-Reply-To: <499323@nixpkgs.nixlore.dev>
References: <499323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499323/commits/7b5b2849ad27676eb0fecf41f0372da723edafd4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-burn/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-burn/package.nix b/pkgs/by-name/gp/gpu-burn/package.nix
index 38ee3cd4b975..6b3637508421 100644
--- a/pkgs/by-name/gp/gpu-burn/package.nix
+++ b/pkgs/by-name/gp/gpu-burn/package.nix
@@ -1,9 +1,10 @@
 {
+  lib,
   autoAddDriverRunpath,
   config,
   cudaPackages,
   fetchFromGitHub,
-  lib,
+  nix-update-script,
 }:
 let
   inherit (lib.lists) last map optionals;
@@ -20,15 +21,15 @@ let
 in
 backendStdenv.mkDerivation {
   pname = "gpu-burn";
-  version = "0-unstable-2024-04-09";
+  version = "0-unstable-2025-11-04";
 
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "wilicc";
     repo = "gpu-burn";
-    rev = "9aefd7c0cc603bbc8c3c102f5338c6af26f8127c";
-    hash = "sha256-Nz0yaoHGfodaYl2HJ7p+1nasqRmxwPJ9aL9oxitXDpM=";
+    rev = "671f4be92477ce01cd9b536bc534a006dbee058f";
+    hash = "sha256-zaGzwpdvF9dw3RypBO+g6FhjOFN8/F9+yI1+lLxLjgs=";
   };
 
   postPatch = ''
@@ -69,6 +70,10 @@ backendStdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   # NOTE: Certain packages may be missing from cudaPackages on non-Linux platforms. To avoid evaluation failure,
   # we only include the platforms where we know the package is available -- thus the conditionals setting the
   # platforms and badPlatforms fields.
