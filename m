From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monado: modernize
Date: Sun, 29 Nov 2026 00:05:36 +0000
Message-ID: <594797.patch.ae1570be849d@nixpkgs.nixlore.dev>
In-Reply-To: <594797@nixpkgs.nixlore.dev>
References: <594797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594797/commits/ae1570be849da13ea5dd6c9306091acb49223e16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 4b21f8e201b239990f53885a21aa8b94d6cce4c2)
---
 pkgs/by-name/mo/monado/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 4f5cced5162d..4803acdee4d3 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "monado";
   version = "25.1.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "monado";
@@ -90,6 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
     glslang
     pkg-config
     python3
+    wayland-scanner
+  ]
+  ++ lib.optionals enableCuda [
+    cudaPackages.cuda_nvcc
   ];
 
   # known disabled drivers/features:
@@ -144,7 +151,6 @@ stdenv.mkDerivation (finalAttrs: {
     tracy
   ]
   ++ lib.optionals enableCuda [
-    cudaPackages.cuda_nvcc
     cudaPackages.cuda_cudart
   ];
 
