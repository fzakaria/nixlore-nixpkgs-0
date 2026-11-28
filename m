From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monado: modernize
Date: Sat, 28 Nov 2026 21:58:44 +0000
Message-ID: <594737.patch.4b21f8e201b2@nixpkgs.nixlore.dev>
In-Reply-To: <594737@nixpkgs.nixlore.dev>
References: <594737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594737/commits/4b21f8e201b239990f53885a21aa8b94d6cce4c2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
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
 
